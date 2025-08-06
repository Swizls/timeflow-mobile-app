class ServiceLocator{
  static List<IService> _services = [];

  static void register(IService service){
    _services.add(service);
  }

  static T get<T>(){
    return _services.firstWhere((element) => element is T) as T;
  }
}

class IService {}