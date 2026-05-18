import 'package:projecttwo/features/gadgets/data/models/gadget.dart';

abstract class GadgetState {}

/// Initial / idle
class GadgetInitial extends GadgetState {}

/// Loading any operation
class GadgetLoading extends GadgetState {}

/// List loaded successfully
class GadgetsLoaded extends GadgetState {
  final List<Gadget> gadgets;
  GadgetsLoaded(this.gadgets);
}

/// Single gadget loaded
class GadgetDetailLoaded extends GadgetState {
  final Gadget gadget;
  GadgetDetailLoaded(this.gadget);
}

/// Any operation succeeded (create / update / delete)
class GadgetOperationSuccess extends GadgetState {
  final String message;
  GadgetOperationSuccess(this.message);
}

/// Any operation failed
class GadgetError extends GadgetState {
  final String message;
  GadgetError(this.message);
}