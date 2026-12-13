/// Inventory Screen - the main authenticated screen. Shows the inventory
/// table [_itemList], lets the user add items via a dialog [_addItemButton],
/// delete rows, refresh the data, and log out.
///
/// - [_delete]  -> removes an item by sku, then refreshes
/// - [_refresh] -> re-runs [InventoryDatabase.getItem] so the table reflects the database
/// - [logout]   -> signs out via [AuthService.signOut]
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inventory/auth/auth_service.dart';
import 'package:flutter_inventory/database/inventory_database.dart';

import '../models/inventory_view_model.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  // get auth service
  final authService = AuthService();

  final InventoryDatabase _inventoryDatabase = InventoryDatabase.instance;

  // current query - reassigned and set state to refresh
  // re-runs builder whenever future changes
  late Future<List<Item>> _itemsFuture;

  // Transient state for the add item dialog
  // Held on the state because dialogue is stateless and closes on submit
  String? _name;
  int? _qty;

  @override
  void initState() {
    super.initState();
    _itemsFuture = _inventoryDatabase.getItem();
  }

  // logout button pressed
  void logout() async {
    await authService.signOut();
  }

  // Re-issues the query so the FutureBuilder rebuilds with fresh data
  // Synchronizes the inventory instance with the database
  void _refresh() {
    setState(() {
      _itemsFuture = _inventoryDatabase.getItem();
    });
  }

  // Remove an item from the database and update the inventory data table view
  Future<void> _delete(int sku) async {
    await _inventoryDatabase.deleteItem(sku);
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Inventory",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          // logout button
          IconButton(onPressed: logout, icon: const Icon(Icons.logout)),
        ],
      ),
      floatingActionButton: _addItemButton(),
      body: _itemList(),
    );
  }

  Widget _addItemButton() {
    // add item FAB
    return FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Add Item'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  onChanged: (value) {
                    setState(() {
                      _name = value;
                    });
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'name',
                  ),
                ),
                TextField(
                  keyboardType: TextInputType.number,
                  // restrict input to digits so tryParse can only fail on empty
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (value) {
                    int validInt = int.tryParse(value) ?? 0;
                    if (validInt != 0) {
                      setState(() {
                        _qty = validInt;
                      });
                    } else {
                      // output error message when non-digit quantity is submitted
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text("Please enter a valid quantity")));
                    }
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'quantity',
                  ),
                ),
                MaterialButton(
                  color: Theme.of(context).colorScheme.primary,
                  onPressed: () {
                    // Only insert new item if name and qty are valid and set
                    if (_name != null && _name != "") {
                      _inventoryDatabase.addItem((_name!, _qty!));
                      if (!mounted) return;
                      _refresh();
                    }
                    setState(() {
                      _name = null;
                      _qty = null;
                      Navigator.pop(context);
                    });
                  },
                  child: const Text(
                    "Add item",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      child: const Icon(Icons.add),
    );
  }

  Widget _itemList() {
    return SafeArea(
      child: SizedBox.expand(
        child: FutureBuilder<List<Item>>(
          future: _itemsFuture,
          builder: (context, snapshot) {
            // display progress indicator while waiting for connection
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            final items = snapshot.data ?? <Item>[];
            return Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: _refresh,
                    icon: const Icon(Icons.refresh),
                  ),
                ),
                Expanded(
                  // Nested scroll views -
                  // allows horizontal scroll if table is wider than screen
                  // allows vertical scrolling when table exceeds viewport height
                  // constrained box used to ensure horizontal width is filled
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minWidth: constraints.maxWidth,
                          ),
                          child: SingleChildScrollView(
                            child: DataTable(
                              columns: _createColumn(),
                              rows: _createRows(items),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // Headers for the inventory table columns
  List<DataColumn> _createColumn() {
    return [
      DataColumn(label: Text("Sku")),
      DataColumn(label: Text("Name")),
      DataColumn(label: Text("Qty")),
      // blank column header for delete button
      DataColumn(label: Text("  ")),
    ];
  }

  // structure for the rows of the data table -
  // view made to mimic the construction of the database table
  // with the addition of a delete button per row
  List<DataRow> _createRows(List<Item> items) {
    return items
        .map(
          (item) => DataRow(
            cells: [
              DataCell(Text(item.sku.toString())),
              DataCell(Text(item.name)),
              DataCell(Text(item.quantity.toString())),
              DataCell(
                IconButton(
                  onPressed: () => _delete(item.sku),
                  icon: const Icon(Icons.delete),
                ),
              ),
            ],
          ),
        )
        .toList();
  }
}
