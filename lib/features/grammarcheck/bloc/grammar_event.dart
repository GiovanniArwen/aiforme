abstract class GrammarEvent {}

class CheckGrammarEvent extends GrammarEvent {
    final String text;

    CheckGrammarEvent(this.text);
}

class ClearGrammarEvent extends GrammarEvent {}

