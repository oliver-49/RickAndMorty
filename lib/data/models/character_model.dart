class CharacterModel{

  late int id;
  late String name;
  late String status;
  late String species;
  late String type;
  late String gender;
  late String image;
  late String url;
  late String created;
  late Map <String,dynamic> origin;
  late Map <String,dynamic> location;
  late List <dynamic> episode;

  CharacterModel.fromJson(Map<String,dynamic> json){
    this.id=json['id'];
    this.name=json['name'];
    this.status=json['status'];
    this.species=json['species'];
    this.type=json['type'];
    this.gender=json['gender'];
    this.image=json['image'];
    this.url=json['url'];
    this.created=json['created'];
    this.origin=json['origin'];
    this.location=json['location'];
    this.episode=json['episode'];

  }
}