# Shopping Cart Application

A modern Java EE-based Web application for an E-Commerce electronics store specializing in appliances and gadgets such as Mobiles, TVs, Laptops, Cameras, Speakers, and Tablets.

## Features

- **User Accounts**: Customers can register, login, view, and edit their profiles (including uploading a custom profile picture).
- **Product Catalog**: Users can browse categories, search for items, view product details, and add items to their shopping cart.
- **Order Management**: Checkout system with payment processing, shipment status tracking, and order history.
- **Demand System**: If a product is out of stock, customers can request notification, and an automatic email is sent to them once the product is back in stock.
- **Admin Panel**: Administrators can view inventory, add new products with images, update existing product details (including updating pictures), adjust stock quantities, and track orders.

## Technologies Used

- **Frontend**: HTML5, CSS3, JavaScript, Bootstrap 3
- **Backend**: Java EE Servlets, JSP (JavaServer Pages)
- **Database**: MySQL (JDBC)
- **Dependency & Build Management**: Maven
- **Server**: Tomcat (via `tomcat7-maven-plugin`)

## How to Run

1. Make sure MySQL is running locally and has the `shopping_cart` database configured.
2. Compile and package the project:
   ```bash
   mvn clean package
   ```
3. Run the application using Tomcat:
   ```bash
   mvn tomcat7:run
   ```
4. Access the application in your browser at:
   [http://localhost:8085/shoppingcart](http://localhost:8085/shoppingcart)

---
--Subhash and Team
--singamsettysubhash2007@gmail.com
# E-commerce-GDG
# E-commerce-GDG
