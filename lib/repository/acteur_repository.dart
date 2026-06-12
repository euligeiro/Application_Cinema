import '../model/acteur.dart';
import '../service/acteur_service.dart';

//pour interroger les données, appeler un service
class ActeurRepository {
  Future<List<Acteur>> getActeurs() async{
    final acteurs = await fetchActeurs();  //ça vient du service (le repo fait appel au service)

    acteurs.sort((a, b)=> a.nom.compareTo(b.nom));// pour faire du tri par ordre alphabétique
    return acteurs;
    

  }
}