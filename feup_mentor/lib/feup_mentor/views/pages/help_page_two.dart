import 'package:flutter/material.dart';

class HelpPageTwo extends StatelessWidget {
  const HelpPageTwo({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.only(top: 32, left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Container(
              child: Text("Informações - Mentor",
                  style: TextStyle(
                      fontSize: 20, color: Theme.of(context).accentColor))),
          Container(
            margin: const EdgeInsets.only(top: 16, bottom: 16),
            child: const Text(
              "Cria um perfil de mentor com as seguintes inforações para poderesreceber pedidos de mantoria",
            ),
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
              margin: EdgeInsets.symmetric(vertical: 6),
              child: Text(
                "Seleciona as categorias de ajuda que és capaz de disponibilizar para ajudar os estudantes que procuram mentoria.",
                style: TextStyle(
                  color: Colors.grey.shade600,
                ),
              )),
          Row(
            children: [
              Icon(
                Icons.circle,
                color: Colors.black,
                size: 6,
              ),
              Text(" Max. mentorados:"),
            ],
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: 6),
            child: Text(
              "Define o número máximo de estudantes que consegues mentorarnao mesmo tempo, para não receberes pedidos quando não tens disponibilidade para mentorar mais estudantes.",
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
          ),
          Row(
            children: [
              Icon(
                Icons.circle,
                color: Colors.black,
                size: 6,
              ),
              Text(" Disponibilidade:"),
            ],
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: 6),
            child: Text(
              "Escolhe a data até à qual estás disponivel para aceitar novos mentorados.",
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
          ),
          Row(
            children: [
              Icon(
                Icons.circle,
                color: Colors.black,
                size: 6,
              ),
              Text(" Motivação"),
            ],
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: 6),
            child: Text(
              "Escreve uma pequena descrição sobre ti e a tua motivaçao para te tornares mentor.",
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
