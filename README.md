# Ride Sharing System

This assignment contains two implementations of the same class-based ride sharing system:

- `main.cpp` - C++ implementation
- `ride_sharing.st` - GNU Smalltalk implementation

## How to Run the C++ Program Online

The C++ program can be run using OnlineGDB:

https://www.onlinegdb.com/online_c++_compiler

Steps:

1. Open the OnlineGDB C++ compiler.
2. Copy and paste the code from `main.cpp`.
3. Click the **Run** button.

## How to Run the Smalltalk Program Online

The Smalltalk program can be run using JDoodle:

https://www.jdoodle.com/execute-smalltalk-online

Steps:

1. Open the JDoodle Smalltalk compiler.
2. Copy and paste the code from `ride_sharing.st`.
3. Click the **Execute** button.

## OOP Concepts Demonstrated

- Encapsulation: Class attributes are controlled through methods instead of being directly accessed.
- Inheritance: `StandardRide` and `PremiumRide` inherit common ride details and behavior from `Ride`.
- Polymorphism: Different ride types are stored in the same ride collection, and each ride uses its own fare calculation method.