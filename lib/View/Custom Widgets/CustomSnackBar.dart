import 'package:flutter/material.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> mySnackBar(BuildContext context, String msg, {SnackBarAction? snackbarAction})
{
  return ScaffoldMessenger.of(context).showSnackBar(
                                     SnackBar(
                                        content: Text(
                                            msg),
                                            action: snackbarAction,
                                            ));
}
