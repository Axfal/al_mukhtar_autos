  import 'package:flutter/material.dart';
  import '../model/vehicle_invoice_model.dart';
  import '../model/vehicle_search_model.dart';
  import '../repository/app_repo.dart';

  enum Status { idle, loading, success, error }

  class AppProvider extends ChangeNotifier {
    final AppRepo _appRepo = AppRepo();

    Status vehicleSearchStatus = Status.idle;
    VehicleSearchModel? vehicleSearchResult;
    String vehicleSearchError = '';

    Status vehicleInvoiceStatus = Status.idle;
    VehicleInvoiceModel? vehicleInvoiceResult;
    String vehicleInvoiceError = '';

    Future<void> searchVehicle(String query) async {
      vehicleSearchStatus = Status.loading;
      vehicleSearchError = '';
      notifyListeners();

      try {
        final response = await _appRepo.vehicleSearch(query);

        if (response['status'] == 'success' && response['data'] != null) {
          vehicleSearchResult = VehicleSearchModel.fromJson(response);
          vehicleSearchStatus = Status.success;
        } else {
          vehicleSearchStatus = Status.error;
          vehicleSearchError = response['message'] ?? 'No data found';
        }
      } catch (e) {
        vehicleSearchStatus = Status.error;
        vehicleSearchError = e.toString();
      }

      notifyListeners();
    }

    Future<void> fetchVehicleInvoice(String id) async {
      vehicleInvoiceStatus = Status.loading;
      vehicleInvoiceError = '';
      notifyListeners();

      try {
        final response = await _appRepo.vehicleInvoice(id);

        if (response['status'] == 'success' && response['data'] != null) {
          vehicleInvoiceResult = VehicleInvoiceModel.fromJson(response);
          vehicleInvoiceStatus = Status.success;
        } else {
          vehicleInvoiceStatus = Status.error;
          vehicleInvoiceError = response['message'] ?? 'No data found';
        }
      } catch (e) {
        vehicleInvoiceStatus = Status.error;
        vehicleInvoiceError = e.toString();
      }

      notifyListeners();
    }

    void resetVehicleSearch() {
      vehicleSearchResult = null;
      vehicleSearchStatus = Status.idle;
      vehicleSearchError = '';
      notifyListeners();
    }

    void resetVehicleInvoice() {
      vehicleInvoiceResult = null;
      vehicleInvoiceStatus = Status.idle;
      vehicleInvoiceError = '';
      notifyListeners();
    }
  }
