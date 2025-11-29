import 'package:flutter/foundation.dart';
import 'package:sneakers_shop/models/shoe.dart';

class Cart extends ChangeNotifier {
  // ! list of shoes for sale
  List<Shoe> shoeShop = [
    Shoe(
      name: 'Air Jordans',
      price: 150,
      imagePath: 'lib/images/AirJordans.png',
      description:
          'The Air Jordan line of basketball shoes is known for its innovative design and performance on the court.',
    ),
    Shoe(
      name: 'Kyrie Irving',
      price: 120,
      imagePath: 'lib/images/Kyrie.png',
      description:
          'The Kyrie Irving signature shoes are designed for agility and quick cuts, featuring responsive cushioning and excellent traction.',
    ),
    Shoe(
      name: 'KDTREY',
      price: 200,
      imagePath: 'lib/images/KDTREY.png',
      description:
          'The KDTREY shoes are designed for versatility and performance, featuring advanced cushioning and support for all-around play.',
    ),
    Shoe(
      name: 'Zoom Freak',
      price: 200,
      imagePath: 'lib/images/Zoomfreak.png',
      description:
          'The Zoom Freak shoes are designed for explosive athleticism and support, featuring responsive cushioning and a unique design.',
    ),
  ];

  // ! list of shoes in user cart
  List<Shoe> userCart = [];

  get cartItems => null;

  // ! get list of shoes for sale
  List<Shoe> getShoeShop() {
    return shoeShop;
  }

  // !get cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  // ! adding item to cart
  void addToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  // ! removing item from cart
  void removeFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
