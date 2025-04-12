/// id : 1
/// name : "Bacon,Egg & Cheese Biscuit"
/// images : [{"sm":"https://s7d1.scene7.com/is/image/mcdonalds/t-mcdonalds-Bacon-Egg-Cheese-Biscuit-Regular-Size-Biscuit-1:1-4-product-tile-desktop"},{"lg":"https://s7d1.scene7.com/is/image/mcdonalds/t-mcdonalds-Bacon-Egg-Cheese-Biscuit-Regular-Size-Biscuit-1:product-header-desktop?wid=829&hei=455&dpr=off"}]
/// desc : "The McDonald's Bacon, Egg & Cheese Biscuit breakfast sandwich features a warm, buttermilk biscuit brushed with real butter, thick cut Applewood smoked bacon, a fluffy folded egg, and a slice of melty American cheese. There are 460 calories in a Bacon, Egg & Cheese Biscuit at McDonald's. "
/// ingredients : [{"id":1,"name":"Biscuit","img":"https://s7d1.scene7.com/is/image/mcdonalds/biscuit"},{"id":2,"name":"Folded Egg","img":"https://s7d1.scene7.com/is/image/mcdonalds/folded_egg"},{"id":3,"name":"Pasteurized Process American Cheese","img":"https://s7d1.scene7.com/is/image/mcdonalds/ingredient_american_cheese_180x180"},{"id":4,"name":"Thick Cut Applewood Smoked Bacon","img":"https://s7d1.scene7.com/is/image/mcdonalds/applewood_bacon"},{"id":5,"name":"Salted Butter","img":"https://s7d1.scene7.com/is/image/mcdonalds/butter_salted"},{"id":6,"name":"Clarified Butter","img":"https://s7d1.scene7.com/is/image/mcdonalds/clarified_butter"}]
/// price : 3.23
/// veg : false

class FoodListModel {
  FoodListModel({
    num? id,
    String? name,
    List<Images>? images,
    String? desc,
    List<Ingredients>? ingredients,
    num? price,
    bool? veg,
  }) {
    _id = id;
    _name = name;
    _images = images;
    _desc = desc;
    _ingredients = ingredients;
    _price = price;
    _veg = veg;
  }

  FoodListModel.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    if (json['images'] != null) {
      _images = [];
      json['images'].forEach((v) {
        _images?.add(Images.fromJson(v));
      });
    }
    _desc = json['desc'];
    if (json['ingredients'] != null) {
      _ingredients = [];
      json['ingredients'].forEach((v) {
        _ingredients?.add(Ingredients.fromJson(v));
      });
    }
    _price = json['price'];
    _veg = json['veg'];
  }
  num? _id;
  String? _name;
  List<Images>? _images;
  String? _desc;
  List<Ingredients>? _ingredients;
  num? _price;
  bool? _veg;
  FoodListModel copyWith({
    num? id,
    String? name,
    List<Images>? images,
    String? desc,
    List<Ingredients>? ingredients,
    num? price,
    bool? veg,
  }) =>
      FoodListModel(
        id: id ?? _id,
        name: name ?? _name,
        images: images ?? _images,
        desc: desc ?? _desc,
        ingredients: ingredients ?? _ingredients,
        price: price ?? _price,
        veg: veg ?? _veg,
      );
  num? get id => _id;
  String? get name => _name;
  List<Images>? get images => _images;
  String? get desc => _desc;
  List<Ingredients>? get ingredients => _ingredients;
  num? get price => _price;
  bool? get veg => _veg;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    if (_images != null) {
      map['images'] = _images?.map((v) => v.toJson()).toList();
    }
    map['desc'] = _desc;
    if (_ingredients != null) {
      map['ingredients'] = _ingredients?.map((v) => v.toJson()).toList();
    }
    map['price'] = _price;
    map['veg'] = _veg;
    return map;
  }
}

/// id : 1
/// name : "Biscuit"
/// img : "https://s7d1.scene7.com/is/image/mcdonalds/biscuit"

class Ingredients {
  Ingredients({
    num? id,
    String? name,
    String? img,
  }) {
    _id = id;
    _name = name;
    _img = img;
  }

  Ingredients.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _img = json['img'];
  }
  num? _id;
  String? _name;
  String? _img;
  Ingredients copyWith({
    num? id,
    String? name,
    String? img,
  }) =>
      Ingredients(
        id: id ?? _id,
        name: name ?? _name,
        img: img ?? _img,
      );
  num? get id => _id;
  String? get name => _name;
  String? get img => _img;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['img'] = _img;
    return map;
  }
}

/// sm : "https://s7d1.scene7.com/is/image/mcdonalds/t-mcdonalds-Bacon-Egg-Cheese-Biscuit-Regular-Size-Biscuit-1:1-4-product-tile-desktop"

class Images {
  Images({
    String? sm,
  }) {
    _sm = sm;
  }

  Images.fromJson(dynamic json) {
    _sm = json['sm'];
  }
  String? _sm;
  Images copyWith({
    String? sm,
  }) =>
      Images(
        sm: sm ?? _sm,
      );
  String? get sm => _sm;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['sm'] = _sm;
    return map;
  }
}
