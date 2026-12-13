// ignore_for_file: prefer_interpolation_to_compose_strings

import 'dart:async';
import 'dart:developer';

import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:ui' as ui;

class MapSample extends StatefulWidget {
  const MapSample({super.key});

  @override
  State<MapSample> createState() => MapSampleState();
}

class MapSampleState extends State<MapSample> {
  final Geocoding geocoding = Geocoding();

 
final Completer<GoogleMapController> _controller = Completer<GoogleMapController>();
 final CustomInfoWindowController _customInfoWindowController =
      CustomInfoWindowController();

  final LatLng _latLng = LatLng(28.7041, 77.1025);

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );

  static const CameraPosition _kLake = CameraPosition(
    bearing: 192.8334901395799,
    target: LatLng(37.43296265331129, -122.08832357078792),
    tilt: 59.440717697143555,
    zoom: 19.151926040649414,
  );

  // بتخليني اضيف علامات على الاماكن الي مكتوبه دي
Set<Marker> markers ={

}; 

// Source - https://stackoverflow.com/a/56534916
// Posted by Miguel Ruivo, modified by community. See post 'Timeline' for change history
// Retrieved 2026-11-15, License - CC BY-SA 4.0

// دي بتغير شكل العلاه بتاعت ال marker
Future<Uint8List> getBytesFromAsset(String path, int width) async {
  ByteData data = await rootBundle.load(path);
  ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(), targetWidth: width);
  ui.FrameInfo fi = await codec.getNextFrame();
  return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
}

 // ignore: strict_top_level_inference
 loadmarkers()async{
  final Uint8List markerIcon = await getBytesFromAsset('assets/shopping-cart.png', 100);
 // ignore: unused_local_variable
final Marker marker =Marker(
   icon: BitmapDescriptor.bytes(markerIcon),
  markerId: MarkerId("1"),position: _latLng,
 // دي بتضيف ليا معلومات عللى المالكر لما اقف عليها
 // ده الامر الي بتطلبه لما تضغط عليه
onTap: () {
  _customInfoWindowController.addInfoWindow!(
       Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                                            shape: BoxShape.rectangle,

                      color: Colors.red,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    // ignore: sort_child_properties_last
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.account_circle,
                            color: Colors.white,
                            size: 30,
                          ),
                          SizedBox(
                            width: 8.0,
                          ),
                          Text(
                            "I am here 1",
                           
                          )
                        ],
                      ),
                    ),
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
             
              ],
            ),_latLng
  );
  // ignore: avoid_print
},
// ده بيسمح ليك تغير مكان الmark الي محطوطه
draggable: true,
// هيطبع مره 1 بس في اول حركه
onDragStart: (value) {
  // ignore: avoid_print
  print(value);
},
// هيطبع مره 1 بس في اخر حركه
onDragEnd: (value) {
  // ignore: avoid_print
  print(value);
},
);

markers.add(Marker(
  icon: BitmapDescriptor.bytes(markerIcon),
  markerId: MarkerId("2"),position: LatLng(31.0596113, 32.1764626),
// دي بتضيف ليا معلومات عللى المالكر لما اقف عليها
onTap: () {
  _customInfoWindowController.addInfoWindow!(
       Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                                            shape: BoxShape.rectangle,

                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    // ignore: sort_child_properties_last
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.account_circle,
                            color: Colors.white,
                            size: 30,
                          ),
                          SizedBox(
                            width: 8.0,
                          ),
                          Text(
                            "I am here 2",
                           
                          )
                        ],
                      ),
                    ),
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
             
              ],
            ),_latLng
  );
  // ignore: avoid_print
},
// ده بيسمح ليك تغير مكان الmark الي محطوطه
draggable: true,
// هيطبع مره 1 بس في اول حركه
onDragStart: (value) {
  // ignore: avoid_print
  print(value);
},
// هيطبع مره 1 بس في اخر حركه
onDragEnd: (value) {
  // ignore: avoid_print
  print(value);
},

));

markers.add(Marker(
   icon: BitmapDescriptor.bytes(markerIcon),
  markerId: MarkerId("3"),position: LatLng(32.0596113, 33.1764626),
// دي بتضيف ليا معلومات عللى المالكر لما اقف عليها
// infoWindow: InfoWindow(title: "marker number 3 ",snippet: "marker 3 snippet"),
// ده الامر الي بتطلبه لما تضغط عليه
onTap: () {
  _customInfoWindowController.addInfoWindow!(
       Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: Colors.greenAccent,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    // ignore: sort_child_properties_last
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.account_circle,
                            color: Colors.white,
                            size: 30,
                          ),
                          SizedBox(
                            width: 8.0,
                          ),
                          Text(
                            "I am here 3",
                           
                          )
                        ],
                      ),
                    ),
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
             
              ],
            ),_latLng
  );
  // ignore: avoid_print
},
// ده بيسمح ليك تغير مكان الmark الي محطوطه
draggable: true,
// هيطبع مره 1 بس في اول حركه
onDragStart: (value) {
  // ignore: avoid_print
  print(value);
},
// هيطبع مره 1 بس في اخر حركه
onDragEnd: (value) {
  // ignore: avoid_print
  print(value);
},
));
setState(() {
  
});
}
  

/// Determine the current position of the device.
///
/// When the location services are not enabled or permissions
/// are denied the `Future` will return an error.
Future<Position> _determinePosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  // Test if location services are enabled.
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    // Location services are not enabled don't continue
    // accessing the position and request users of the 
    // App to enable the location services.
    return Future.error('Location services are disabled.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      // Permissions are denied, next time you could try
      // requesting permissions again (this is also where
      // Android's shouldShowRequestPermissionRationale 
      // returned true. According to Android guidelines
      // your App should show an explanatory UI now.
      return Future.error('Location permissions are denied');
    }
  }
  
  if (permission == LocationPermission.deniedForever) {
    // Permissions are denied forever, handle appropriately. 
    return Future.error(
      'Location permissions are permanently denied, we cannot request permissions.');
  } 

  // When we reach here, permissions are granted and we can
  // continue accessing the position of the device.
  return await Geolocator.getCurrentPosition();
}
  // ignore: strict_top_level_inference
  getCurrentPositionAndAnimated()async{
    try{
    Position position = await _determinePosition();
    _animateToPosition(LatLng(position.latitude, position.longitude));
    }catch(e){
      log(e.toString());
    }

  }
  

void getLocationFromString()async{
List<Location> locations = await geocoding.locationFromAddress('Gronausestraat 710, Enschede');
// ignore: avoid_function_literals_in_foreach_calls
locations.forEach((position){
log("new"+ position.latitude.toString());
log("new"+position.longitude.toString());


});
}

void getAddressFromLatlong()async{
// Returns a list of addresses matching the supplied coordinates. The first 
// entry in the list is generally the address closest to the supplied 
// coordinates.
List<Placemark> placemarks = await geocoding.placemarkFromCoordinates(52.2165157, 6.9437819);// ignore: avoid_function_literals_in_foreach_calls
for (var place in placemarks) {
log(" Address  " + place.country.toString() +"  "+ place.street.toString());
}
}

  @override
  void initState() {

loadmarkers();
getCurrentPositionAndAnimated();
ListenToUserLocation();
calculatDistanceBetweenTwoPosition(LatLng(30.945994, 31.527981),LatLng(30.945963706084413, 31.527924907006792));
getLocationFromString();
getAddressFromLatlong();
    super.initState();
  }
   @override
  dispose() {
    _customInfoWindowController.dispose();
    super.dispose();
  }
  // ignore: strict_top_level_inference, non_constant_identifier_names
  ListenToUserLocation(){
    // ignore: unused_local_variable
    StreamSubscription<Position> positionStream = Geolocator.getPositionStream(locationSettings: LocationSettings(
distanceFilter: 10,

      
    )).listen(
    (Position? position) {
        log(position == null ? 'Unknown' : '${position.latitude.toString()}, ${position.longitude.toString()}');
    });
  }

// ignore: strict_top_level_inference
calculatDistanceBetweenTwoPosition(LatLng positon1,LatLng posion2){
  double distanceInMeters = Geolocator.distanceBetween(
    positon1.latitude,positon1.longitude,posion2.latitude,posion2.longitude
    );
  log("space is :" + distanceInMeters.toString());
}
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.hybrid,
                        markers: markers,
          
            initialCameraPosition: _kGooglePlex,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
                            _customInfoWindowController.googleMapController = controller;
          
            },
            onTap: (argument) {
              _customInfoWindowController.hideInfoWindow!();
            },
           onCameraMove: (position) {
                  _customInfoWindowController.onCameraMove!();
                },
                
          
              
          ),
          CustomInfoWindow(
            controller: _customInfoWindowController,
            height: 75,
            width: 150,
            offset: 50,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _animateToPosition(_kLake.target);
        },
        label: const Text('To the lake!'),
        icon: const Icon(Icons.directions_boat),
      ),
    );
  }

  Future<void> _animateToPosition(LatLng position) async {
    final GoogleMapController controller = await _controller.future;
    await controller.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(target: position,zoom: 20)));
  }
}
