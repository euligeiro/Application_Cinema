import '../model/role.dart';
import '../service/role_service.dart';

//pour interroger les données, appeler un service
class RoleRepository {
  Future<List<Role>> getRoles(int personneId) async{
    final acteurs = await fetchRoles(personneId);  //ça vient du service (le repo fait appel au service)

    acteurs.sort((a, b)=> 
    switch((a.annee,b)){
      (null, null) => 0,
      (null, _) => 1,  //underscore -> tous les autres cas
      (_, null) => -1,
      (_,_) => a.annee!.compareTo(b.annee!)  //compareTo -> pour faire du tri par ordre croissant
    }
    );

    //a.annee.compareTo(b.annee));// pour faire du tri par ordre alphabétique
    
    /*= switch(){
      case '' =>

      case '':
    }*/

    return acteurs;
    

  }
}