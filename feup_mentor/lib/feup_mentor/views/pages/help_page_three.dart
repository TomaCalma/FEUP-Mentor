import 'package:flutter/material.dart';
import 'package:uni/feup_mentor/views/components/secondary_button.dart';

class HelpPageThree extends StatelessWidget {
  const HelpPageThree({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      margin: const EdgeInsets.only(top: 32, left: 16, right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
              child: Text("Informações - Mentorado",
                  style: TextStyle(
                      fontSize: 20, color: Theme.of(context).accentColor))),
          Container(
              //color: Colors.black,
              margin: const EdgeInsets.only(top: 16, bottom: 16),
              child: const Text(
                "Escolhe um mentor em três passos:",
              )),
          Row(
            children: [
              Text("Passo 1 ",
                  style: TextStyle(
                      fontSize: 20, color: Theme.of(context).accentColor)),

              Icon(
                Icons.search,
                color: Colors.black,
              ),
            ],
          ),
          Container(
              margin: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                "Procura estudantes disponiveis para mentorar.",
                style: TextStyle(color: Colors.grey.shade600),
              )),
          Row(
            children: [
              Text("Passo 2 ",
                  style: TextStyle(
                      fontSize: 20, color: Theme.of(context).accentColor)),
              Icon(
                Icons.message_outlined,
                color: Colors.black,
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: 8),
            child: Text(
                "Pede mentoria do mentor que te parecer mais adequado.",
                style: TextStyle(color: Colors.grey.shade600),
                ),
          ),
          Row(
            children: [
              Text("Passo 3 ",
                  style: TextStyle(
                      fontSize: 20, color: Theme.of(context).accentColor)),
              Icon(
                Icons.access_time,
                color: Colors.black,
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: 8),
            child: Text("Espera que o pedido seja aceite.",
                style: TextStyle(color: Colors.grey.shade600),
                ),
          ),
          Container(
              margin: const EdgeInsets.symmetric(vertical: 16),
              child: const Text(
                "Agora que já sabes os detalhes deste programa de mentoria, estás preparado para ser mentor ou mentorado!",
              )),
          SecondaryButton(
            key: Key("continue"),
            text: "Continuar",
            callback: () => Navigator.pop(context),
          )
        ],
      ),
    ));
  }
}
