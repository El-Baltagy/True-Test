import '../data/models/all_package_payment_model.dart';

class PackageViewModel {

  List<AllPackagePaymentModel> allPackageResponsePayment = [];

  void getAllPackage (){

    allPackageResponsePayment = [
      AllPackagePaymentModel(name: 'Package one',price: '200 EUR',havePackage: 0,
          description: 'Details package one',
          description2: 'Details package one',
          description3: 'Details package one'),
      AllPackagePaymentModel(name: 'Package two',price: '500 EUR',havePackage: 0,
          description: 'Details package two',
          description2: 'Details package two',
          description3: 'Details package two'),
      AllPackagePaymentModel(name: 'Package three',price: '700 EUR',havePackage: 0,
          description: 'Details package three',
          description2: 'Details package three',
          description3: 'Details package three'),
      AllPackagePaymentModel(name: 'Package four',price: '900 EUR',havePackage: 0,
          description: 'Details package four',
          description2: 'Details package four',
          description3: 'Details package four'),
      AllPackagePaymentModel(name: 'Package five',price: '1200 EUR',havePackage: 0,
          description: 'Details package five',
          description2: 'Details package five',
          description3: 'Details package five'),
      AllPackagePaymentModel(name: 'Package six',price: '1500 EUR',havePackage: 0,
          description: 'Details package six',
          description2: 'Details package six',
          description3: 'Details package six'),
    ];

  }
}