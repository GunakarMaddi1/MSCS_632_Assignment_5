"Base class for all ride types"
Object subclass: Ride [
    | rideID pickupLocation dropoffLocation distance |

    Ride class >> id: anID pickup: pickup dropoff: dropoff distance: miles [
        ^self new initializeId: anID pickup: pickup dropoff: dropoff distance: miles
    ]

    initializeId: anID pickup: pickup dropoff: dropoff distance: miles [
        rideID := anID.
        pickupLocation := pickup.
        dropoffLocation := dropoff.
        distance := miles.
        ^self
    ]

    rideID [
        ^rideID
    ]

    pickupLocation [
        ^pickupLocation
    ]

    dropoffLocation [
        ^dropoffLocation
    ]

    distance [
        ^distance
    ]

    "Subclasses must provide their own fare calculation"
    fare [
        self subclassResponsibility
    ]

    rideType [
        ^'Generic Ride'
    ]

    rideDetails [
        Transcript show: 'Ride ID: ', rideID printString; cr.
        Transcript show: 'Ride Type: ', self rideType; cr.
        Transcript show: 'Pickup Location: ', pickupLocation; cr.
        Transcript show: 'Dropoff Location: ', dropoffLocation; cr.
        Transcript show: 'Distance: ', distance printString, ' miles'; cr.
        Transcript show: 'Fare: $', self fare printString; cr.
    ]
]

"StandardRide inherits common ride details from Ride"
Ride subclass: StandardRide [
    fare [
        | baseFare ratePerMile |
        baseFare := 3.00.
        ratePerMile := 1.75.
        ^baseFare + (self distance * ratePerMile)
    ]

    rideType [
        ^'Standard Ride'
    ]
]

"PremiumRide overrides fare with a higher rate and service fee"
Ride subclass: PremiumRide [
    fare [
        | baseFare ratePerMile serviceFee |
        baseFare := 7.00.
        ratePerMile := 3.25.
        serviceFee := 4.50.
        ^baseFare + (self distance * ratePerMile) + serviceFee
    ]

    rideType [
        ^'Premium Ride'
    ]
]

Object subclass: Driver [
    | driverID name rating assignedRides |

    Driver class >> id: anID name: driverName rating: driverRating [
        ^self new initializeId: anID name: driverName rating: driverRating
    ]

    initializeId: anID name: driverName rating: driverRating [
        driverID := anID.
        name := driverName.
        rating := driverRating.

        "Encapsulation: assigned rides are managed through Driver methods"
        assignedRides := OrderedCollection new.
        ^self
    ]

    addRide: aRide [
        assignedRides add: aRide.
    ]

    getDriverInfo [
        Transcript show: 'Driver ID: ', driverID printString; cr.
        Transcript show: 'Driver Name: ', name; cr.
        Transcript show: 'Rating: ', rating printString; cr.
        Transcript show: 'Completed Rides: ', assignedRides size printString; cr.
    ]

    viewAssignedRides [
        Transcript cr.
        Transcript show: 'Assigned Ride History for Driver ', name; cr.

        assignedRides isEmpty
            ifTrue: [ Transcript show: 'No assigned rides yet.'; cr. ]
            ifFalse: [
                assignedRides do: [ :ride |
                    ride rideDetails.
                    Transcript cr.
                ].
            ].
    ]
]

Object subclass: Rider [
    | riderID name requestedRides |

    Rider class >> id: anID name: riderName [
        ^self new initializeId: anID name: riderName
    ]

    initializeId: anID name: riderName [
        riderID := anID.
        name := riderName.

        "Encapsulation: requested rides are managed through Rider methods"
        requestedRides := OrderedCollection new.
        ^self
    ]

    requestRide: aRide [
        requestedRides add: aRide.
    ]

    getRiderInfo [
        Transcript show: 'Rider ID: ', riderID printString; cr.
        Transcript show: 'Rider Name: ', name; cr.
        Transcript show: 'Requested Rides: ', requestedRides size printString; cr.
    ]

    viewRides [
        Transcript cr.
        Transcript show: 'Ride History for Rider ', name; cr.

        requestedRides isEmpty
            ifTrue: [ Transcript show: 'No requested rides yet.'; cr. ]
            ifFalse: [
                requestedRides do: [ :ride |
                    ride rideDetails.
                    Transcript cr.
                ].
            ].
    ]
]

| ride1 ride2 ride3 ride4 ride5 allRides driver1 driver2 rider1 rider2 drivers riders |

Transcript show: 'Ride Sharing System'; cr; cr.

ride1 := StandardRide
    id: 1001
    pickup: 'Tempe Marketplace'
    dropoff: 'Phoenix Sky Harbor Airport'
    distance: 8.5.

ride2 := PremiumRide
    id: 1002
    pickup: 'Wells Fargo Chandler Office'
    dropoff: 'Downtown Phoenix'
    distance: 22.0.

ride3 := StandardRide
    id: 1003
    pickup: 'Arizona State University'
    dropoff: 'Scottsdale Fashion Square'
    distance: 10.2.

ride4 := PremiumRide
    id: 1004
    pickup: 'Chandler Fashion Center'
    dropoff: 'Old Town Scottsdale'
    distance: 18.6.

ride5 := StandardRide
    id: 1005
    pickup: 'Mesa Riverview'
    dropoff: 'Gilbert Heritage District'
    distance: 12.4.

"Polymorphism: StandardRide and PremiumRide objects are stored together"
allRides := OrderedCollection new.
allRides add: ride1.
allRides add: ride2.
allRides add: ride3.
allRides add: ride4.
allRides add: ride5.

Transcript show: 'Rides List'; cr.

allRides do: [ :ride |
    ride rideDetails.
    Transcript cr.
].

driver1 := Driver id: 501 name: 'Rohit Sharma' rating: 4.8.
driver1 addRide: ride1.
driver1 addRide: ride2.

driver2 := Driver id: 502 name: 'Peter' rating: 4.9.
driver2 addRide: ride3.
driver2 addRide: ride4.
driver2 addRide: ride5.

rider1 := Rider id: 301 name: 'Gunakar Maddi'.
rider1 requestRide: ride1.
rider1 requestRide: ride3.

rider2 := Rider id: 302 name: 'Josh'.
rider2 requestRide: ride2.
rider2 requestRide: ride4.
rider2 requestRide: ride5.

drivers := OrderedCollection new.
drivers add: driver1.
drivers add: driver2.

riders := OrderedCollection new.
riders add: rider1.
riders add: rider2.

Transcript show: 'Driver Information'; cr.

drivers do: [ :driver |
    driver getDriverInfo.
    driver viewAssignedRides.
    Transcript cr.
].

Transcript show: 'Rider Information'; cr.

riders do: [ :rider |
    rider getRiderInfo.
    rider viewRides.
    Transcript cr.
].