import 'package:flutter/material.dart';
import 'package:flutter_lib_common/mixin/auto-dispose.dart';
import 'package:flutter_lib_common/mixin/ui-interaction.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

mixin LifeCycleEvent {

}

abstract class BaseStateRP extends ConsumerState with AutoDispose, UIInteraction {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: getAppBar(context),
      body: getBody(context),
      floatingActionButton: getFloatingActionButton(context),
      floatingActionButtonLocation: getFABLocation(),
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      drawer: getDrawer(context),
    );
  }

  Widget getBody(BuildContext context);

  Widget? getDrawer(BuildContext context) {
    return null;
  }

  FloatingActionButtonLocation getFABLocation() {
    return FloatingActionButtonLocation.miniEndTop;
  }

  Widget? getFloatingActionButton(BuildContext context) {
    return null;
  }

  PreferredSizeWidget? getAppBar(BuildContext context) {
    return null;
  }
}