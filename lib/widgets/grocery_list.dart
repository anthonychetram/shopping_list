import 'package:flutter/material.dart';
import 'package:shopping_list/data/dummy_items.dart';
import 'package:shopping_list/models/grocery_item.dart';
import 'package:shopping_list/widgets/new_item.dart';
import 'package:http/http.dart' as http;

class GroceryList extends StatefulWidget {
  const GroceryList({super.key});
  @override
  State<StatefulWidget> createState() {
    return _GroceryListState();
  }
}

class _GroceryListState extends State<GroceryList> {
  var _groceryItems = groceryItems;
  void initState() {
    super.initState();
    _loadItems();
  }
  void _loadItems() async {
    final url = Uri.https(
      'grocery-list-d069d-default-rtdb.firebaseio.com',
      'shopping-list.json',
    );
    final response = await http.get(url);
    print(response);
}
  void _addItem() async{
    final newItem = await Navigator.of(context).push<GroceryItem>(
      MaterialPageRoute(builder: (ctx)=> const NewItem())
    );
    _loadItems();
}
  void _removeItem(GroceryItem item) {
    setState(() {
      _groceryItems.remove(item);
    });
  }
  @override
  Widget build(BuildContext context) {
    Widget content = const Center(
      child: Text('Click the + to add items.'),
    );
    if (_groceryItems.isNotEmpty) {
      content = ListView.builder(
        itemCount: _groceryItems.length,
        itemBuilder: (ctx, index) => Dismissible(
          key: Key(_groceryItems[index].id),
          onDismissed: (direction) {
            _removeItem(_groceryItems[index]);
          },
          child: ListTile(
            title: Text(_groceryItems[index].name),
            leading: Container(
              width: 24,
              height: 24,
              color: _groceryItems[index].category.color,
            ),
            trailing: Text(_groceryItems[index].quantity.toString()),
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Your Grocery List'),
      actions: [
        IconButton(onPressed: _addItem, icon: Icon(Icons.add_box)),
      ]), 
      body: content
      );
  }
}

extension on _GroceryListState {
  get _formKey => null;
}