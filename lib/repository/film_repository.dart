import '../model/film.dart';
import '../service/film_service.dart';

//pour interroger les données, appeler un service
class FilmRepository {
  Future<List<Film>> getFilms(int filmId) async{
    final Film film = await fetchFilm(filmId);  // ça vient du service (le repo fait appel au service)

    return [film];
    //return le film;  
    

  }
}