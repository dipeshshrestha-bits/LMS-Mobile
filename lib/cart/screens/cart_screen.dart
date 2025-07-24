import 'package:flutter/material.dart';
import 'package:lms_mobile/cart/provider/course_provider.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Your Cart'),
      ),
      body: Consumer<CourseProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              Expanded(
                child: provider.cart.isEmpty
                    ? Center(child: Text('Cart is empty'))
                    : ListView.builder(
                        itemCount: provider.cart.length,
                        itemBuilder: (context, index) {
                          final course = provider.cart[index];
                          return ListTile(
                            leading: Image.network(
                              course.image,
                              height: 50,
                              width: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
                            ),
                            title: Text(course.title),
                            subtitle: Text('${course.subtitle}\n\$${course.price.toStringAsFixed(2)}'),
                            trailing: IconButton(
                              icon: Icon(Icons.remove_circle),
                              onPressed: () => provider.removeFromcart(course),
                            ),
                          );
                        },
                      ),
              ),
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Total: \$${provider.totalPrice.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              if (provider.cart.isNotEmpty)
                ElevatedButton(
                  onPressed: () => provider.clearcart(),
                  child: Text('Clear Cart'),
                ),
              SizedBox(height: 16),
            ],
          );
        },
      ),
    );
  }
}
