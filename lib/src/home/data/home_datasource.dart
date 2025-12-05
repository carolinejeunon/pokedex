import 'package:dio/dio.dart';
import 'package:pokedex/src/home/domain/entities/pokemon_entity.dart';

class HomeDataSource {
  final Dio _client = Dio();

  Future<List<PokemonEntity>> getPokemons() async {
    final result = await _client.get(
      'https://pokeapi.co/api/v2/pokemon?offset=0&limit=151',
    );

    final pokemonList = (result.data['results'] as List);

    final pokemonsFutures = await Future.wait([
      getPokemonsRange(1, 40),
      getPokemonsRange(40, 80),
      getPokemonsRange(80, 120),
      getPokemonsRange(120, 151),
    ]);

    return pokemonsFutures.reduce((value, element) => value + element);
  }

  Future<List<PokemonEntity>> getPokemonsRange(
    int initIndex,
    int endIndex,
  ) async {
    final pokemons = <PokemonEntity>[];
    for (var i = initIndex; i < endIndex; i++) {
      final pokemon = await _getPokemonById('${i + 1}');
      pokemons.add(pokemon);
    }

    return pokemons;
  }

  Future<PokemonEntity> _getPokemonById(String id) async {
    final result = await _client.get('https://pokeapi.co/api/v2/pokemon/${id}');

    return PokemonEntity(
      pokemonId: id,
      pokemonName: result.data['name'],
      pokemonUrl: result.data['sprites']['front_default'],
    );
  }
}
