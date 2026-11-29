part of 'generated.dart';

class GetMySavedPropertyIdsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetMySavedPropertyIdsVariablesBuilder(this._dataConnect, );
  Deserializer<GetMySavedPropertyIdsData> dataDeserializer = (dynamic json)  => GetMySavedPropertyIdsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetMySavedPropertyIdsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<GetMySavedPropertyIdsData, void> ref() {
    
    return _dataConnect.query("GetMySavedPropertyIds", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetMySavedPropertyIdsSavedProperties {
  final String propertyId;
  GetMySavedPropertyIdsSavedProperties.fromJson(dynamic json):
  
  propertyId = nativeFromJson<String>(json['propertyId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMySavedPropertyIdsSavedProperties otherTyped = other as GetMySavedPropertyIdsSavedProperties;
    return propertyId == otherTyped.propertyId;
    
  }
  @override
  int get hashCode => propertyId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['propertyId'] = nativeToJson<String>(propertyId);
    return json;
  }

  GetMySavedPropertyIdsSavedProperties({
    required this.propertyId,
  });
}

@immutable
class GetMySavedPropertyIdsData {
  final List<GetMySavedPropertyIdsSavedProperties> savedProperties;
  GetMySavedPropertyIdsData.fromJson(dynamic json):
  
  savedProperties = (json['savedProperties'] as List<dynamic>)
        .map((e) => GetMySavedPropertyIdsSavedProperties.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMySavedPropertyIdsData otherTyped = other as GetMySavedPropertyIdsData;
    return savedProperties == otherTyped.savedProperties;
    
  }
  @override
  int get hashCode => savedProperties.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['savedProperties'] = savedProperties.map((e) => e.toJson()).toList();
    return json;
  }

  GetMySavedPropertyIdsData({
    required this.savedProperties,
  });
}

