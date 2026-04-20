

void setup(){
  size(200,800);
  background(0);
  println(factorial(37));
  println(power(2,10));
}

long factorial(long n){
  if (n <= 1) return 1;
  return n * factorial(n-1);
}

long power(long b, long n){
  if (n == 0) return 1;
  return b*power(b, n-1);
}
