import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:gas_flutter/core/app_template/model/meta_model.dart';

List<T> getPaginationListData<T>({
  required List<T> stateData,
  required bool isToRefresh,
  required Response<dynamic> l,
  required Function fromJson,
}) {
  try {
    Map<String, dynamic> mapData = l.data != null && l.data is Map
        ? Map<String, dynamic>.from(l.data)
        : <String, dynamic>{};

    List<dynamic>? dynamicList;

    if (mapData.containsKey('data') && mapData['data'] is List) {
      // original case: "data" is a List
      dynamicList = List<dynamic>.from(mapData['data']);
    } else if (mapData['data'] is Map &&
        (mapData['data'] as Map).containsKey('data') &&
        (mapData['data']['data'] is List)) {
      // new case: nested list inside "data"
      dynamicList = List<dynamic>.from(mapData['data']['data']);
    }

    if (dynamicList == null) {
      log(':::GET PAGINATION DATA TYPE ::: $T ::: CASTING ERROR ::: SUCCESS DATA DOES NOT RETURN DATA ON STANDARD FORMAT :::');
      return stateData;
    }

    if (dynamicList.isEmpty) {
      return <T>[];
    }

    // parse list into T
    List<T> parsedList =
        dynamicList.where((e) => e != null).map<T>((e) => fromJson(e)).toList();

    // decide base list (refresh or append)
    List<T> returnList = isToRefresh ? <T>[] : <T>[...stateData];

    if (parsedList.isNotEmpty) {
      returnList.addAll(parsedList);
    }
    return returnList;
  } catch (e) {
    log(':::GET PAGINATION DATA TYPE ::: $T ::: CASTING ERROR ::: $e');
    return stateData;
  }
}

// Helper: find the first List inside a Map by common keys, else the first List-valued entry.
List<dynamic>? _extractFirstList(Map dataObj) {
  final commonKeys = ['data', 'items', 'results', 'rows'];
  for (final k in commonKeys) {
    final v = dataObj[k];
    if (v is List) return List<dynamic>.of(v);
  }
  // fallback: pick the first List value in the map (ignores meta/errors)
  for (final v in dataObj.values) {
    if (v is List) return List<dynamic>.of(v);
  }
  return null;
}

MetaModel getCurrentStatePage({required Response<dynamic> l}) {
  try {
    Map<String, dynamic> lData =
        l.data != null && l.data is Map ? l.data : <String, dynamic>{};

    Map<String, dynamic>? metaData;

    if (lData.containsKey('meta') && lData['meta'] is Map) {
      // original case: top-level meta
      metaData = Map<String, dynamic>.from(lData['meta']);
    } else if (lData['data'] is Map &&
        (lData['data'] as Map).containsKey('meta') &&
        (lData['data']['meta'] is Map)) {
      // new case: nested meta inside "data"
      metaData = Map<String, dynamic>.from(lData['data']['meta']);
    }

    if (metaData != null && metaData.isNotEmpty) {
      MetaModel meta = MetaModel.fromJson(metaData);
      return meta.copyWith(currentPage: (meta.currentPage ?? 0) + 1);
    } else {
      log(':::GET CURRENT PAGE ::: CASTING ERROR :::');
      return MetaModel().copyWith(currentPage: 1, lastPage: 1, total: 0);
    }
  } catch (e) {
    log(':::GET CURRENT PAGE ::: CASTING ERROR :::');
    return MetaModel().copyWith(currentPage: 1, lastPage: 1, total: 0);
  }
}

List<T> getSuccessDataOnList<T>({
  required Response<dynamic> l,
  required Function fromJson,
}) {
  try {
    if (l.data != null && l.data is List) {
      List<dynamic> dynamicList = List<dynamic>.of(l.data);
      if (dynamicList.isEmpty) {
        return <T>[];
      } else {
        List<T> parsedList = dynamicList
            .where((e) => e != null)
            .map<T>((e) => fromJson(e))
            .toList();
        return parsedList;
      }
    } else if (l.data != null && l.data is Map) {
      Map<String, dynamic> responseData = l.data;
      if (responseData.isNotEmpty && responseData.containsKey('data')) {
        List<dynamic> dynamicList = List<dynamic>.of(l.data['data']);
        if (dynamicList.isEmpty) {
          return <T>[];
        } else {
          List<T> parsedList = dynamicList
              .where((e) => e != null)
              .map<T>((e) => fromJson(e))
              .toList();
          return parsedList;
        }
      } else {
        log(':::FROM MAP RETURN LIST ::: EMPTY ::: $T :::');
        return <T>[];
      }
    } else {
      log(':::RETURN LIST ::: EMPTY ::: $T :::');
      return <T>[];
    }
  } catch (e) {
    log(':::RETURN LIST ::: CASTING ERROR ::: $T :::');
    return <T>[];
  }
}

T? getSuccessDataOnMap<T>({
  required Response<dynamic> l,
  required Function fromJson,
}) {
  T? model;
  try {
    if (l.data != null && l.data is Map) {
      Map<String, dynamic> dynamicData = Map<String, dynamic>.of(l.data);
      if (dynamicData.isEmpty) {
        return model;
      }
      if (dynamicData.containsKey('data') && dynamicData['data'] is Map) {
        Map<String, dynamic> dynamicData1 = dynamicData['data'];
        if (dynamicData1.isEmpty) {
          return model;
        }
        try {
          model = fromJson(dynamicData1);
        } catch (e) {
          log(':::getSuccessDataOnMap 0::: TYPE CASTING ERROR :::');
          log(e.toString());
        }
      } else {
        try {
          model = fromJson(dynamicData);
        } catch (e) {
          log(':::getSuccessDataOnMap 1::: TYPE CASTING ERROR ::: ');
          log(e.toString());
        }
      }
    } else {
      log(':::getSuccessDataOnMap 2::: TYPE ERROR ::: \n $l');
      return model;
    }
  } catch (e) {
    log(e.toString());
  }
  return model;
}
