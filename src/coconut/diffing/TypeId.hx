package coconut.diffing;

abstract TypeId(Int) to Int {
  /**
    Null until the first id is taken. Neither `__init__` nor an initializer: TypeIds are made by
    other classes' static initializers (the factories' `TYPE`s), and Haxe documents no order
    between those and this class's static initialization (hxmc runs an `__init__` after the
    statics of classes it reaches earlier, which reset the counter and repeated ids). TypeIds are
    made once per node type, so the test costs nothing.
  **/
  static var idCounter:Null<Int>;

  public inline function new()
    this = next();

  static function next():Int {
    final id = switch idCounter {
      case null: 0;
      case v: v;
    }
    idCounter = id + 1;
    return id;
  }
}
