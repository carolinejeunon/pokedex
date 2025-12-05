import 'package:flutter/material.dart';
import 'package:pokedex/src/home/domain/entities/pokemon_entity.dart';
import 'package:pokedex/src/home/domain/usecases/filter_pokemons.dart';
import 'package:pokedex/src/home/infra/home_repository.dart';

class HomeNotifier extends ValueNotifier<List<PokemonEntity>> {
  final _repository = HomeRepository();
  final _filterPokemonUseCase = FilterPokemonsUseCase();

  late List<PokemonEntity> _pokemonsUnfiltered = [];

  HomeNotifier() : super([]);

  void initialize() async {
    final result = await _repository.getPokemons();
    _pokemonsUnfiltered = result;
    value = result;
  }

  void onChangeText(String filterText){
    value =_filterPokemonUseCase(_pokemonsUnfiltered, filterText);
  }

}