// ignore_for_file: avoid_print

import 'package:oil_system/data/network/base_api_service.dart';
import 'package:oil_system/data/network/network_api_service.dart';
import 'package:oil_system/resources/app_urls.dart';

class AppRepo {
  final BaseApiServices apiServices = NetworkApiServices();

  Future<dynamic> vehicleSearch(String query) async {
    try {
      final response = await apiServices.getGetApiResponse(
        '${AppUrls.vehicleSearch}?car_no=$query',
      );
      return response;
    } catch (e) {
      print('error: $e');
      rethrow;
    }
  }

  Future<dynamic> vehicleInvoice(String id) async {
    try {
      final response = await apiServices.getGetApiResponse(
        '${AppUrls.vehicleInvoice}?id=$id',
      );
      return response;
    } catch (e) {
      print('error: $e');
      rethrow;
    }
  }
}
