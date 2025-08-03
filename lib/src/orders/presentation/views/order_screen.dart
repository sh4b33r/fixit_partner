import 'package:fixit_partner/src/orders/presentation/widget/tab_item_container.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        child: Builder(
          builder: (context) {
            final TabController tabController =
                DefaultTabController.of(context);
            return StatefulBuilder(builder: (context, setState) {
              tabController.addListener(() {
                setState(() {});
              });
              return Scaffold(
                appBar: AppBar(
                  title: const Text(
                    'Orders',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: true,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  // leading: IconButton(
                  //   icon: const Icon(Icons.arrow_back, color: Colors.black),
                  //   onPressed: () {
                  //     context.pop();
                  //   },
                  // ),
                  bottom: TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    indicator: const BoxDecoration(),
                    controller: tabController,
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.black,
                    tabs: [
                      Tab(
                          child: TabItemContainer(
                        selected: DefaultTabController.of(context).index == 0,
                        text: 'All',
                      )),
                      Tab(
                          child: TabItemContainer(
                              selected:
                                  DefaultTabController.of(context).index == 1,
                              text: 'Upcoming')),
                      Tab(
                          child: TabItemContainer(
                              selected:
                                  DefaultTabController.of(context).index == 2,
                              text: 'Previous')),
                    ],
                  ),
                ),
                body: TabBarView(
                  controller: tabController,
                  children: [
                    //===============upcoming orders =======================
                    Center(
                      child: Text(
                        'Upcoming Orders Content Here',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ),

                    //===============complted orders =======================

                    ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: Colors.green),
                          ),
                          child: ListTile(
                            leading:
                                Icon(Icons.check_circle, color: Colors.green),
                            title: Text(
                              'AC Repair',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text('Completed on Oct 17 at 11:00 AM'),
                            trailing: Text(
                              '₹299.00',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    //============================ Cancelled Orders=======================

                    ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: Colors.red),
                          ),
                          child: ListTile(
                            leading: Icon(Icons.cancel, color: Colors.red),
                            title: Text(
                              'AC Repair',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text('Cancelled on Oct 17 at 11:00 AM'),
                            trailing: Text(
                              '₹299.00',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            });
          },
        ));
  }
}
