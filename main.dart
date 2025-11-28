import 'dart:io';
import 'jeu.dart';
void main() {

  bool rejouer = true;
do {
        String? motSecret;
      do{
        print("Joueur 1 veuiller donner le mot a chercher: ");
        motSecret = stdin.readLineSync()?.trim();
          if(motSecret==null|| motSecret.isEmpty){
          print("veiller donner un mot valide");
          }
       }while( motSecret==null|| motSecret.isEmpty);
      stdout.write('\x1B[2J\x1B[0;0H');
    String motValide = motSecret;

    Jeu partie = Jeu(motValide, 6);


    while (partie.tentativeRestante > 0 && !partie.estGagne) {
      
        
        stdout.write('\x1B[2J\x1B[0;0H'); 
        
      
        print("\n-----------------------------------------");
        print("Tentatives restantes : ${partie.tentativeRestante}");
        print("Mot à deviner : ${partie.afficherLettre()}");
        print("Lettres déjà essayées : ${partie.lettresEssayes.join(', ')}");
        print("-----------------------------------------");
        
        
        String? entree;
        do {
            print("Proposez une seule lettre :");
            entree = stdin.readLineSync()?.toUpperCase().trim();
            if (entree == null || entree.length != 1) {
                print("ERREUR!!! Veuillez entrer une seule lettre valide.");
            }
        } while (entree == null || entree.length != 1);

        
        partie.ajouterLettre(entree);
      
    }
    stdout.write('\x1B[2J\x1B[0;0H');
      if (partie.estGagne) {
        print("FÉLICITATIONS !!!");
        print("Le Joueur 2 a trouvé le mot !");
      } else {
        print(" GAME OVER ");
        print("Le Joueur 2 n'a plus de tentatives.");
      }

      
      print("\nLe mot secret était : ${motValide.toUpperCase()}");
      print("-----------------------------------------");
    print("\n--- Voulez-vous reprendre ? (O/N) ---");
    String? reponse = stdin.readLineSync()?.toUpperCase().trim();
    rejouer = (reponse == 'O'); 

        if (rejouer) {
            print("Préparation d'une nouvelle partie...");
            sleep(Duration(seconds: 3));
            stdout.write('\x1B[2J\x1B[0;0H'); 
        }else{
          print('A BIENTÔT!!!');
          sleep(Duration(seconds: 3));
          stdout.write('\x1B[2J\x1B[0;0H'); 
        }


  } while (rejouer);
}