import 'package:flutter/material.dart';

void main() {
  runApp(const ShoppingApp());
}

class ShoppingApp extends StatefulWidget {
  const ShoppingApp({super.key});

  @override
  State<ShoppingApp> createState() => _ShoppingAppState();
}

final ThemeData customBrownTheme = ThemeData(
  primarySwatch: Colors.brown,
  scaffoldBackgroundColor: Colors.brown.shade50,
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: Colors.brown, fontSize: 16),
    titleLarge: TextStyle(
        color: Colors.brown, fontSize: 22, fontWeight: FontWeight.bold),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.brown,
    foregroundColor: Colors.white,
    elevation: 4,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.brown,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12))),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.brown, width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
    prefixIconColor: Colors.brown,
    labelStyle: const TextStyle(color: Colors.brown),
  ),
);

class _ShoppingAppState extends State<ShoppingApp> {
  List<Product> products = [
    Product(
      id: 4,
      name: 'SAMSUNG M31',
      price: 5700,
      description: 'Snapdragon 720 .camera 12',
      images: [
        'https://ddfndelma2gpn.cloudfront.net/color/235/Samsung_Galaxy_M31_black.webp',
      ],
    ),
    Product(
      id: 4,
      name: 'honor x7C',
      price: 8900,
      description: 'Snapdragon 685 .camera 108',
      images: [
        'https://www.honor.com/content/dam/honor/ae-ar/product-list/smartphone/honor-x7c/honor-x7c-green-list.png',
      ],
    ),
    Product(
      id: 1,
      name: 'HONOR X6C',
      price: 10000,
      description: 'Snapdragom 620 . camera 50 ',
      images: [
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3xwlByoey7QVyXVNX9UYWKwSpZBOQRX1lxg&s',
      ],
    ),
    Product(
      id: 2,
      name: 'IPHONE 11 pro max',
      price: 5000,
      description: 'ios softwer . camera 50 ',
      images: [
        'https://shop.orange.eg/content/images/thumbs/0009944_iphone11promax-renewed.jpeg',
      ],
    ),
    Product(
      id: 1,
      name: 'HONOR X8C',
      price: 10000,
      description: 'Snapdragom 680 . camera 108 ',
      images: [
        'https://kaza.com.eg/pub/media/catalog/product/cache/2f071798f77b0deb4c04afd283b2ac15/h/o/honor-x8c-1_1_ic3pjm1id2rkoiqh.jpg',
      ],
    ),
    Product(
      id: 1,
      name: 'HONOR X9C',
      price: 17000,
      description: 'Snapdragom 6 gen1 . camera 200 ',
      images: [
        'https://electroworld.abenson.com/media/catalog/product/1/9/195411_2025.jpg',
      ],
    ),
    Product(
      id: 2,
      name: 'IPHONE 14',
      price: 30000,
      description: 'ios softwer . camera 50 ',
      images: [
        'https://btech.com/media/catalog/product/cache/2263cd383aff97b1dabf39e431e10909/1/9/191a244e51708efc3f589015a55245b73e94b3aa4480c5f95b1b2848ed6e188f.jpeg',
      ],
    ),
    Product(
      id: 3,
      name: 'IPHONE 13',
      price: 20000,
      description: 'ios softwer . camera 50 ',
      images: [
        'https://m.media-amazon.com/images/G/02/img15/MarchEye/Compchart/iPhone-13-green._CB625518394_.png',
      ],
    ),
    Product(
      id: 4,
      name: 'HONOR X7C',
      price: 8900,
      description: 'Snapdragon 685 .camera 108',
      images: [
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMmJTpkOU0LFEF9UEcg1J6gYlqEh9zJZv3cA&s',
      ],
    ),
  ];

  List<CartItem> cart = [];
  List<Order> orders = [];

  void addToCart(Product product) {
    setState(() {
      final existing = cart.firstWhere(
        (item) => item.product.id == product.id,
        orElse: () => CartItem(product: product, quantity: 0),
      );
      if (existing.quantity > 0) {
        existing.quantity += 1;
      } else {
        cart.add(CartItem(product: product, quantity: 1));
      }
    });
  }

  void placeOrder() {
    final total = cart.fold<double>(
        0, (sum, item) => sum + item.product.price * item.quantity);
    setState(() {
      orders.add(Order(
          id: DateTime.now().millisecondsSinceEpoch,
          items: List.from(cart),
          total: total));
      cart.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shopping App',
      debugShowCheckedModeBanner: false,
      theme: customBrownTheme,
      home: LoginScreen(
        products: products,
        cart: cart,
        addToCart: addToCart,
        placeOrder: placeOrder,
        orders: orders,
      ),
    );
  }
}

class Product {
  final int id;
  final String name;
  final double price;
  final String description;
  final List<String> images;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.images,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, required this.quantity});
}

class Order {
  final int id;
  final List<CartItem> items;
  final double total;

  Order({required this.id, required this.items, required this.total});
}

class LoginScreen extends StatefulWidget {
  final List<Product> products;
  final List<CartItem> cart;
  final Function(Product) addToCart;
  final VoidCallback placeOrder;
  final List<Order> orders;

  const LoginScreen({
    super.key,
    required this.products,
    required this.cart,
    required this.addToCart,
    required this.placeOrder,
    required this.orders,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailPhoneController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shopping_bag, size: 80, color: Colors.brown),
            const SizedBox(height: 20),
            const Text('Welcome Back!',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown)),
            const Text('Sign in to continue shopping'),
            const SizedBox(height: 30),
            TextField(
              controller: emailPhoneController,
              decoration: const InputDecoration(
                labelText: 'Email or Phone Number',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock),
                suffixIcon: Icon(Icons.visibility_off),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    foregroundColor: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductListScreen(
                        products: widget.products,
                        cart: widget.cart,
                        addToCart: widget.addToCart,
                        placeOrder: widget.placeOrder,
                        orders: widget.orders,
                      ),
                    ),
                  );
                },
                child: const Text('Login'),
              ),
            ),
            const SizedBox(height: 10),
            const Text('Forgot Password?',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),
            Row(children: const [
              Expanded(child: Divider()),
              Text(' OR '),
              Expanded(child: Divider())
            ]),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  );
                },
                child: const Text('Create New Account'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  String? selectedGender;
  DateTime? birthDate;

  Future<void> _pickBirthDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1980),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        birthDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text('Register',
                style: TextStyle(
                    fontSize: 28,
                    color: Colors.brown,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(
              controller: firstNameController,
              decoration: const InputDecoration(
                  labelText: 'First Name', prefixIcon: Icon(Icons.person)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: lastNameController,
              decoration: const InputDecoration(
                  labelText: 'Last Name', prefixIcon: Icon(Icons.person)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                  labelText: 'Email', prefixIcon: Icon(Icons.email)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(
                  labelText: 'Password', prefixIcon: Icon(Icons.lock)),
              obscureText: true,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                  labelText: 'Phone', prefixIcon: Icon(Icons.phone)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: addressController,
              decoration: const InputDecoration(
                  labelText: 'Address', prefixIcon: Icon(Icons.location_on)),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: selectedGender,
              items: ['Male', 'Female']
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (v) {
                setState(() {
                  selectedGender = v;
                });
              },
              decoration: const InputDecoration(
                  labelText: 'Choose your gender',
                  prefixIcon: Icon(Icons.person_outline)),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                    birthDate == null
                        ? 'Select BirthDate'
                        : birthDate!.toLocal().toString().split(' ')[0],
                    style: const TextStyle(color: Colors.brown)),
                IconButton(
                    icon: const Icon(Icons.date_range, color: Colors.brown),
                    onPressed: _pickBirthDate),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16)),
                onPressed: () {},
                child: const Text('Submit'),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Already have an account? Login'),
            )
          ],
        ),
      ),
    );
  }
}

class ProductListScreen extends StatelessWidget {
  final List<Product> products;
  final List<CartItem> cart;
  final Function(Product) addToCart;
  final VoidCallback placeOrder;
  final List<Order> orders;

  const ProductListScreen({
    super.key,
    required this.products,
    required this.cart,
    required this.addToCart,
    required this.placeOrder,
    required this.orders,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Colors.brown,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WishListScreen()),
              );
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CartScreen(
                        cart: cart,
                        placeOrder: placeOrder,
                        orders: orders,
                      ),
                    ),
                  );
                },
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    backgroundColor: Colors.red,
                    radius: 8,
                    child: Text(
                      cart.length.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => OrdersScreen(orders: orders),
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text('Khalid Walid',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              accountEmail: Text('khalid@example.com'),
              currentAccountPicture: CircleAvatar(
                backgroundImage:
                    NetworkImage('https://i.imgur.com/BoN9kdC.png'),
              ),
              decoration: BoxDecoration(
                color: Colors.brown,
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.brown),
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.favorite, color: Colors.brown),
              title: Text('Wish List'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => WishListScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart, color: Colors.brown),
              title: Text('Cart'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CartScreen(
                      cart: cart,
                      placeOrder: placeOrder,
                      orders: orders,
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.list, color: Colors.brown),
              title: Text('Orders'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrdersScreen(orders: orders),
                  ),
                );
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.exit_to_app, color: Colors.brown),
              title: Text('Logout'),
              onTap: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, //
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final p = products[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      ProductDetailsScreen(product: p, addToCart: addToCart),
                ),
              );
            },
            child: Card(
              color: Colors.brown.shade50,
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Image.network(p.images.first, fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        p.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.brown,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        '\$${p.price}',
                        style: const TextStyle(color: Color(0xff067c0c)),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_shopping_cart,
                          color: Color(0xff011053)),
                      onPressed: () => addToCart(p),
                    ),
                  ]),
            ),
          );
        },
      ),
    );
  }
}

class ProductDetailsScreen extends StatelessWidget {
  final Product product;
  final Function(Product) addToCart;

  const ProductDetailsScreen({
    super.key,
    required this.product,
    required this.addToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name), backgroundColor: Colors.brown),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 250,
              child: PageView.builder(
                itemCount: product.images.length,
                itemBuilder: (_, i) =>
                    Image.network(product.images[i], fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(product.description,
                  style: const TextStyle(fontSize: 16)),
            ),
            Text('\$${product.price}',
                style: const TextStyle(
                    fontSize: 20,
                    color: Colors.brown,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
              onPressed: () {
                addToCart(product);
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added to cart')));
              },
              child: const Text('Add to Cart'),
            ),
          ],
        ),
      ),
    );
  }
}

class CartScreen extends StatelessWidget {
  final List<CartItem> cart;
  final VoidCallback placeOrder;
  final List<Order> orders;
  const CartScreen({
    super.key,
    required this.cart,
    required this.placeOrder,
    required this.orders,
  });

  @override
  Widget build(BuildContext context) {
    final total = cart.fold<double>(
        0, (sum, item) => sum + item.product.price * item.quantity);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.brown,
        centerTitle: true,
      ),
      body: cart.isEmpty
          ? const Center(
              child: Text('Your cart is empty!',
                  style: TextStyle(fontSize: 18, color: Colors.grey)))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (_, index) {
                      final item = cart[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        elevation: 2,
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              item.product.images.first,
                              width: 60,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            item.product.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.brown),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Quantity: ${item.quantity}'),
                              Text(
                                  '\$${item.product.price.toStringAsFixed(2)} each'),
                            ],
                          ),
                          trailing: Text(
                            '\$${(item.quantity * item.product.price).toStringAsFixed(2)}',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xff067c0c)),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total:',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('\$${total.toStringAsFixed(2)}',
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.brown)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.brown,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          icon: const Icon(Icons.check_circle_outline),
                          label: const Text('Place Order',
                              style: TextStyle(fontSize: 16)),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text('Confirm Order'),
                                content: Text(
                                    'Total: \$${total.toStringAsFixed(2)}'),
                                actions: [
                                  TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Cancel')),
                                  TextButton(
                                    onPressed: () {
                                      placeOrder();
                                      Navigator.pop(context);
                                      Navigator.pop(context);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(const SnackBar(
                                              content: Text('Order placed!')));
                                    },
                                    child: const Text('Confirm'),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
    );
  }
}

class OrdersScreen extends StatelessWidget {
  final List<Order> orders;

  const OrdersScreen({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text('Orders'), backgroundColor: Colors.brown),
      body: orders.isEmpty
          ? const Center(child: Text('No orders yet'))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Card(
                    color: Colors.brown.shade50,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Orders:',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          Text('${orders.length}',
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.brown)),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: orders.length,
                    itemBuilder: (_, index) {
                      final order = orders[index];
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          title: Text('Order #${order.id}'),
                          subtitle: Text(
                              'Total: \$${order.total.toStringAsFixed(2)}'),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
class WishListScreen extends StatelessWidget {
  const WishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wish List'),
        backgroundColor: Colors.brown,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.brown.shade100,
                child: const Icon(Icons.favorite, color: Colors.brown),
              ),
              title: const Text('Item 1',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('This is a wished item.'),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {},
              ),
            ),
          ),
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.brown.shade100,
                child: const Icon(Icons.favorite, color: Colors.brown),
              ),
              title: const Text('Item 2',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Another wished item.'),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}