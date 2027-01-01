package DockOntology {
    struct Horn;
    struct Tag;
    struct Bell;

    struct Ferry {
        feature horn : Horn [1];
    }
    struct Tug :> Ferry;

    feature tag : Tag [0..1]
        featured by Ferry;

    feature bell : Bell [0..1];
}
