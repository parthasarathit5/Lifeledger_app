import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AlertsScreen extends StatefulWidget {

  final int userId;

  const AlertsScreen({
    super.key,
    required this.userId,
  });

  @override
  State<AlertsScreen> createState() =>
      _AlertsScreenState();
}

class _AlertsScreenState
    extends State<AlertsScreen> {

  bool loading = true;

  List alerts = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {

    try {

      final res =
          await ApiService.getAlerts(
              widget.userId);

      setState(() {

        alerts =
            res["alerts"] ?? [];

        loading = false;
      });

    } catch (e) {

      setState(() {
        loading = false;
      });
    }
  }

  Color getColor(String type) {

    switch (type) {

      case "danger":
        return Colors.redAccent;

      case "success":
        return Colors.green;

      case "warning":
        return Colors.orange;

      default:
        return Colors.blue;
    }
  }

  IconData getIcon(String type) {

    switch (type) {

      case "danger":
        return Icons.warning;

      case "success":
        return Icons.check_circle;

      case "warning":
        return Icons.error_outline;

      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF0a0f1e),

      appBar: AppBar(

        title:
            const Text("AI Alerts"),

        backgroundColor:
            Colors.transparent,
      ),

      body: loading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : alerts.isEmpty

              ? const Center(

                  child: Text(

                    "No alerts available",

                    style: TextStyle(
                      color:
                          Colors.white70,
                    ),
                  ),
                )

              : ListView.builder(

                  padding:
                      const EdgeInsets
                          .all(18),

                  itemCount:
                      alerts.length,

                  itemBuilder:
                      (context, index) {

                    final a =
                        alerts[index];

                    final color =
                        getColor(
                            a["type"]);

                    return Container(

                      margin:
                          const EdgeInsets
                              .only(
                                  bottom:
                                      18),

                      padding:
                          const EdgeInsets
                              .all(22),

                      decoration:
                          BoxDecoration(

                        gradient:
                            const LinearGradient(

                          colors: [

                            Color(
                                0xFF121826),

                            Color(
                                0xFF1b2440),
                          ],
                        ),

                        borderRadius:
                            BorderRadius
                                .circular(
                                    26),

                        boxShadow: [

                          BoxShadow(

                            color:
                                color
                                    .withOpacity(
                                        0.18),

                            blurRadius:
                                18,
                          ),
                        ],
                      ),

                      child: Row(

                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Container(

                            padding:
                                const EdgeInsets
                                    .all(
                                        14),

                            decoration:
                                BoxDecoration(

                              color:
                                  color
                                      .withOpacity(
                                          0.15),

                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          16),
                            ),

                            child: Icon(

                              getIcon(
                                  a["type"]),

                              color:
                                  color,

                              size: 30,
                            ),
                          ),

                          const SizedBox(
                              width: 18),

                          Expanded(

                            child: Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(

                                  a["title"] ??
                                      "",

                                  style:
                                      const TextStyle(

                                    color:
                                        Colors.white,

                                    fontSize:
                                        18,

                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(
                                    height:
                                        10),

                                Text(

                                  a["message"] ??
                                      "",

                                  style:
                                      const TextStyle(

                                    color:
                                        Colors.white70,

                                    fontSize:
                                        15,

                                    height:
                                        1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}