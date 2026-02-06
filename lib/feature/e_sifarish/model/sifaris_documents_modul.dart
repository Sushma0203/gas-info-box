

import 'dart:io';

class SifarisDocumentsModel{
  List<Field>? fields;
  List<Documents>? documents;
  bool? isTaxcodeRequired;

  SifarisDocumentsModel.formJson(Map<String,dynamic> map){
    this.isTaxcodeRequired = map['is_taxcode_required'];
    if(map['fields']!=null){
      this.fields =[];
      for(var jsonData in map['fields']){
        this.fields?.add(Field.formJson(jsonData));
      }

    }

    if(map['documents']!=null){
      documents =<Documents>[];
      map['documents'].forEach((v){
        documents?.add(new Documents.fromJson(v));
      });
    }
  }
}

class Field{

  String? key;
  String? type;
  bool? required;
  List<Option>? options;
  String? labelNp;
  String? labelEn;
  bool? dropdown;
  String? format;
  dynamic currentValue;

  Field.formJson(Map<String,dynamic> map){
    key = map['key'];
    type = map['type'];
    required = map['required'];
    options = [];
    if(map['options']!=null) {
      for (var jsonData in map['options']) {
        this.options!.add(Option.fromJson(jsonData));
      }
    }
    labelNp = map['label_np'];
    labelEn = map['label_en'];
    dropdown = map['dropdown'];
    format = map['format'];

  }
}

class Option{
  String? key;
  String? value;

  Option.fromJson(Map<String,dynamic> map){
    key =map['key'];
    value =map['value'];
  }
}

class Documents{
  String? key;
  String? type;
  bool? required;
  String? labelNp;
  String? labelEn;
  File? selectedFile;


  Documents.fromJson(Map<String,dynamic> map){
    key = map['key'];
    type = map['type'];
    required = map['required'];
    labelNp = map['label_np'];
    labelEn = map['label_en'];

  }
}

