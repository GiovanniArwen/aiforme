import 'package:aiforme/features/grammarcheck/bloc/grammar_bloc.dart';
import 'package:aiforme/features/grammarcheck/bloc/grammar_event.dart';
import 'package:aiforme/features/grammarcheck/bloc/grammar_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GrammarScreen extends StatefulWidget {
  @override
  GrammarScreenState createState() => GrammarScreenState();
}

class GrammarScreenState extends State<GrammarScreen> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GrammarBloc(),
      child: Scaffold(
        backgroundColor: const Color(0xFF0D0D0D),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            "Grammar AI",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(1),
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Colors.blue.withOpacity(0.5),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0D0D0D), Color(0xFF1A1A2E)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: BlocBuilder<GrammarBloc, GrammarState>(
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 20),

                    /// 🔹 Text Field
                    TextField(
                      controller: controller,
                      maxLines: 5,
                      style: const TextStyle(color: Colors.white),
                      cursorColor: Colors.blueAccent,
                      decoration: InputDecoration(
                        hintText: "Enter your text...",
                        hintStyle: const TextStyle(color: Colors.white54),

                        filled: true,
                        fillColor: const Color(0xFF1A1A1A),

                        contentPadding: const EdgeInsets.all(16),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: Colors.white.withOpacity(0.1),
                          ),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(
                            color: Colors.blueAccent,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// 🔹 Button
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        disabledBackgroundColor: Colors.blueAccent.withOpacity(
                          0.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: state is GrammarLoading
                          ? null
                          : () {
                              context.read<GrammarBloc>().add(
                                CheckGrammarEvent(controller.text),
                              );
                            },
                      child: state is GrammarLoading
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                SizedBox(
                                  height: 18,
                                  width: 18,
                                  // child: CircularProgressIndicator(
                                  //   strokeWidth: 2,
                                  //   color: Colors.white,
                                  // ),
                                ),
                                Center(
                                  child: Text(
                                    textAlign: TextAlign.center,
                                    "Analyzing...",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : const Text(
                              "Correct Text",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                    ),

                    const SizedBox(height: 20),

                    /// 🔹 Result
                    if (state is GrammarLoaded)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.1),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(
                                  Icons.auto_fix_high,
                                  color: Colors.blueAccent,
                                  size: 18,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  "AI Result",
                                  style: TextStyle(
                                    color: Colors.blueAccent,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              state.result,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),

                    // if (state is GrammarError)
                    //   Text(
                    //     state.message,
                    //     style:
                    //         const TextStyle(color: Colors.red),
                    //   ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
