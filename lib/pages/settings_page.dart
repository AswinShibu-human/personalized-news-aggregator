import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {

  String selectedCountry = "in";
  String selectedCategory = "general";

  @override
  void initState() {
    super.initState();
    loadPreferences();
  }

  Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      selectedCountry =
          prefs.getString("country") ?? "in";

      selectedCategory =
          prefs.getString("category") ?? "general";
    });
  }

  Future<void> savePreferences() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
        "country", selectedCountry);

    await prefs.setString(
        "category", selectedCategory);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Preferences Saved"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Settings"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            DropdownButtonFormField<String>(

              initialValue: selectedCountry,

              decoration: const InputDecoration(
                labelText: "Country",
              ),

              items: const [

                DropdownMenuItem(
                  value: "in",
                  child: Text("India"),
                ),

                DropdownMenuItem(
                  value: "us",
                  child: Text("USA"),
                ),

                DropdownMenuItem(
                  value: "gb",
                  child: Text("United Kingdom"),
                ),

              ],

              onChanged: (value){

                setState(() {

                  selectedCountry=value!;

                });

              },

            ),

            const SizedBox(height:20),

            DropdownButtonFormField<String>(

              initialValue:selectedCategory,

              decoration: const InputDecoration(
                labelText:"Default Category",
              ),

              items: const [

                DropdownMenuItem(
                    value:"general",
                    child:Text("General")),

                DropdownMenuItem(
                    value:"business",
                    child:Text("Business")),

                DropdownMenuItem(
                    value:"technology",
                    child:Text("Technology")),

                DropdownMenuItem(
                    value:"sports",
                    child:Text("Sports")),

                DropdownMenuItem(
                    value:"health",
                    child:Text("Health")),

              ],

              onChanged:(value){

                setState(() {

                  selectedCategory=value!;

                });

              },

            ),

            const SizedBox(height:40),

            ElevatedButton(

              onPressed: savePreferences,

              child: const Text("Save Preferences"),

            )

          ],

        ),

      ),

    );

  }

}