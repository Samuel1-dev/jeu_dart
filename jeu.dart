class Jeu {
  final String motSecret;
  final Set<String> lettresEssayes = {};
  int tentativeRestante;

  Jeu(this.motSecret, this.tentativeRestante);

  bool ajouterLettre (String lettre){
    lettre = lettre.toUpperCase();

    if(lettresEssayes.contains(lettre)){
      return true ;
    }
    lettresEssayes.add(lettre);
    if(motSecret.toUpperCase().contains(lettre)){
      return true;
    }else{
      tentativeRestante--;
      return false;
    }
  }
String afficherLettre(){
  return motSecret.toUpperCase().split('').map((lettre)=> lettresEssayes.contains(lettre)? lettre: '_').join('');
}

bool get estGagne {
Set<String> lettresUniquesDumot = motSecret.toUpperCase().split('').toSet();

return lettresUniquesDumot.every((lettre)=> lettresEssayes.contains(lettre));


}

} 
