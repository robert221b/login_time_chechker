import "dart:io";
class login{
    void getname(){
      String ? Name ;
      stdout.write("Enter Employee Name : ");
      Name =stdin.readLineSync()!;
    }
   
    DateTime TimeChecker(){

        DateTime inputTime = DateTime.now();
       return (inputTime);
    }
    String result (DateTime a){
        if(a.hour<9){
            return "on Time";

      } else if(a.minute<=30&&a.hour<=9){
         return "on Time"; 
          }else{
             return "you are late ";
          }
        }

 String logout(DateTime b) {
   if (b.hour < 17) {
    return "Absent marked as Half Day";
   } else {
    return "Full Day Present";
   }
}
    }
void main(){
  int c;
  DateTime t;
  DateTime T;
  String? r,i;
  print("---Attendace monitor---");
  print("1, Press 1 for LOGIN \n2, Press 2 for LOGOUT");
  c = int.parse(stdin.readLineSync()!);
  if(c==1){
  login l = login();
  l.getname();
  t= l.TimeChecker();
  print("${t.hour}:${t.minute}");
  r=l.result(t);
  print("$r");
  }
  else if(c==2){
    login n = login();
    n.getname();
    T= n.TimeChecker();
     print("${T.hour}:${T.minute}");
     i=n.logout(T);
     print("$i");
  }
}
