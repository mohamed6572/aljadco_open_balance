
import 'dart:async';

import 'package:aljadco_open_balance/view/client_feature/models/client_responce_model.dart';
import 'package:aljadco_open_balance/view/client_feature/models/get_client_body.dart';import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io' show Platform;
import '../../../core/widgets/location_service.dart';
import '../../../models/client_init_model.dart';
import '../../../models/clients_model.dart';
import '../models/client_by_id_responce_model.dart';
import '../models/update_client_body.dart';
import '../models/update_client_responce.dart';
import '../repository/client_repository.dart';

part 'client_state.dart';

class ClientCubit extends Cubit<ClientState> {
  final ClientRepository repository;

  ClientCubit(this.repository) : super(ClientInitial());

  static ClientCubit get(context) => BlocProvider.of(context);
  final TextEditingController searchController = TextEditingController();
  Timer? debounce;

  void onSearchChanged(String query) {
    debounce?.cancel();
    debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.isNotEmpty) {
        searchClientsRemote(query);
      } else {
        clearSearch();
      }
    });
  }
  // Inside ClientCubit

  final TextEditingController nameAR = TextEditingController();
  final TextEditingController nameEN = TextEditingController();
  final TextEditingController phoneN = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController nationalAddress = TextEditingController();
  final TextEditingController taxN = TextEditingController();
  final TextEditingController branchName = TextEditingController();
  final List<subClientModel>? clientBranchs = [];
  final TextEditingController descountN = TextEditingController(text: '0');
  ClientResponse? clientResponse;
  double? longitude;
  double? latitude;
  ClientResponceModel? clientResponceModel;
  ClientInitModel? clientInitModel;
  List<ClientPagedResult>? clients;
  int currentPage = 1;
  int pageSize = 50;
  bool isTable = true;
  bool isGride = false;

  void changeView(text) {

    if (text == 'table') {
      isTable = true;
      isGride = false;
      emit(ChangeView());
    }
    if (text == 'gride') {
      isTable = false;
      isGride = true;
      emit(ChangeView());
    }
    if (text == 'list') {
      isTable = false;
      isGride = false;
      emit(ChangeView());
    }
  }
  // Future<void> getClients({
  //   int pageNumber = 1,
  //   int pageSize = 50,
  //   bool isLoadingMore = false,
  // }) async
  // {
  //   if (!isLoadingMore) {
  //     clients = [];
  //     emit(GetClientsLoading(isLoadingMore: false));
  //   } else {
  //     emit(GetClientsLoading(isLoadingMore: true));
  //   }
  //
  //   try {
  //     final response = await repository.getClients(GetClientBody(
  //       pageNumber: pageNumber,
  //       pageSize: pageSize,
  //     ));
  //
  //     if (response.obj != null && response.obj!.pagedResult!.isNotEmpty) {
  //       if (isLoadingMore) {
  //         clients?.addAll(response.obj!.pagedResult!);
  //       } else {
  //         clients = response.obj!.pagedResult;
  //
  //       }
  //       emit(GetClientsSuccess());
  //     } else {
  //       emit(GetClientsError('لا يوجد المزيد من العملاء'));
  //     }
  //   } catch (e) {
  //     emit(GetClientsError('حدث خطأ أثناء تحميل البيانات: $e'));
  //   }
  // }
  Future<void> getClientsById({
    required num id
  }) async
  {

      emit(GetClientByIdLoading());


    try {
      final response = await repository.clientById(
        id
      );

      if (response.isSuccess== true) {

          clientResponse = response;
          nameAR.text=clientResponse?.obj?.model?.nameAr??'';
          nameEN.text=clientResponse?.obj?.model?.nameEn??'';
          phoneN.text=clientResponse?.obj?.model?.phoneNo??'';
          address.text=clientResponse?.obj?.model?.address??'';
          nationalAddress.text=clientResponse?.obj?.model?.nationalAddress??'';
          taxN.text=clientResponse?.obj?.model?.taxNo??'';
          descountN.text=clientResponse?.obj?.model?.defaultDiscPer.toString()??'0';
          longitude = double.tryParse(clientResponse?.obj?.model?.longitude??'0.0');
          latitude =double.tryParse(clientResponse?.obj?.model?.latitude??'0.0');
          latitude =double.tryParse(clientResponse?.obj?.model?.latitude??'0.0');
          clientBranchs?.clear();
          clientBranchs?.addAll(clientResponse?.obj?.subClients??[]);
          emit(GetClientByIdSuccess());
        }else{
          emit(GetClientByIdError('لا يوجد عميل بهذا المعرف'));
        }


    } catch (e) {
      emit(GetClientByIdError('حدث خطأ أثناء تحميل البيانات: $e'));
    }
  }
  List<ClientPagedResult>? searchResults = [];
  int searchPage = 1;
  String currentSearchQuery = "";
  bool hasMoreData = true;

// Reset search and return to normal list
  void clearSearch() {
    searchResults = [];
    currentSearchQuery = "";
    searchPage = 1;
    emit(GetClientsSuccess());
  }

  Future<void> searchClientsRemote(String query, {bool isLoadMore = false}) async {
    if (!isLoadMore) {
      searchPage = 1;
      searchResults = [];
      emit(GetClientsLoading(isLoadingMore: false));
    } else {
      emit(GetClientsLoading(isLoadingMore: true));
    }

    currentSearchQuery = query;

    try {
      // Assuming your API supports pagination for search: query, page, pageSize
      final response = await repository.searchClients(query);

      if (response.obj != null && response.obj!.isNotEmpty) {
        final newResults = ClientPagedResult().fromList(response.obj!);
        if (isLoadMore) {

          searchResults!.addAll(newResults);
          print('===========search===================');
          print(searchResults?.length);
          print('===========end===================');
        } else {

          searchResults = newResults;
          print('===========search===================');
          print(searchResults?.length);
          print('===========end===================');
        }
        searchPage++;
        emit(GetClientsSuccess());
      } else {
        if (!isLoadMore) searchResults = [];
        emit(GetClientsSuccess());
      }
    } catch (e) {
      emit(GetClientsError(e.toString()));
    }
  }

  Future<void> getClients({bool isLoadMore = false}) async {
    if (state is GetClientsLoading) return; // Prevent duplicate calls

    if (!isLoadMore) {
      currentPage = 1;
      clients = [];
      emit(GetClientsLoading(isLoadingMore: false));
    } else {
      emit(GetClientsLoading(isLoadingMore: true));
    }

    try {
      final response = await repository.getClients(GetClientBody(
        pageNumber: currentPage,
        pageSize: 50,
      ));

      final newItems = response.obj?.pagedResult ?? [];

      if (newItems.isNotEmpty) {
        if (isLoadMore) {
          clients!.addAll(newItems);
        } else {
          clients = newItems;
        }
        currentPage++;
        emit(GetClientsSuccess());
      } else {
        hasMoreData = false;
        emit(GetClientsSuccess());
      }
    } catch (e) {
      emit(GetClientsError(e.toString()));
    }
  }
  // bool isLoadingMore = false;
  //
  // Future<void> searchClientsRemote(String query) async {
  //   emit(GetClientsLoading(isLoadingMore: false));
  //   try {
  //     final response = await repository.searchClients(query); // API خاص بالبحث
  //     if (response.obj != null && response.obj!.isNotEmpty) {
  //       searchResults = ClientPagedResult().fromList(response.obj!);
  //
  //       emit(GetClientsSuccess());
  //     } else {
  //       searchResults = [];
  //       emit(GetClientsSuccess());
  //     }
  //   } catch (e) {
  //     emit(GetClientsError('حدث خطأ أثناء البحث: $e'));
  //   }
  // }
  //
  // void clearSearch() {
  //   searchResults = [];
  //   emit(GetClientsSuccess());
  // }


  Future<void> updateClient(subClientModel client) async
  {
    emit(UpdateClientsLoading());
    client.longitude=longitude.toString();
    client.latitude=latitude.toString();
    client.nameAr=nameAR.text;
    client.nameEn=nameEN.text;
    client.address=address.text;
    client.nationalAddress=nationalAddress.text;
    client.taxNo=taxN.text;
    client.phoneNo=phoneN.text;
    client.defaultDiscPer=num.tryParse(descountN.text);
    // client.copyWith(
    //   // nameAr: nameAR.text,
    //   // nameEn: nameEN.text,
    //   // phoneNo: phoneN.text,
    //   // address: address.text,
    //   // taxNo: taxN.text,
    //   // defaultDiscPer: int.parse(descountN.text),
    //   latitude: latitude.toString(),
    //   longitude: longitude.toString(),
    // );
    UpdateClientBody model= client.toUpdateClientBody(
      sunClientBranches: clientBranchs?.map((e)=>e.nameAr??'').toList()??[],
    );
    // UpdateClientBody model= UpdateClientBody(
    //   // latitude: latitude.toString(),
    //   // longitude: longitude.toString(),
    //   id: client.id,
    //   clientCode: client.clientCode,
    //   branchId: client.branchId,
    //   customerGroupName: client.customerGroupName,
    //   customerGroups: client.customerGroups
    // );


    // UpdateClientBody(
    //  nameAr: nameAR.text==''?null:nameAR.text,
    //   id: client.id,
    //   no: client.no,
    //   clientCode: client.clientCode,
    //   branchId: client.branchId,
    //   customerGroups: client.customerGroups,
    //  // cityName: client.cityName,
    //   customerGroupName: client.customerGroupName,
    //
    //   nameEn: nameEN.text==''?null:nameEN.text,
    //   phoneNo: phoneN.text==''?null:phoneN.text,
    //   address: address.text==''?null:address.text,
    //   taxNo: taxN.text==''?null:taxN.text,
    //   defaultDiscPer: int.parse(descountN.text),
    //   latitude: latitude.toString(),
    //   longitude: longitude.toString(),
    // );toString
    try {
      UpdateClientResponce responce = await repository.updateClient(
           model);
      if ( responce.isSuccess == true) {
       print('done');


        emit(UpdateClientsSuccess(responce.message??''));
      }else{
        emit(UpdateClientsError(responce.message??'حدث خطأ ما'));
      }

      print('spendStorageList ${clientResponceModel?.obj?.pagedResult}');
    } catch (e) {
      print('error $e');
      emit(UpdateClientsError(e.toString()));
    }
  }

  final LocationService _locationService = LocationService();

  Future<void> getLocationData() async {
    emit(LocationLoading());
    try {
      LocationData? locationData = await _locationService.getLocationOnce();
      if (locationData != null) {
        longitude = locationData.longitude;
        latitude = locationData.latitude;
        getPlaceName(locationData.latitude??0.0,locationData.longitude??0.0);

        emit(LocationLoaded(
            latitude: locationData.latitude!,
            longitude: locationData.longitude!));
      } else {
        emit(LocationError("Failed to fetch location"));
      }
    } catch (e) {
      emit(LocationError("Error occurred while fetching location: $e"));
    }
  }
  void clearSelectedItems() {

    emit(ClearSelectedItemsState());
  }

  void clearAll() {

    emit(ClearSelectedItemsState());
  }


  void dispose() {

    emit(ClientInitial()); // Reset to the initial state
  }
  String? placeName;

  Future<void> getPlaceName(double lat, double lng) async {
    emit(GetLocationNameLoading());

    try {
      final placemarks = await placemarkFromCoordinates(lat, lng);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;

        // build safe name
        final parts = [
          place.street,
          place.locality,
          place.country,
        ]..removeWhere((e) => e == null || e.isEmpty);

        placeName = parts.join(', ');

        emit(GetLocationNameSuccess(placeName!));
      } else {
        emit(GetLocationNameError("No placemark found"));
      }
    } catch (e) {
      print("Error getting place name: $e");
      if(e.toString().contains('PERMISSION_DENIED')){
        emit(GetLocationNameError("Location permission denied. Please enable location services."));
        return;
      }
      if(e.toString().contains('NETWORK_ERROR')){
        emit(GetLocationNameError("Network error. Please check your internet connection."));
        return;
      }
      if(e.toString().contains('NOT_FOUND'))//PlatformException(NOT_FOUND, No address information found for supplied coordinates (latitude: 0.000000, longitude: 0.000000)., null, null)(e.toString().contains('NOT_FOUND')){
        emit(GetLocationNameError("No address information found for the supplied coordinates."));
        return;
      }


  }
  Future<void> openMap(double lat, double lng) async {
    emit(LunchMapLoading());

    try {
      final googleMapUrl = "https://www.google.com/maps/search/?api=1&query=$lat,$lng";
      final appleMapUrl = "http://maps.apple.com/?ll=$lat,$lng";

      final Uri uri = Uri.parse(Platform.isIOS ? appleMapUrl : googleMapUrl);

      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

      if (opened) {
        emit(LunchMapSuccess());
      } else {
        emit(LunchMapError("Could not open the map."));
      }
    } catch (e) {
      emit(LunchMapError(e.toString()));
    }
  }

Future<void> getClientInit()async{
    emit(GetClientInitLoading());
    try{
      var responce =await repository.getClientInit();

      if(responce.isSuccess==true){

        clientInitModel = responce;

        emit(GetClientInitSuccess());
      }else{
        emit(GetClientInitError('Error'));
      }





    }catch(e){
      print(e.toString());
      emit(GetClientInitError(e.toString()));
    };
}

}
