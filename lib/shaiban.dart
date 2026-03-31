import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_demo/bloc/notes_bloc.dart';

class Shaiban extends StatefulWidget {
  const Shaiban({super.key});

  @override
  State<Shaiban> createState() => _ShaibanState();
}

class _ShaibanState extends State<Shaiban> {
  final TextEditingController controller=TextEditingController();
  late final bloc=context.read<NotesBloc>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Notepad",
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Enter your Note"),
              ),
            ),
          ),
          ElevatedButton(onPressed: () {
bloc.add(Addnotesevent(notes: controller.text));
controller.clear();
          }, child: Text("Add")),
          BlocBuilder<NotesBloc, NotesState>(
            builder: (context, state) {
              return Expanded(
                child: ListView.builder(itemCount: state.notes.length,
                  itemBuilder:(context, index) {
                    return ListTile(
                      title: Text(state.notes[index]),
                      trailing: IconButton(onPressed: (){
                        bloc.add(DeleteNotes(index: index));
                      }, icon: Icon(Icons.delete)),
                    );
                  },),
              );
            },
          ),
        ],
      ),
    );
  }
}
