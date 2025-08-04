import 'dart:async';
import 'package:flutter_google_places_hoc081098/google_maps_webservice_places.dart';
import 'package:flutter_google_places_hoc081098/flutter_google_places_hoc081098.dart';

import 'package:geocoding/geocoding.dart';
import 'package:google_api_headers/google_api_headers.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shop/app/services/get_location_service.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_dialog.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/slider_map_distance.dart';
import 'dart:math' as math;
// import 'package:google_places_flutter/google_places_flutter.dart';

import 'package:shop/translations/locale_keys.g.dart';

class MapSample2 extends StatefulWidget {
  final Function(double lat, double long, String locationName, double? distance)? onConfirm;
  final LatLng? initLatLng;
  final bool showDistance;
  final double? initDistance;

  const MapSample2({super.key, this.onConfirm, this.initLatLng, this.showDistance = false, this.initDistance});

  @override
  State<MapSample2> createState() => MapSample2State();
}

class MapSample2State extends State<MapSample2> {
  final Completer<GoogleMapController> _controller = Completer<GoogleMapController>();
  late final GoogleMapController controller;

  // String location = "nolocationinformation".tr();
  String location = LocaleKeys.nolocationinformation.tr();
  static CameraPosition? _currentLocation;
  final List<Marker> _markers = [];
  String googleApikey = "AIzaSyBZD6gk02Nv1rwUyxplxahW690rtRm1mu0";
  static double currentZoom = 14.0;

  @override
  void initState() {
    if (widget.showDistance) _valueCircles = widget.initDistance ?? 5000;
    if (widget.initLatLng != null) _currentLocation = CameraPosition(target: widget.initLatLng!, zoom: currentZoom);
    bool goToMyLocation = _currentLocation == null;
    _currentLocation ??= const CameraPosition(target: LatLng(35.18421114890531, 33.3836018666625), zoom: 14);
    _controller.future.then((value) {
      controller = value;
      onTapMap(_currentLocation!.target);
      if (goToMyLocation) _moveToMyLocation();
    });

    super.initState();
  }

  Circle circles(LatLng l, double radius) => Circle(
    circleId: CircleId('circle_id_${DateTime.now().millisecondsSinceEpoch}'),
    center: l,
    radius: radius,
    fillColor: Colors.blue.shade100.withOpacity(0.5),
    strokeColor: Colors.blue.shade100.withOpacity(0.1),
  );
  double? _valueCircles = 0.0;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        onTapBack();
      },
      child: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
        body: Stack(
          children: [
            GoogleMap(
              onTap: onTapMap,
              circles: _markers.map((e) {
                print("_markers ${_valueCircles ?? 400}");
                return circles(e.position, _valueCircles ?? 400);
              }).toSet(),
              markers: _markers.toSet(),
              zoomGesturesEnabled: true,
              //enable Zoom in, out on map
              zoomControlsEnabled: false,
              mapType: MapType.normal,

              initialCameraPosition: _currentLocation!,
              onMapCreated: (GoogleMapController controller) {
                _controller.complete(controller);
              },
              onCameraMove: (c) {
                currentZoom = c.zoom;
              },
              onCameraIdle: () async {
                Placemark? p;
                try {
                  List<Placemark> placemarks = await placemarkFromCoordinates(_currentLocation!.target.latitude, _currentLocation!.target.longitude);
                  p = placemarks[placemarks.length > 1 ? 1 : 0];
                  location = [p.administrativeArea, p.locality, p.street].where((e) => e != null && e.isNotEmpty).join(', ');
                } catch (e, s) {
                  location = LocaleKeys.nolocationinformation.tr();
                  print("Error in map => $e\n$s");
                }
                setState(() {});
              },
            ),
            Positioned(
              //search input bar
              child: SafeArea(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    IconButton(
                      padding: const EdgeInsets.all(16),
                      onPressed: onTapBack,
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                        size: 20,
                      ),
                    ),
                    const SizedBox(
                      width: 4,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: AutoSizeText(
                          // "Usercurrentlocation",
                          LocaleKeys.Usercurrentlocation.tr(),
                          minFontSize: 10,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ]),
                  const SizedBox(
                    height: 8,
                  ),
                  InkWell(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      width: MediaQuery.of(context).size.width * 1,
                      child: const Padding(
                        padding: EdgeInsets.all(6),
                        child: ListTile(
                          leading: Icon(Icons.search),
                          title: AutoSizeText(
                            '${"Street"} ${"name"}, ${"area"}, ${"city"}',
                            maxLines: 1,
                            minFontSize: 10,
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                          dense: true,
                        ),
                      ),
                    ),
                    onTap: () async {
                      final place = await PlacesAutocomplete.show(
                          context: context,
                          apiKey: googleApikey,
                          mode: Mode.overlay,
                          types: [],
                          strictbounds: false,
                          // components: [Component(Component.country, 'CY')],
                          components: [],
                          //google_map_webservice package
                          onError: (err) {});

                      if (place != null) {
                        setState(() {
                          location = place.description.toString();
                        });
                        //form google_maps_webservice package
                        final plist = GoogleMapsPlaces(
                          apiKey: googleApikey,
                          apiHeaders: await const GoogleApiHeaders().getHeaders(),
                          //from google_api_headers package
                        );
                        String placeid = place.placeId ?? "0";
                        final detail = await plist.getDetailsByPlaceId(placeid);
                        final geometry = detail.result.geometry!;
                        final lat = geometry.location.lat;
                        final lang = geometry.location.lng;
                        var newlatlang = LatLng(lat, lang);

                        //move map camera to selected place with animation
                        controller.animateCamera(
                          CameraUpdate.newCameraPosition(
                            CameraPosition(target: newlatlang, zoom: currentZoom),
                          ),
                        );
                        // _markers.clear();
                        // id = id + 1;
                        // _markers.add(Marker(markerId: MarkerId('$id'), position: LatLng(lat, lang)));
                        // _setMarker(LatLng(currentPosition!.latitude, currentPosition!.longitude));
                        onTapMap(LatLng(lat, lang));
                      }
                    },
                  ),
                ]),
              ),
            ),
          ],
        ),
        floatingActionButton: InkWell(onTap: _moveToMyLocation, child: myLocationIcon()),
        bottomNavigationBar: Container(
          color: Colors.transparent,
          width: MediaQuery.of(context).size.width * 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              if (widget.showDistance)
                SliderMapDistance(
                  initValue: (widget.initDistance ?? 5000),
                  onEndChange: (double value) {
                    _valueCircles = value * 1000;
                    _moveCameraByRadios();
                    setState(() {});
                  },
                ),
              if (widget.showDistance) const SizedBox(height: 10),
              // const Text(
              //   "DeliverTo",
              //   style: TextStyle(fontSize: 10, fontWeight: FontWeight.w300),
              // ),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.location_on_outlined, size: 25, color: Colors.black),
                const SizedBox(width: 5),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Text(
                    location,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                    textAlign: TextAlign.center,
                  ),
                ),
              ]),
              const SizedBox(height: 20),
              InkWell(
                onTap: _markers.isEmpty ? null : _onConfirm,
                child: Container(
                  height: 40,
                  width: 200,
                  decoration: BoxDecoration(
                    color: _markers.isEmpty ? Colors.grey : AppColor.primary,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: AutoSizeText(
                      LocaleKeys.Confirmlocation.tr(),
                      maxLines: 1,
                      minFontSize: 6,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  void _moveCameraByRadios() {
    final LatLngBounds bounds = LatLngBounds(
      southwest: LatLng(_currentLocation!.target.latitude - _valueCircles! / 111111,
          _currentLocation!.target.longitude - _valueCircles! / (111111 * math.cos(_currentLocation!.target.latitude * math.pi / 180))),
      northeast: LatLng(_currentLocation!.target.latitude + _valueCircles! / 111111,
          _currentLocation!.target.longitude + _valueCircles! / (111111 * math.cos(_currentLocation!.target.latitude * math.pi / 180))),
    );
    controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 25));
  }

  void onTapBack() async {
    bool isConfirm = await ConfirmDialog.confirmChangeCategory(
      title: LocaleKeys.doYouWantExit.tr(),
      content: LocaleKeys.pleaseBeAwareUnSavedData.tr(),
    );

    if (isConfirm && mounted) Navigator.pop(context);
  }

  Widget myLocationIcon() => Container(
    height: 40,
    width: 130,
    decoration: BoxDecoration(color: AppColor.primary, borderRadius: BorderRadius.circular(5)),
    child: Center(
        child: _isMyLocationLoading
            ? const Padding(
          padding: EdgeInsets.all(3.0),
          child: CircularProgressIndicator(
            color: Colors.white,
          ),
        )
            : AutoSizeText("${LocaleKeys.locateMe.tr()}  📌", style: const TextStyle(color: Colors.white, fontSize: 12))),
  );

  // _isMyLocationLoading ? const Center(child: CircularProgressIndicator(color: Colors.white)) : const Icon(Icons.gps_fixed_outlined);

  void onTapMap(LatLng latLng) async {
    Marker marker = Marker(
      markerId: MarkerId(latLng.toString()),
      position: latLng,
    );
    _moveToLocation(latLng);
    if (_markers.isEmpty) _markers.add(marker);
    if (_markers.isNotEmpty) _markers[0] = marker;
    // location = place?.description.toString()??"nolocationinformation".tr();
    setState(() {});
  }

  void _setCurrentLocation(LatLng latLng) async {
    currentZoom = (await controller.getZoomLevel());
    _currentLocation = CameraPosition(target: latLng, zoom: currentZoom);
  }

  bool _isMyLocationLoading = false;

  void _moveToMyLocation() async {
    _isMyLocationLoading = true;
    try {
      setState(() {});
      Position? locationData = await GetLocationServ.getLocation(forceUpdate: true);
      if (locationData != null) {
        currentZoom = 16;
        LatLng target = LatLng(locationData.latitude, locationData.longitude);
        onTapMap(target);
      }
    } catch (_) {
      ToastManager.warning(_.toString());
      print(_);
    }
    _isMyLocationLoading = false;
    setState(() {});
  }

  void _moveToLocation(LatLng target) {
    _setCurrentLocation(target);
    CameraPosition position = CameraPosition(target: target, zoom: currentZoom);
    controller.animateCamera(CameraUpdate.newCameraPosition(position));
  }

  void _onConfirm() {
    print("confirm ${_currentLocation?.target}");
    double? newDistance = (_valueCircles ?? 0) / 1000;
    if (!widget.showDistance) newDistance = null;
    if (widget.onConfirm != null) {
      widget.onConfirm!(
        _currentLocation?.target.latitude ?? 0,
        _currentLocation?.target.longitude ?? 0,
        location,
        newDistance,
      );
    }
    Navigator.of(context).pop();
  }
}
