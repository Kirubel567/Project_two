import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projecttwo/features/gadgets/data/repositories/gadget_repository.dart';
import 'gadget_event.dart';
import 'gadget_state.dart';

class GadgetBloc extends Bloc<GadgetEvent, GadgetState> {
  final GadgetRepository repository;

  GadgetBloc(this.repository) : super(GadgetInitial()) {

    /// READ ALL
    on<LoadGadgets>((event, emit) async {
      emit(GadgetLoading());
      try {
        final gadgets = await repository.getGadgets();
        emit(GadgetsLoaded(gadgets));
      } catch (e) {
        emit(GadgetError(e.toString()));
      }
    });

    /// READ SINGLE
    on<LoadGadget>((event, emit) async {
      emit(GadgetLoading());
      try {
        final gadget = await repository.getGadget(event.id);
        emit(GadgetDetailLoaded(gadget));
      } catch (e) {
        emit(GadgetError(e.toString()));
      }
    });

    /// CREATE
    on<CreateGadget>((event, emit) async {
      emit(GadgetLoading());
      try {
        await repository.createGadget(event.gadget);
        emit(GadgetOperationSuccess('Gadget added successfully!'));
        // Re-load list so home screen refreshes
        final gadgets = await repository.getGadgets();
        emit(GadgetsLoaded(gadgets));
      } catch (e) {
        emit(GadgetError(e.toString()));
      }
    });

    /// UPDATE
    on<UpdateGadget>((event, emit) async {
      emit(GadgetLoading());
      try {
        final updated = await repository.updateGadget(event.id, event.gadget);
        emit(GadgetOperationSuccess('Gadget updated successfully!'));
        emit(GadgetDetailLoaded(updated));
      } catch (e) {
        emit(GadgetError(e.toString()));
      }
    });

    /// DELETE
    on<DeleteGadget>((event, emit) async {
      emit(GadgetLoading());
      try {
        await repository.deleteGadget(event.id);
        emit(GadgetOperationSuccess('Gadget deleted.'));
        final gadgets = await repository.getGadgets();
        emit(GadgetsLoaded(gadgets));
      } catch (e) {
        emit(GadgetError(e.toString()));
      }
    });
  }
}