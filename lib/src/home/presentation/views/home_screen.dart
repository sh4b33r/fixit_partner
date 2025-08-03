import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/src/home/presentation/widget/cards.dart';
import 'package:fixit_partner/src/preference/domain/usecase/get_preference_usecase.dart';
import 'package:fixit_partner/src/onboarding/presentation/views/service_selection.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/common/widget/loading_widget.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key, this.filldetails = "false"});
  final List<bool> stepCompletion = [true, false, false];
  final String? filldetails;
//  final Value
  @override
  Widget build(BuildContext context) {
    // log(filldetails.toString());
    return Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "OFF DUTY",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Color.fromARGB(255, 255, 99, 2)),
                  ),
                  const SizedBox(width: 10),
                  Switch(
                      value: false,
                      onChanged: (_) {},
                      inactiveThumbColor: Colors.white,
                      trackOutlineColor:
                          const WidgetStatePropertyAll(Colors.transparent),
                      inactiveTrackColor:
                          const Color.fromARGB(255, 255, 99, 2)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      context.push(RouteNames.profileScreen);
                    },
                    child: const CircleAvatar(
                      radius: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Chaitanya Reddy",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      Text("12/830- Jawahar Nagar,Hyd..."),
                    ],
                  ),
                  const Spacer(),
                  Column(
                    children: [
                      InkWell(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => const ServiceSelection(),
                            ));
                          },
                          child: const CircleAvatar()),
                      const Text("CarWash")
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.notifications_outlined),
                ],
              ),
              const SizedBox(height: 20),
              const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Cards(tagline: "Document"),
                    Cards(tagline: "Profile"),
                    Cards(tagline: "Training"),
                  ]),
              const SizedBox(height: 20),
              Card(
                child: Image.asset(
                  'assets/images/Group 33480.png',
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.blue[200],
                        radius: 30,
                        child: const CircleAvatar(),
                      ),
                      const SizedBox(height: 3),
                      const Text("Insurance"),
                    ],
                  ),
                  Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.blue[200],
                        radius: 30,
                        child: const CircleAvatar(),
                      ),
                      const SizedBox(height: 3),
                      const Text("Workers"),
                    ],
                  ),
                  Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.blue[200],
                        radius: 30,
                        child: const CircleAvatar(),
                      ),
                      const SizedBox(height: 3),
                      const Text("Referral Bonus"),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(right: 15, left: 15),
                child: FutureBuilder(
                  future: GetIt.I<GetPreferenceUsecase>()
                      .call(key: 'isAlredyPartner'),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const LoadingWidget();
                    } else if (snapshot.hasData) {
                      // Use fold to check for success or failure
                      return snapshot.data!.fold(
                        (failure) {
                          // Handle the failure case
                          return const Center(
                              child: Text('Something went wrong'));
                        },
                        (isAlreadyPartner) {
                          if (isAlreadyPartner) {
                            // If the user is already a partner, do nothing
                            return const SizedBox();
                          } else {
                            // If the user is not a partner, show the container
                            return InkWell(
                              onTap: () {
                                context.push(RouteNames.serviceSelcetionScreen);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                  border: Border.all(color: Colors.black),
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.all(15.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Fill the Details'),
                                      Icon(Icons.arrow_right_alt_outlined),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      );
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else {
                      return const Center(child: Text('No data found'));
                    }
                  },
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Image.asset('assets/images/earn50k.png'),
              ),
            ],
          ),
        ));
  }
}
