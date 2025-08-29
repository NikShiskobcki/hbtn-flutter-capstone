import 'package:capstone/screens/detail_screen.dart';
import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../services/api_service.dart';

//task 2: On HomeScreen, call fetchContacts() and wrap it in a FutureBuilder.
//Display contacts using ListTile:
//Add a TextField above the list with key Key('searchField') to filter contacts by name.
class HomeScreen extends StatefulWidget{
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

    const HomeScreen({
      Key? key,
      required this.isDarkMode,
      required this.onThemeChanged,
    }) : super(key: key);
  
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>{
  late Future<List<Contact>> _contactsFuture;
  List<Contact> _allContacts = [];
  List<Contact> _filteredContacts = [];
  TextEditingController _searchController = TextEditingController();

  @override
  void initState(){
    super.initState();
    _contactsFuture = ApiService.fetchContacts();
    _searchController.addListener(_filterContacts);
  }

  void _filterContacts(){
    final query = _searchController.text.toLowerCase();
    setState((){
      _filteredContacts = _allContacts.where((contact)=>contact.name.toLowerCase().contains(query)).toList();
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title:Text('Contacts'),
        actions: [
          Row(
            children: [
              Text('Dark Mode'),
              Switch(
                key: Key('themeSwitch'),
                value: widget.isDarkMode,
                onChanged: widget.onThemeChanged,
              ),
            ],
          ),
        ],
      ),
      body: FutureBuilder<List<Contact>>(
        future: _contactsFuture,
        builder: (context,snapshot){
          if (snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator());
          }else if (snapshot.hasError){
            return Center(child: Text('Failed'));
          }else if (snapshot.hasData){
            _allContacts = snapshot.data!;
            if (_filteredContacts.isEmpty && _searchController.text.isEmpty){
              _filteredContacts = _allContacts;
            }
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child:TextField(
                    key:Key('searchField'),
                    controller: _searchController,
                    decoration: InputDecoration(labelText: 'Search', border: OutlineInputBorder()),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _filteredContacts.length,
                    itemBuilder: (context, index){
                      final contact = _filteredContacts[index];
                      return ListTile(
                        key:Key('contactTile_${contact.id}'),
                        title:Text(contact.name),
                        subtitle: Text(contact.email),
                        onTap:(){
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailScreen(contact: contact),
                            )
                          );
                        },
                      );
                    },
                  )
                )
              ]
            );
          }else{
            return Center(child: Text('No contacts available.'));
          }
        }
      )
    );
  }
}