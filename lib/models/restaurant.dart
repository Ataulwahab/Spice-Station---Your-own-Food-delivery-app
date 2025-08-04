import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:myapp/models/cart_item.dart';
import 'package:collection/collection.dart';

import 'food.dart';

class Restaurant extends ChangeNotifier {
  final List<Food> _menu = [
    //burgers
    Food(
      name: "Cheese Burger",
      description:
          "Juicy grilled patty layered with melted cheese and fresh veggies served in a soft toasted bun.",
      imagePath: "lib/images/burgers/cheese_burger.jpg",
      price: 59,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Cheese", price: 20),
        Addon(name: "Patty", price: 40),
        Addon(name: "Ketchup", price: 5),
      ],
    ),

    Food(
      name: "Veg Burger",
      description:
          "Crisp veggie patty with lettuce, tomato, onion, and tangy mayo in a toasted bun.",
      imagePath: "lib/images/burgers/vege_burger.jpg",
      price: 59,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Cheese", price: 20),
        Addon(name: "Patty", price: 40),
        Addon(name: "Ketchup", price: 5),
      ],
    ),

    Food(
      name: "Aloha Burger",
      description:
          "Grilled pineapple, smoky patty, veggies, and sweet chili sauce in a unique flavor burst.",
      imagePath: "lib/images/burgers/aloha_burger.jpg",
      price: 99,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Pineapple", price: 20),
        Addon(name: "Patty", price: 40),
        Addon(name: "Sauce", price: 10),
      ],
    ),

    Food(
      name: "Bluemoon Burger",
      description:
          "Creamy cheese patty, spiced jalapenos, and a hint of garlic mayo for a twist on classic taste.",
      imagePath: "lib/images/burgers/bluemoon_burger.jpg",
      price: 119,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Cheese", price: 20),
        Addon(name: "Patty", price: 40),
        Addon(name: "jalepenos", price: 10),
      ],
    ),

    Food(
      name: "BBQ Chicken Burger",
      description:
          "Grilled patty with BBQ sauce, topped with onions and cheese, in a toasted bun.",
      imagePath: "lib/images/burgers/bbq_burger.jpg",
      price: 119,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Cheese", price: 20),
        Addon(name: "Patty", price: 40),
        Addon(name: "Onions", price: 5),
      ],
    ),

    //salads
    /**
   * Asian Sesame Salad – Fresh greens tossed with crunchy veggies, sesame seeds, and a zesty Asian-style sesame dressing.

Quinoa Salad – A healthy mix of quinoa, cucumber, cherry tomatoes, bell peppers, and lemon-herb dressing – light, fresh, and protein-packed.

Southwest Salad – Bold and vibrant with corn, black beans, jalapeños, crunchy tortilla strips, and creamy chipotle dressing.

Caesar Salad – Crisp romaine lettuce with parmesan, crunchy croutons, and classic Caesar dressing – a timeless favorite.

Greek Salad – A refreshing mix of cucumbers, olives, tomatoes, onions, and feta cheese, tossed in tangy Mediterranean dressing.
   */
    Food(
      name: "Asian Sesame Salad",
      description:
          "Fresh greens tossed with crunchy veggies, sesame seeds, and a Asian-style sesame dressing.",
      imagePath: "lib/images/salads/asiansesame_salad.jpg",
      price: 99,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "sesame", price: 10),
        Addon(name: "veggies", price: 15),
        Addon(name: "Honey", price: 10),
      ],
    ),

    Food(
      name: "Quinoa Salad",
      description:
          "A healthy mix of quinoa, cucumber, cherry tomatoes, and lemon-herb dressing.",
      imagePath: "lib/images/salads/quinoa_salad.jpg",
      price: 99,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Cucumber", price: 10),
        Addon(name: "lime", price: 10),
        Addon(name: "tomatoes", price: 10),
      ],
    ),

    Food(
      name: "Greek Salad",
      description:
          "A mix of cucumbers, olives, tomatoes, onions, and cheese, tossed in tangy dressing.",
      imagePath: "lib/images/salads/greek_salad.jpg",
      price: 119,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Cheese", price: 20),
        Addon(name: "Olive", price: 20),
        Addon(name: "Veggies", price: 15),
      ],
    ),

    Food(
      name: "Caesar Salad",
      description:
          "Crisp lettuce with parmesan and classic Caesar dressing a timeless favorite.",
      imagePath: "lib/images/salads/caeser_salad.jpg",
      price: 99,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Caeser", price: 25),
        Addon(name: "Lettuce", price: 20),
        Addon(name: "Parmesan", price: 25),
      ],
    ),

    Food(
      name: "Southwest Salad",
      description:
          "Corn, black beans, jalapenos, tortilla strips, and creamy chipotle dressing.",
      imagePath: "lib/images/salads/southwest_salad.jpg",
      price: 119,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Corn", price: 10),
        Addon(name: "Jalapenos", price: 10),
        Addon(name: "Tortilla", price: 30),
      ],
    ),

    //sides
    /**
   * Garlic Bread – Freshly baked bread slices toasted with buttery garlic spread and herbs – crispy, warm, and full of flavor.

Mac & Cheese – Creamy macaroni pasta smothered in rich, cheesy sauce – a classic comfort dish loved by all.

Onion Rings – Golden-fried crispy onion rings with a light, seasoned batter – perfect for snacking or sharing.

French Fries – Classic crispy fries, lightly salted and served hot – the ultimate side for any meal.

Sweet Potato Fries – Sweet and crispy fries made from golden sweet potatoes, lightly seasoned for a tasty twist.
   */
    Food(
      name: "Garlic Bread",
      description:
          "Freshly baked bread slices toasted with buttery garlic spread and herbs",
      imagePath: "lib/images/sides/garlic_bread_side.jpg",
      price: 79,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "Butter", price: 10),
        Addon(name: "Herbs", price: 10),
        Addon(name: "Garlic", price: 10),
      ],
    ),

    Food(
      name: "French Fries",
      description: "Classic crispy fries, lightly salted and served hot.",
      imagePath: "lib/images/sides/loadedfries_side.jpg",
      price: 89,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "Pepper", price: 5),
        Addon(name: "Peri Peri", price: 15),
        Addon(name: "Ketchup", price: 5),
      ],
    ),

    Food(
      name: "Onion Rings",
      description: "crispy onion rings with a seasoned batter.",
      imagePath: "lib/images/sides/onion_rings_side.jpg",
      price: 119,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "Pepper", price: 5),
        Addon(name: "Pickle", price: 10),
        Addon(name: "Ketchup", price: 5),
      ],
    ),

    Food(
      name: "Sweet Potato Fries",
      description: "Sweet and crispy fries made from golden sweet potatoes.",
      imagePath: "lib/images/sides/sweet_potato_side.jpg",
      price: 149,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "Pepper", price: 5),
        Addon(name: "Peri Peri", price: 15),
        Addon(name: "Ketchup", price: 5),
      ],
    ),

    Food(
      name: "Mac",
      description: "Creamy mac & cheese stuffed in toasted bread.",
      imagePath: "lib/images/sides/mac_side.jpg",
      price: 149,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "Cheese", price: 20),
        Addon(name: "E Patty", price: 40),
        Addon(name: "Ketchup", price: 5),
      ],
    ),

    //drinks
    /*Cocktail (Non-Alcoholic) – A refreshing blend of fruit juices and soda with a hint of citrus – vibrant, fizzy, and perfect to sip.

Iced Latte – Chilled espresso blended with milk and ice – smooth, creamy, and the perfect pick-me-up.

Mango Lassi – Traditional Indian yogurt drink with ripe mangoes – sweet, creamy, and refreshing.

Virgin Mojito – A cool mix of mint, lime, soda, and a touch of sweetness – a fizzy, zesty refresher.

Smoothie – Thick and chilled fruit blend made with fresh ingredients – naturally sweet and energizing. */
    Food(
      name: "Cocktail",
      description:
          "A blend of fruit juices and soda with a hint of citrus- vibrant and fizzy.",
      imagePath: "lib/images/drinks/cocktail_drink.jpg",
      price: 99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: "Lime", price: 5),
        Addon(name: "Chia Seeds", price: 10),
        Addon(name: "Ice", price: 5),
      ],
    ),
    Food(
      name: "Iced Latte",
      description: "Chilled espresso blended with milk and ice.",
      imagePath: "lib/images/drinks/iced_latte_drink.jpg",
      price: 129,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: "Cream", price: 10),
        Addon(name: "Espresso", price: 10),
        Addon(name: "Ice", price: 5),
      ],
    ),
    Food(
      name: "Mango Lassi",
      description: "Traditional Indian yogurt drink with ripe mangoes.",
      imagePath: "lib/images/drinks/mango_lassi_drink.jpg",
      price: 79,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: "Mango", price: 15),
        Addon(name: "Yogurt", price: 10),
        Addon(name: "Ice", price: 5),
      ],
    ),
    Food(
      name: "Virgin Mojito",
      description: "A cool mix of mint, lime, soda, and a touch of sweetness.",
      imagePath: "lib/images/drinks/virgin_mojito_drink.jpg",
      price: 99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: "Mint", price: 10),
        Addon(name: "Lime", price: 10),
        Addon(name: "Ice", price: 5),
      ],
    ),
    Food(
      name: "Smoothie",
      description: "Thick and chilled fruit blend made with fresh ingredients.",
      imagePath: "lib/images/drinks/smoothie_drink.jpg",
      price: 99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: "Banana", price: 10),
        Addon(name: "Strawberry", price: 20),
        Addon(name: "Ice", price: 5),
      ],
    ),

    //desserts

    /*
  Cookies – Freshly baked, soft and chewy cookies with gooey chocolate chips – a classic sweet treat.

Ice Cream – Creamy, rich scoops in a variety of flavors – the perfect way to cool off and indulge.

Mousse – Light and airy dessert with a velvety texture – available in decadent chocolate and seasonal flavors.

Pancake – Fluffy, golden pancakes served with syrup, butter, or your choice of toppings – sweet and satisfying.

Pastry – Delicate, layered pastry with rich cream or fruit filling – a melt-in-your-mouth dessert delight. */
    Food(
      name: "Cookies",
      description: "Freshly baked and soft cookies with choco chips.",
      imagePath: "lib/images/desserts/cookies_dessert.jpg",
      price: 89,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Chocolate", price: 20),
        Addon(name: "Honey", price: 10),
        Addon(name: "Caramel", price: 20),
      ],
    ),
    Food(
      name: "Mousse",
      description: "Light and airy dessert with a velvety texture.",
      imagePath: "lib/images/desserts/mousse_dessert.jpg",
      price: 79,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Chocolate", price: 20),
        Addon(name: "Cream", price: 20),
        Addon(name: "Cherries", price: 10),
      ],
    ),
    Food(
      name: "Pancake",
      description:
          "Fluffy, golden pancakes served with syrup, butter, or your choice of toppings.",
      imagePath: "lib/images/desserts/pancake_dessert.jpg",
      price: 149,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Butter", price: 10),
        Addon(name: "Syrup", price: 10),
        Addon(name: "Strawberry", price: 20),
      ],
    ),
    Food(
      name: "Pastry",
      description: "Delicate, layered pastry with rich cream or fruit filling.",
      imagePath: "lib/images/desserts/pastry_dessert.jpg",
      price: 49,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Fruit", price: 20),
        Addon(name: "Honey", price: 10),
        Addon(name: "Cream", price: 10),
      ],
    ),
    Food(
      name: "Ice Cream",
      description: "Creamy, rich scoops in a variety of flavors.",
      imagePath: "lib/images/desserts/icecream_dessert.jpg",
      price: 79,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Chocolate", price: 20),
        Addon(name: "Vanilla", price: 20),
        Addon(name: "Strawberry", price: 20),
      ],
    ),
  ];
  //user cart
  final List<CartItem> _cart = [];

  //delivery address(user can update)
  String _deliveryAddress = "Atri Hall of Residence , VSSUT Burla";
  /*
    GETTERS  
   */
  List<Food> get menu => _menu;
  List<CartItem> get cart => _cart;
  String get deliveryAddress => _deliveryAddress;

  /*
    OPERATIONS  
   */

  //add to cart
  void addToCart(Food food, List<Addon> selectedAddons) {
    CartItem? cartItem = _cart.firstWhereOrNull((item) {
      //check if the food items are the same
      bool isSameFood = item.food == food;
      //check if the selcted addons are the same
      bool isSameAddons = ListEquality().equals(
        item.selectedAddons,
        selectedAddons,
      );
      return isSameFood && isSameAddons;
    });
    //if item already exists, increase its quantity
    if (cartItem != null) {
      cartItem.quantity++;
    }
    //otherwise add a new cart items to the cart
    else {
      _cart.add(CartItem(food: food, selectedAddons: selectedAddons));
    }
    notifyListeners();
  }

  //remove from cart
  void removeFromCart(CartItem cartItem) {
    int cartIndex = _cart.indexOf(cartItem);
    if (cartIndex != -1) {
      if (_cart[cartIndex].quantity > 1) {
        _cart[cartIndex].quantity--;
      } else {
        _cart.removeAt(cartIndex);
      }
    }
    notifyListeners();
  }

  //get total price of cart
  double getTotalPrice() {
    double total = 0.0;
    for (CartItem cartItem in _cart) {
      double itemTotal = cartItem.food.price;

      for (Addon addon in cartItem.selectedAddons) {
        itemTotal += addon.price;
      }
      total += itemTotal * cartItem.quantity;
    }
    return total;
  }

  //get total number of items in cart
  int getTotalItemCount() {
    int totalItemCount = 0;
    for (CartItem cartItem in _cart) {
      totalItemCount += cartItem.quantity;
    }
    return totalItemCount;
  }

  //clear cart
  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  //update delivery address
  void updateDeliveryAddress(String newAddress) {
    _deliveryAddress = newAddress;
    notifyListeners();
  }

  /**
   * HELPERS
   */
  //generate a receipt
  String displayCartReceipt() {
    final receipt = StringBuffer();
    receipt.writeln("Here is your receipt");
    receipt.writeln();

    //format the date to include upto seconds only
    String formattedDate = DateFormat(
      'yyyy-MM-dd HH:mm:ss',
    ).format(DateTime.now());

    receipt.writeln(formattedDate);
    receipt.writeln();
    receipt.writeln("------------");

    for (final cartItem in _cart) {
      receipt.writeln(
        "${cartItem.quantity}x ${cartItem.food.name} - ${_formatPrice(cartItem.food.price)}",
      );
      if (cartItem.selectedAddons.isNotEmpty) {
        receipt.writeln(
          "   Add-ons: ${_formatAddons(cartItem.selectedAddons)}",
        );
      }
      receipt.writeln();
    }
    receipt.writeln("------------");
    receipt.writeln();
    receipt.writeln("Total Items: ${getTotalItemCount()}");
    receipt.writeln("Total Price: ${_formatPrice(getTotalPrice())}");
    receipt.writeln();
    receipt.writeln("Delivering to : $_deliveryAddress");

    return receipt.toString();
  }

  //format double value into money
  String _formatPrice(double price) {
    return "\₹${price.toStringAsFixed(2)}";
  }

  //format list of addons into string summary
  String _formatAddons(List<Addon> addons) {
    return addons
        .map((addon) => "${addon.name} (${_formatPrice(addon.price)})")
        .join(", ");
  }
}
