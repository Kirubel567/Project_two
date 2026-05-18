import 'package:projecttwo/features/gadgets/data/models/gadget.dart';

abstract class GadgetEvent {}

/// READ ALL
class LoadGadgets extends GadgetEvent {}

/// READ SINGLE
class LoadGadget extends GadgetEvent {
  final String id;
  LoadGadget(this.id);
}

/// CREATE
class CreateGadget extends GadgetEvent {
  final Gadget gadget;
  CreateGadget(this.gadget);
}

/// UPDATE
class UpdateGadget extends GadgetEvent {
  final String id;
  final Gadget gadget;
  UpdateGadget(this.id, this.gadget);
}

/// DELETE
class DeleteGadget extends GadgetEvent {
  final String id;
  DeleteGadget(this.id);
}