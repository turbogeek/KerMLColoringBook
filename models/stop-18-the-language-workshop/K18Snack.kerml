// Bonus card 18, your turn: one answer
package SnackBar {
    private import Metaobjects::SemanticMetadata;

    abstract struct Snack;
    abstract feature snacks : Snack [0..*] nonunique;
    metaclass <snack> SnackKeyword :> SemanticMetadata {
        :>> baseType = snacks meta KerML::Feature;
    }

    #snack struct Fly;
}
