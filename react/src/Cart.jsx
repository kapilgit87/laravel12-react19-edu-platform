import React from "react";
import Header from "./Header";
import Footer from "./Footer";
import "./Cart.css";

function Cart() {
  // Static items for now
  const cartItems = [
    { id: 1, name: "Web Development Course", price: 99 },
    { id: 2, name: "UI/UX Design Course", price: 79 },
  ];

  const totalPrice = cartItems.reduce((sum, item) => sum + item.price, 0);

  return (
    <>
      <Header />

      <section className="cart-hero">
        <div className="container">
          <h1>Your Cart</h1>
          <p>Review your selected courses before checkout.</p>
        </div>
      </section>

      <section className="cart-content">
        <div className="container">
          <div className="cart-items">
            {cartItems.map((item) => (
              <div key={item.id} className="cart-item">
                <div className="item-info">
                  <h3>{item.name}</h3>
                  <p>${item.price}</p>
                </div>
                <button className="btn-remove">Remove</button>
              </div>
            ))}
          </div>

          <div className="cart-summary">
            <h2>Summary</h2>
            <p>Total: ${totalPrice}</p>
            <button className="btn-checkout">Proceed to Checkout</button>
          </div>
        </div>
      </section>

      <Footer />
    </>
  );
}

export default Cart;
