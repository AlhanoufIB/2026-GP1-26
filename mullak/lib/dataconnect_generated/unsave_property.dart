part of 'generated.dart';

class UnsavePropertyVariablesBuilder {
  String propertyId;

  final FirebaseDataConnect _dataConnect;
  UnsavePropertyVariablesBuilder(this._dataConnect, {required  this.propertyId,});
  Deserializer<UnsavePropertyData> dataDeserializer = (dynamic json)  => UnsavePropertyData.fromJson(jsonDecode(json));
  Serializer<UnsavePropertyVariables> varsSerializer = (UnsavePropertyVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UnsavePropertyData, UnsavePropertyVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UnsavePropertyData, UnsavePropertyVariables> ref() {
    UnsavePropertyVariables vars= UnsavePropertyVariables(propertyId: propertyId,);
    return _dataConnect.mutation("UnsaveProperty", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UnsavePropertySavedPropertyDelete {
  final String businessOwnerId;
  final String propertyId;
  UnsavePropertySavedPropertyDelete.fromJson(dynamic json):
  
  businessOwnerId = nativeFromJson<String>(json['businessOwnerId']),
  propertyId = nativeFromJson<String>(json['propertyId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UnsavePropertySavedPropertyDelete otherTyped = other as UnsavePropertySavedPropertyDelete;
    return businessOwnerId == otherTyped.businessOwnerId && 
    propertyId == otherTyped.propertyId;
    
  }
  @override
  int get hashCode => Object.hashAll([businessOwnerId.hashCode, propertyId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['businessOwnerId'] = nativeToJson<String>(businessOwnerId);
    json['propertyId'] = nativeToJson<String>(propertyId);
    return json;
  }

  UnsavePropertySavedPropertyDelete({
    required this.businessOwnerId,
    required this.propertyId,
  });
}

@immutable
class UnsavePropertyData {
  final UnsavePropertySavedPropertyDelete? savedProperty_delete;
  UnsavePropertyData.fromJson(dynamic json):
  
  savedProperty_delete = json['savedProperty_delete'] == null ? null : UnsavePropertySavedPropertyDelete.fromJson(json['savedProperty_delete']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UnsavePropertyData otherTyped = other as UnsavePropertyData;
    return savedProperty_delete == otherTyped.savedProperty_delete;
    
  }
  @override
  int get hashCode => savedProperty_delete.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (savedProperty_delete != null) {
      json['savedProperty_delete'] = savedProperty_delete!.toJson();
    }
    return json;
  }

  UnsavePropertyData({
    this.savedProperty_delete,
  });
}

@immutable
class UnsavePropertyVariables {
  final String propertyId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UnsavePropertyVariables.fromJson(Map<String, dynamic> json):
  
  propertyId = nativeFromJson<String>(json['propertyId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UnsavePropertyVariables otherTyped = other as UnsavePropertyVariables;
    return propertyId == otherTyped.propertyId;
    
  }
  @override
  int get hashCode => propertyId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['propertyId'] = nativeToJson<String>(propertyId);
    return json;
  }

  UnsavePropertyVariables({
    required this.propertyId,
  });
}

