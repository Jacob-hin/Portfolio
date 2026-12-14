# Concurrency Test - benchmarks the old "count documents then increment" record
# numbering against the atomic 'counters' approach from 'AnimalShelter'.
#
# - reset()         -> clears the benchmark collection and counters between runs
# - cleanup()       -> drops the benchmark collections after the run
# - next_num()      -> benchmark-local atomic counter, mirroring get_next_num()
# - duplicates()    -> fires N threads past a barrier, inserts, counts duplicate rec_nums
# - speed test      -> times sequential inserts for each method, reports milliseconds per insert

import threading
import time

from pymongo import ReturnDocument

from CRUD_Python_Module import AnimalShelter

N, threads, per_thread = 5000, 10, 100

db = AnimalShelter("aacuser", "genericpassword")
bench_col, bench_counters = "animals_benchmark", "counters_benchmark"

col = db.database[bench_col]
counters = db.database[bench_counters]

def reset():
    col.delete_many({})
    counters.delete_many({})

# method to drop benchmark collections after use
def cleanup():
    db.database.drop_collection(bench_col)
    db.database.drop_collection(bench_counters)

# mirrors functionality of main CRUD module, isolated to benchmark collections
def next_num():
    # Return the  next record number
    rec = counters.find_one_and_update(
        {"_id": "animals_count"},
        {"$inc": {"value": 1}},
        upsert=True,
        return_document=ReturnDocument.AFTER
    )
    return rec["value"]

try:
    # speed test old vs new per inserted entry
    reset()
    t_0 = time.perf_counter()
    for i in range(N):
        col.insert_one({"rec_num": col.count_documents({}) + 1})  # old counter
    old_ms = (time.perf_counter() - t_0) / N * 1000

    reset()
    t_0 = time.perf_counter()
    for i in range(N):
        col.insert_one({"rec_num": next_num()})  # new counter
    new_ms = (time.perf_counter() - t_0) / N * 1000

    print(f"old: {old_ms: .3f} ms per insert \nnew: {new_ms: .3f} ms per insert"
          f"\ninsert speed delta: {new_ms - old_ms: .3f} ms")

    def duplicates(function):
        reset()

        # block thread execution with barrier for simultaneous execution
        barrier = threading.Barrier(threads)

        def wait():
            barrier.wait()
            for _ in range(per_thread):
                function()

        all_threads = [threading.Thread(target=wait) for _ in range(threads)]
        [t.start() for t in all_threads]
        [t.join() for t in all_threads]

        # collect record_num of each document to count duplication
        nums = [r["rec_num"] for r in col.find({}, {"rec_num": 1})]
        return len(nums) - len(set(nums))

    # attempts simultaneous record creation using old method of counting all documents, then incrementing on create
    old_dupl = duplicates(lambda: col.insert_one({"rec_num": col.count_documents({}) + 1}))

    # attempts simultaneous record creation using new atomic counter on create
    new_dupl = duplicates(lambda: col.insert_one({"rec_num": next_num()}))

    print(f"\nold method duplicates: {old_dupl} \nnew method duplicates: {new_dupl}"
          f"\ndocuments inserted: {threads * per_thread}")

finally:
    cleanup()
