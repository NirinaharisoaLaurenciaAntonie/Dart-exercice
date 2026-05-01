void main(){
  List<int> liste =[1,2,3,4,2,2,9];
  Map<int,int>frequence={};
  int plusFrequent=liste[0];
  int max=0;

  for(int nombre in liste){
    if(frequence.containsKey(nombre)){
      frequence[nombre]=frequence[nombre]! + 1;
    }else {
      frequence[nombre]=1;
    }
  }

  frequence.forEach((key,value){
    if(value > max){
      max=value;
      plusFrequent=key;
    }
  });

  print("Le nombre le plus frequent est: $plusFrequent");
}