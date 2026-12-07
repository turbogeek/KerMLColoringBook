package BobsSalami {
    private import ScalarValues::*;

    struct Person {
        const feature name : String;
        var feature age : Natural;
        var feature heightCm : Real;

        portion feature childhood : Person [1] :> timeSlices;
        portion feature adulthood : Person [1] :> timeSlices;
        portion feature tenthBirthday : Person [1] :> snapshots {
            const feature redefines age = 10;
        }
        portion feature head : Person [1] :> spaceSlices;

        connector :Occurrences::HappensBefore from childhood to adulthood;
        connector :Occurrences::HappensDuring from tenthBirthday to childhood;
    }
    feature bob : Person [1];
    feature bobAtBirth chains bob.startShot;
}
