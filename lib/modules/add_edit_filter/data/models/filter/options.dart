class OptionsResponse {
  List<Option>? data;

  OptionsResponse({this.data});

  OptionsResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Option>[];
      json['data'].forEach((v) {
        data!.add(Option.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Option {
  int? id;
  int? categoryId;
  String? inputLabel,inputLabel2;
  String? inputType;
  String? inputName;
  List<AttrOptions>? attrOptions;

  Option({this.id, this.categoryId, this.inputLabel2, this.inputLabel, this.inputType, this.inputName, this.attrOptions});

  Option.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    inputLabel2 = json['input_label2'] ;
    categoryId = json['category_id'];
    inputLabel = json['input_label'];
    inputType = json['input_type'];
    inputName = json['input_name'];
    if (json['attr_options'] != null) {
      attrOptions = <AttrOptions>[];
      json['attr_options'].forEach((v) {
        attrOptions!.add(AttrOptions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['input_label2'] = inputLabel2;
    data['category_id'] = categoryId;
    data['input_label'] = inputLabel;
    data['input_type'] = inputType;
    data['input_name'] = inputName;
    if (attrOptions != null) {
      data['attr_options'] = attrOptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  @override
  bool operator ==(Object other) => identical(this, other) || other is Option && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class AttrOptions {
  int? id;
  int? attributeId;
  String? name;
  String? label;

  AttrOptions({this.id, this.attributeId, this.name, this.label});

  AttrOptions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    attributeId = json['attribute_id'];
    name = json['name'];
    label = json['label'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['attribute_id'] = attributeId;
    data['name'] = name;
    data['label'] = label;
    return data;
  }

  @override
  bool operator ==(Object other) => identical(this, other) || other is AttrOptions && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

enum OptionType { text,textNumber, singleSelect, multiSelect }

extension OptionEx on Option? {
  OptionType? getType() {
    if (this?.inputType == "text") return OptionType.text;
    if (this?.inputType == "number") return OptionType.textNumber;
    if (this?.inputType == "select") return OptionType.singleSelect;
    if (this?.inputType == "radio") return OptionType.singleSelect;
    if(this?.inputType == "checkbox") return OptionType.multiSelect; //todo
    return null;
  }
}

extension OptionsResponseEx on List<Option>? {
  List<OptionToEdit> toOptionsToEdit(String? txt) {
    if (this == null) return [];
    return this?.map((e) => OptionToEdit(option: e, hint2: txt)).toList() ?? [];
  }
}

class OptionToEdit {
  Option option;
  String? initValue,hint2;
  List<AttrOptions>? initAttr;

  OptionToEdit({
    required this.option,
    required this.hint2,
    this.initValue, this.initAttr});
}
