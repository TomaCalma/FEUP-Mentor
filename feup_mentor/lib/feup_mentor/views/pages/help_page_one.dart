//ctrl +alt +f formatar auto

import 'package:flutter/material.dart';

class HelpPageOne extends StatelessWidget {
  const HelpPageOne({Key key}) : super(key: key);

//
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // width: double.infinity,
        //height: double.infinity,
        margin: const EdgeInsets.only(top: 32, left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Container(
              child: Text("Informações gerais",
                  style: TextStyle(
                      fontSize: 20, color: Theme.of(context).accentColor))),
          Container(
              margin: const EdgeInsets.only(top: 16, bottom: 16),
              child: Text(
                "Bem-vindo ao FEUPMentor, o novo programa de mentoria da FEUP. Se precisas de um mentor, ou quiseres partilhar o teu conhecimentocom os novos estudantes, estás no sitio certo!",
              )),
          Row(children: [
            Icon(
              Icons.circle,
              color: Colors.black,
              size: 6,
            ),
            Text(" Perfil de mentor"),
          ]),
          Container(
              margin: EdgeInsets.symmetric(vertical: 6),
              child: Text(
                "O registo para mentorar é feito através da criação de um perfil de mentoria.",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
              )),
          Row(children: [
            Icon(
              Icons.circle,
              color: Colors.black,
              size: 6,
            ),
            Text(" Procurar mentores e propor mentoria:"),
          ]),
          Container(
              margin: EdgeInsets.symmetric(vertical: 6),
              child: Text(
                  "Para encontrares um mentor basta procurar mentores e pedir lhes mentoria.",
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                  ))),
          Row(children: [
            Icon(
              Icons.circle,
              color: Colors.black,
              size: 6,
            ),
            Text(" Chat entre mentores e mentorados:"),
          ]),
          Container(
            margin: EdgeInsets.symmetric(vertical: 6),
            child: Text(
                "Quando se estabelece uma relação de mentoria, ambos os participantes podem facilmente comunicar através do chat.",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                )),
          ),
          Row(
            children: [
              Icon(
                Icons.circle,
                color: Colors.black,
                size: 6,
              ),
              Text(" Categorias:"),
            ],
          ),
          Container(
              margin: const EdgeInsets.only(top: 6, bottom: 12),
              child: Text(
                "Seleciona as categorias de ajuda que és capaz de disponibilizar para ajudar os estudantes que procuram mentoria.",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
              )),
          Center(
              child: Icon(
            Icons.supervisor_account_sharp,
            color: Color.fromARGB(255, 15, 92, 155),
            size: 59,
          )),
        ]),
      ),
    );
  }
}
