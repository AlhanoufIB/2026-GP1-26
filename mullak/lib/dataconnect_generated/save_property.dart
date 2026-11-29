part of 'generated.dart';

class SavePropertyVariablesBuilder {
  String propertyId;

  final FirebaseDataConnect _dataConnect;
  SavePropertyVariablesBuilder(this._dataConnect, {required  this.propertyId,});
  Deserializer<SavePropertyData> dataDeserializer = (dynamic json)  => SavePropertyData.fromJson(jsonDecode(json));
  Serializer<SavePropertyVariables> varsSerializer = (SavePropertyVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SavePropertyData, SavePropertyVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SavePropertyData, SavePropertyVariables> ref() {
    SavePropertyVariables vars= SavePropertyVariables(propertyId: propertyId,);
    return _dataConnect.mutation("SaveProperty", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SavePropertySavedPropertyUpsert {
  final String businessOwnerId;
  final String propertyId;
  SavePropertySavedPropertyUpsert.fromJson(dynamic json):
  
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

    final SavePropertySavedPropertyUpsert otherTyped = other as SavePropertySavedPropertyUpsert;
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

  SavePropertySavedPropertyUpsert({
    required this.businessOwnerId,
    required this.propertyId,
  });
}

@immutable
class SavePropertyData {
  final SavePropertySavedPropertyUpsert savedProperty_upsert;
  SavePropertyData.fromJson(dynamic json):
  
  savedProperty_upsert = SavePropertySavedPropertyUpsert.fromJson(json['savedProperty_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SavePropertyData otherTyped = other as SavePropertyData;
    return savedProperty_upsert == otherTyped.savedProperty_upsert;
    
  }
  @override
  int get hashCode => savedProperty_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['savedProperty_upsert'] = savedProperty_upsert.toJson();
    return json;
  }

  SavePropertyData({
    required this.savedProperty_upsert,
  });
}

@immutable
class SavePropertyVariables {
  final String propertyId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SavePropertyVariables.fromJson(Map<String, dynamic> json):
  
  propertyId = nativeFromJson<String>(json['propertyId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SavePropertyVariables otherTyped = other as SavePropertyVariables;
    return propertyId == otherTyped.propertyId;
    
  }
  @override
  int get hashCode => propertyId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['propertyId'] = nativeToJson<String>(propertyId);
    return json;
  }

  SavePropertyVariables({
    required this.propertyId,
  });
}

