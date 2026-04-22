class ApiService{
  Future<Map<String, dynamic>> getUser()async{
    Future.delayed(Duration(seconds: 1));
    return {
      "name": "lotus",
      "age": 25
    };
  }
}