class NumeroModel{
  static int calcularSumaDivisores(int num){
    int suma = 0;

    for(int i = 1; i < num; i++){
      if(num % i == 0){
        suma += i;
      }
    }
    return suma;
  }
}