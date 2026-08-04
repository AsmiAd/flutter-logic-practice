import 'package:flutter/material.dart';
import '../models/order.dart';
import '../widgets/order_card.dart';
import '../widgets/status_dropdown.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  final List<Order> allOrders = [
    Order(
      id: 1001,
      customerName: "Sarah",
      productName: "Laptop",
      amount: 65000,
      status: "Pending",
    ),
    Order(
      id: 1002,
      customerName: "Emma",
      productName: "Smart Watch",
      amount: 12000,
      status: "Confirmed",
    ),
    Order(
      id: 1003,
      customerName: "David",
      productName: "Keyboard",
      amount: 2500,
      status: "Shipped",
    ),
    Order(
      id: 1004,
      customerName: "Sophia",
      productName: "Shoes",
      amount: 3500,
      status: "Out for Delivery",
    ),
    Order(
      id: 1005,
      customerName: "William",
      productName: "Headphones",
      amount: 4200,
      status: "Delivered",
    ),
    Order(
      id: 1006,
      customerName: "Olivia",
      productName: "Mouse",
      amount: 1200,
      status: "Pending",
    ),
    Order(
      id: 1007,
      customerName: "Liam",
      productName: "Tablet",
      amount: 30000,
      status: "Confirmed",
    ),
    Order(
      id: 1008,
      customerName: "Noah",
      productName: "Camera",
      amount: 45000,
      status: "Delivered",
    ),
  ];

  String selectedStatus = "All";

  List<Order> get filteredOrders {
    if (selectedStatus == "All") {
      return allOrders;
    }

    return allOrders.where((order) {
      return order.status == selectedStatus;
    }).toList();
  }

  int get pendingCount =>
      allOrders.where((order) => order.status == "Pending").length;

  int get deliveredCount =>
      allOrders.where((order) => order.status == "Delivered").length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Tracking System"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        "Order Summary",
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              const Text("Total"),
                              Text(
                                allOrders.length.toString(),
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              const Text("Pending"),
                              Text(
                                pendingCount.toString(),
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              const Text("Delivered"),
                              Text(
                                deliveredCount.toString(),
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              StatusDropdown(
                value: selectedStatus,
                onChanged: (value) {
                  setState(() {
                    selectedStatus = value!;
                  });
                },
              ),

              const SizedBox(height: 15),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Showing ${filteredOrders.length} Orders",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 15),

              Expanded(
                child: filteredOrders.isEmpty
                    ? const Center(
                        child: Text(
                          "No Orders Found",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: filteredOrders.length,
                        itemBuilder: (context, index) {
                          return OrderCard(order: filteredOrders[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
