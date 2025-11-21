import 'package:json_annotation/json_annotation.dart'; 
  
part 'living_style_model.g.dart';


@JsonSerializable()
  class LivingStyleModel extends Object {

  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'image')
  String image;

  @JsonKey(name: 'rented_props_count')
  int? rented_props_count;

  LivingStyleModel(this.name,this.image,this.rented_props_count);

  factory LivingStyleModel.fromJson(Map<String, dynamic> srcJson) => _$LivingStyleModelFromJson(srcJson);

  Map<String, dynamic> toJson() => _$LivingStyleModelToJson(this);

}

  
