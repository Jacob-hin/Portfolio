from pymongo import MongoClient, ReturnDocument
from bson.objectid import ObjectId
from pymongo.errors import DuplicateKeyError


class AnimalShelter(object):
    """ CRUD operations for Animal collection in MongoDB """ 

    def __init__(self, user, password): 
        # Initializing the MongoClient. This helps to access the MongoDB 
        # databases and collections. This is hard-wired to use the aac 
        # database, the animals collection, and the aac user. 
        #
        # 
        # Connection Variables 
        # 
        USER = user 
        PASS = password 
        HOST = 'localhost' 
        PORT = 27017 
        DB = 'aac' 
        COL = 'animals' 
        # 
        # Initialize Connection 
        # 
        self.client = MongoClient('mongodb://%s:%s@%s:%d' % (USER,PASS,HOST,PORT)) 
        self.database = self.client['%s' % (DB)] 
        self.collection = self.database['%s' % (COL)]

    # Method to return the next available record number for use in the create method
    def get_next_num(self):
        # Return the  next record number
        next_num = self.database['counters'].find_one_and_update(
            {"_id": "animals_count"},
            {"$inc": {"value": 1}},
            upsert=True,
            return_document=ReturnDocument.AFTER
        )
        return next_num["value"]
            
    # Method to implement the C in CRUD.
    def create(self, data):
        if data is not None: 
            # Get next available record number
            next_rec_num = self.get_next_num()
            
            # Add record number to data
            data["rec_num"] = next_rec_num

            data = {
                **data,
                "rec_num": next_rec_num,
            }
            try:
                self.database.animals.insert_one(data)  # data should be dictionary
                print("New animal documentation successfully added to records\n")
            except DuplicateKeyError:
                raise  ValueError(
                    f"Attempt to create animal documentation with duplicate ID {next_rec_num}\nPlease try again"
                )
        else: 
            raise Exception("Nothing to save, because data parameter is empty\n")

    # Method to implement the R in CRUD.
    def read(self, query):
        # if empty query return all documents
        if query is None:
            query = {}
            
        # Return all documents matching query
        return self.database.animals.find(query)
    
    # Method to implement the U in CRUD
    def update(self, query, update_operation):
        result = self.database.animals.update_many(query, update_operation, upsert= False)
        if result.matched_count > 0:
            if result.modified_count > 0:
                print(f"{result.modified_count} document(s) updated successfully\n")
            else:
                print(f"No documents updated, update requested already reflected in records\n")
                
        else:
            raise Exception(f"No records matching documentation {query} parameter\n")
    
    # Delete method to implement the D in CRUD
    def delete(self, query):
        result = self.database.animals.delete_many(query)
        if result.deleted_count == 0:
            print(f"No documents matching {query} found, 0 documents deleted\n")
        else:
            print(f"{result.deleted_count} document(s) deleted from records successfully\n")
