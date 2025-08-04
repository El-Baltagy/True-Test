class StatesResponse {
  bool? success;
  List<StateResponse>? states;

  StatesResponse({this.success, this.states});

  StatesResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['message'] != null) {
      states = <StateResponse>[];
      json['message'].forEach((v) {
        states!.add(StateResponse.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (states != null) {
      data['message'] = states!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class StateResponse {
  int? id;
  String? name;

  StateResponse({this.id, this.name});

  StateResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }

  @override
  bool operator ==(Object other) => identical(this, other) || other is StateResponse && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}