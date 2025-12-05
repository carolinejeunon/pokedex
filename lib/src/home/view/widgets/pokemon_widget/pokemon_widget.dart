import 'package:flutter/material.dart';

class PokemonWidget extends StatefulWidget {
  final String name;
  final String pokemonUrl;

  const PokemonWidget({super.key, required this.name, required this.pokemonUrl});

  @override
  State<PokemonWidget> createState() => _PokemonWidgetState();
}

class _PokemonWidgetState extends State<PokemonWidget> {

  @override
  Widget build(BuildContext context) {

    

    return ListTile(
      leading: CircleAvatar(
          backgroundImage: NetworkImage(widget.pokemonUrl),
        ),
      title: Text(widget.name),
    );
  }
}

