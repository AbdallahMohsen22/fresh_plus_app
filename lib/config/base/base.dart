import 'package:flutter/material.dart';

import '../../core/utils/constants.dart';

abstract class BaseNavigator{
  void showLoadingDialog({String message='Loading...'});
  void hideLoadingDialog();
  void showMessageDialog(String message);
}

class BaseViewModel <Nav extends BaseNavigator> extends ChangeNotifier{
  Nav?  navigator;
}

abstract class BaseState<T extends StatefulWidget , VM extends BaseViewModel>
    extends State<T> implements BaseNavigator
{

  late VM viewModel;
  @override
  void initState() {
    super.initState();
    viewModel=initViewModel();
    viewModel.navigator=this;

  }
  VM initViewModel();


  @override
  void showLoadingDialog({String message = 'Loading...'}) {
    Constants.showErrorDialog(  context: context, msg: message);
  }
  @override
  void showMessageDialog(String message) {
    Constants.showErrorDialog(  context: context, msg: message);

  }

  @override
  void hideLoadingDialog() {
    Navigator.pop(context);
  }
}

