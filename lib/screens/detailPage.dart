import 'package:flutter/material.dart';
import 'package:kuis_124230026/models/animalsModels.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatefulWidget {
  final int index;
  const DetailPage({super.key, required this.index});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  Future<void> _viewWikiDetail(Uri link) async {
    if (!await launchUrl(link, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $link');
    }
  }

  bool isLiked = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(dummyAnimals[widget.index].name)),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.network(
                dummyAnimals[widget.index].image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              dummyAnimals[widget.index].name,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          dummyAnimals[widget.index].type,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 99, 98, 98),
                          ),
                        ),
                        SizedBox(height: 10),

                        Text("Animals Habitat :"),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: dummyAnimals[widget.index].habitat
                              .map(
                                (hab) => Text(
                                  "- $hab",
                                  style: const TextStyle(fontSize: 16),
                                ),
                              )
                              .toList(),
                        ),
                        SizedBox(height: 10),
                        Text("Animals Activities :"),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: dummyAnimals[widget.index].activities
                              .map(
                                (act) => Text(
                                  "- $act ",
                                  style: const TextStyle(fontSize: 16),
                                ),
                              )
                              .toList(),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text(
                                  "Weight",
                                  style: const TextStyle(
                                    fontSize: 20,
                                    color: Color.fromARGB(255, 27, 2, 2),
                                  ),
                                ),
                                Text(
                                  dummyAnimals[widget.index].weight.toString(),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    color: Color.fromARGB(255, 132, 0, 0),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  "Height",
                                  style: const TextStyle(
                                    fontSize: 20,
                                    color: Color.fromARGB(255, 27, 2, 2),
                                  ),
                                ),
                                Text(
                                  dummyAnimals[widget.index].height.toString(),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    color: Color.fromARGB(255, 132, 0, 0),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () => _viewWikiDetail(
                                Uri.parse(dummyAnimals[widget.index].wikipedia),
                              ),
                              icon: Icon(Icons.open_in_new),
                              label: Text("See More in Wikipedia"),
                            ),

                            IconButton(
                              onPressed: () {
                                setState(() {
                                  isLiked = !isLiked;
                                  print(isLiked);
                                });
                              },
                              icon: Icon(
                                isLiked
                                    ? Icons.favorite_border_outlined
                                    : Icons.favorite,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
