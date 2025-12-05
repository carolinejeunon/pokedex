import 'package:flutter/material.dart';
import 'package:pokedex/src/home/view/pages/home/home_notifier.dart';
import 'package:pokedex/src/home/view/widgets/pokemon_widget/pokemon_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final notifier = HomeNotifier();
  final textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    notifier.initialize();
    textController.addListener((){
      notifier.onChangeText(textController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        bottom: 
        PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: Row(
            children: [
              Expanded(child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                color: Colors.grey,
                child: TextField(
                  controller: textController,
                ))),
              IconButton(onPressed: () {}, icon: Icon(Icons.search))
            ],
          ),
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: notifier,
        builder: (context, value, child){
          if(value.isEmpty){
            return const CircularProgressIndicator();
          }
          return ListView.builder(
          itemCount: value.length,
          itemBuilder: (context, index){
            final pokemon = value[index];
            return PokemonWidget(
              key: ValueKey(pokemon.pokemonId),
              name: pokemon.pokemonName,
              pokemonUrl: pokemon.pokemonUrl,
            );
          },
          );
          })
    );
  }
}