import 'dart:async';

import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../cubit/client_cubit.dart';
import '../../../models/clients_model.dart';
import '../models/client_responce_model.dart';

class ClientLocatedInMap extends StatefulWidget {
  const ClientLocatedInMap({super.key});

  @override
  State<ClientLocatedInMap> createState() => _ClientLocatedInMapState();
}

class _ClientLocatedInMapState extends State<ClientLocatedInMap> {
  final Completer<GoogleMapController> _mapController = Completer();

  Set<Marker> _markers = {};
  Set<Polygon> _polygons = {};
  bool _isLoading = true;
  String? _error;
  LatLng _initialCameraPosition = const LatLng(24.7136, 46.6753); // default

  @override
  void initState() {
    super.initState();
    _buildMarkersFromClients();
  }

  void _buildMarkersFromClients() {
    try {
      final clientCubit = ClientCubit.get(context);

      // Prefer search results if available, otherwise normal clients list
      final List<ClientPagedResult> source =
          (clientCubit.searchResults != null &&
                  clientCubit.searchResults!.isNotEmpty)
              ? clientCubit.searchResults!
              : (clientCubit.clients ?? []);

      if (source.isEmpty) {
        setState(() {
          _markers = {};
          _isLoading = false;
        });
        return;
      }

      final List<ClientPagedResult> clientsWithLocation = source.where((c) {
        final lat = double.tryParse(c.latitude ?? '');
        final lng = double.tryParse(c.longitude ?? '');
        return lat != null && lng != null && (lat != 0.0 || lng != 0.0);
      }).toList();

      if (clientsWithLocation.isNotEmpty) {
        final first = clientsWithLocation.first;
        final firstLat = double.tryParse(first.latitude ?? '') ?? 24.7136;
        final firstLng = double.tryParse(first.longitude ?? '') ?? 46.6753;
        _initialCameraPosition = LatLng(firstLat, firstLng);
      }

      final Set<Marker> markers = clientsWithLocation.map((client) {
        final lat = double.tryParse(client.latitude ?? '0') ?? 0;
        final lng = double.tryParse(client.longitude ?? '0') ?? 0;
        final position = LatLng(lat, lng);

        return Marker(
          markerId: MarkerId('${client.id ?? client.clientCode ?? ''}'),
          position: position,
          infoWindow: InfoWindow(
            title: client.nameAr ?? client.nameEn ?? '',
            snippet: client.address,
            onTap: () => clientCubit.openMap(lat, lng),
          ),
        );
      }).toSet();

      // Build a polygon that connects all client locations and shades the area
      Set<Polygon> polygons = {};
      if (clientsWithLocation.length >= 3) {
        final List<LatLng> polygonPoints = clientsWithLocation.map((client) {
          final lat = double.tryParse(client.latitude ?? '0') ?? 0;
          final lng = double.tryParse(client.longitude ?? '0') ?? 0;
          return LatLng(lat, lng);
        }).toList();

        polygons = {
          Polygon(
            polygonId: const PolygonId('clients_area'),
            points: polygonPoints,
            strokeColor: Colors.grey.shade700,
            strokeWidth: 2,
            fillColor: Colors.grey.withOpacity(0.3),
          ),
        };
      }

      setState(() {
        _markers = markers;
        _polygons = polygons;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Text(
          'حدث خطأ أثناء تحميل مواقع العملاء:\n$_error',
          textAlign: TextAlign.center,
        ),
      );
    }

    if (_markers.isEmpty) {
      return const Center(
        child: Text('لا توجد مواقع صالحة للعملاء لعرضها على الخريطة.'),
      );
    }

    return Scaffold(
      appBar: Utils.appBar(title: 'المنطقه المستهدفه', context: context),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _initialCameraPosition,
          zoom: 6,
        ),
        markers: _markers,
        polygons: _polygons,
        onMapCreated: (GoogleMapController controller) {
          if (!_mapController.isCompleted) {
            _mapController.complete(controller);
          }
        },
        myLocationButtonEnabled: true,
        zoomControlsEnabled: true,
      ),
    );
  }
}