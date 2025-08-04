

abstract class MyProductV2State {}

class MyProductInitial extends MyProductV2State {}


class LoadMyProductDataState extends MyProductV2State {}
class SuccessMyProductDataState extends MyProductV2State {}
class ErrorMyProductDataState extends MyProductV2State {}

class LoadDeleteProductState extends MyProductV2State {}
class SuccessDeleteProductState extends MyProductV2State {
  String? successMessage;
  SuccessDeleteProductState({this.successMessage});
}
class ErrorDeleteProductState extends MyProductV2State {}
class UpdateProductAfterEditState extends MyProductV2State {}


