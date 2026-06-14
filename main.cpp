#include <iostream>
#include <memory>
#include <string>
#include <vector>
#include <iomanip>

using namespace std;

// Base class for all ride types
class Ride {
private:
    int rideID;
    string pickupLocation;
    string dropoffLocation;
    double distance;

public:
    Ride(int rideID, string pickupLocation, string dropoffLocation, double distance)
        : rideID(rideID),
          pickupLocation(pickupLocation),
          dropoffLocation(dropoffLocation),
          distance(distance) {}

    virtual ~Ride() = default;

    int getRideID() const {
        return rideID;
    }

    string getPickupLocation() const {
        return pickupLocation;
    }

    string getDropoffLocation() const {
        return dropoffLocation;
    }

    double getDistance() const {
        return distance;
    }

    // Pure virtual method, implemented differently by each ride type
    virtual double calculateFare() const = 0;

    virtual string rideType() const {
        return "Generic Ride";
    }

    virtual void rideDetails() const {
        cout << "Ride ID: " << rideID << endl;
        cout << "Ride Type: " << rideType() << endl;
        cout << "Pickup Location: " << pickupLocation << endl;
        cout << "Dropoff Location: " << dropoffLocation << endl;
        cout << "Distance: " << distance << " miles" << endl;
        cout << fixed << setprecision(2);
        cout << "Fare: $" << calculateFare() << endl;
    }
};

// StandardRide inherits common ride data from Ride
class StandardRide : public Ride {
public:
    StandardRide(int rideID, string pickupLocation, string dropoffLocation, double distance)
        : Ride(rideID, pickupLocation, dropoffLocation, distance) {}

    double calculateFare() const override {
        const double baseFare = 3.00;
        const double ratePerMile = 1.75;
        return baseFare + (getDistance() * ratePerMile);
    }

    string rideType() const override {
        return "Standard Ride";
    }
};

// PremiumRide overrides fare calculation with a higher rate
class PremiumRide : public Ride {
public:
    PremiumRide(int rideID, string pickupLocation, string dropoffLocation, double distance)
        : Ride(rideID, pickupLocation, dropoffLocation, distance) {}

    double calculateFare() const override {
        const double baseFare = 7.00;
        const double ratePerMile = 3.25;
        const double serviceFee = 4.50;
        return baseFare + (getDistance() * ratePerMile) + serviceFee;
    }

    string rideType() const override {
        return "Premium Ride";
    }
};

class Driver {
private:
    int driverID;
    string name;
    double rating;

    // Encapsulation: assigned rides are private and updated through addRide()
    vector<shared_ptr<Ride>> assignedRides;

public:
    Driver(int driverID, string name, double rating)
        : driverID(driverID), name(name), rating(rating) {}

    void addRide(shared_ptr<Ride> ride) {
        assignedRides.push_back(ride);
    }

    void getDriverInfo() const {
        cout << "Driver ID: " << driverID << endl;
        cout << "Driver Name: " << name << endl;
        cout << "Rating: " << rating << endl;
        cout << "Completed Rides: " << assignedRides.size() << endl;
    }

    void viewAssignedRides() const {
        cout << "\nAssigned Ride History for Driver " << name << endl;

        if (assignedRides.empty()) {
            cout << "No assigned rides yet." << endl;
            return;
        }

        for (const auto& ride : assignedRides) {
            ride->rideDetails();
            cout << endl;
        }
    }
};

class Rider {
private:
    int riderID;
    string name;

    // Encapsulation: requested rides are managed only through class methods
    vector<shared_ptr<Ride>> requestedRides;

public:
    Rider(int riderID, string name)
        : riderID(riderID), name(name) {}

    void requestRide(shared_ptr<Ride> ride) {
        requestedRides.push_back(ride);
    }

    void getRiderInfo() const {
        cout << "Rider ID: " << riderID << endl;
        cout << "Rider Name: " << name << endl;
        cout << "Requested Rides: " << requestedRides.size() << endl;
    }

    void viewRides() const {
        cout << "\nRide History for Rider " << name << endl;

        if (requestedRides.empty()) {
            cout << "No requested rides yet." << endl;
            return;
        }

        for (const auto& ride : requestedRides) {
            ride->rideDetails();
            cout << endl;
        }
    }
};

int main() {
    cout << "Ride Sharing System " << endl << endl;

    shared_ptr<Ride> ride1 = make_shared<StandardRide>(
        1001, "Tempe Marketplace", "Phoenix Sky Harbor Airport", 8.5
    );

    shared_ptr<Ride> ride2 = make_shared<PremiumRide>(
        1002, "Wells Fargo Chandler Office", "Downtown Phoenix", 22.0
    );

    shared_ptr<Ride> ride3 = make_shared<StandardRide>(
        1003, "Arizona State University", "Scottsdale Fashion Square", 10.2
    );

    shared_ptr<Ride> ride4 = make_shared<PremiumRide>(
        1004, "Chandler Fashion Center", "Old Town Scottsdale", 18.6
    );

    shared_ptr<Ride> ride5 = make_shared<StandardRide>(
        1005, "Mesa Riverview", "Gilbert Heritage District", 12.4
    );

    // Polymorphism: different ride types are stored in one Ride collection
    vector<shared_ptr<Ride>> allRides = {ride1, ride2, ride3, ride4, ride5};

    cout << "Ride List" << endl;

    for (const auto& ride : allRides) {
        ride->rideDetails();
        cout << endl;
    }

    Driver driver1(501, "Rohit Sharma", 4.8);
    driver1.addRide(ride1);
    driver1.addRide(ride2);

    Driver driver2(502, "Peter", 4.9);
    driver2.addRide(ride3);
    driver2.addRide(ride4);
    driver2.addRide(ride5);

    Rider rider1(301, "Gunakar Maddi");
    rider1.requestRide(ride1);
    rider1.requestRide(ride3);

    Rider rider2(302, "Josh");
    rider2.requestRide(ride2);
    rider2.requestRide(ride4);
    rider2.requestRide(ride5);

    vector<Driver> drivers = {driver1, driver2};
    vector<Rider> riders = {rider1, rider2};

    cout << "Driver Information" << endl;

    for (const auto& driver : drivers) {
        driver.getDriverInfo();
        driver.viewAssignedRides();
        cout << endl;
    }

    cout << "Rider Information" << endl;

    for (const auto& rider : riders) {
        rider.getRiderInfo();
        rider.viewRides();
        cout << endl;
    }

    return 0;
}