import 'package:aiforme/features/grammarcheck/bloc/grammar_event.dart';
import 'package:aiforme/features/grammarcheck/bloc/grammar_state.dart';
import 'package:aiforme/features/grammarcheck/data/grammar_service.dart';
import 'package:bloc/bloc.dart';

class GrammarBloc extends Bloc<GrammarEvent, GrammarState> {
  
  final GrammarService service = GrammarService();

  GrammarBloc() : super(GrammarInitial()) {
    on<CheckGrammarEvent>((event, emit) async {
      emit(GrammarLoading());

      try {
        final result = await service.correctText(event.text);

        emit(GrammarLoaded(text: event.text, result: result));
      } catch (e) {
        emit(GrammarInitial());
      }
    });

    on<ClearGrammarEvent>((event, emit) {
      emit(GrammarInitial());
    });
  }
}
