import 'package:pokedex/src/home/domain/entities/pokemon_entity.dart';

class FilterPokemonsUseCase {

  List<PokemonEntity> call(
    List<PokemonEntity> pokemonList,
    String filterText
  ){
    final filteredList = pokemonList
    .where((pokemon) => pokemon.pokemonName.contains(filterText));

    return filteredList.toList();
  }

  bool _hasName(PokemonEntity pokemon, String filterText){
    return pokemon.pokemonName.contains(filterText);
  }
}