// The comic: Bob's lunch keyword, with a meaning
package Lunch {
    private import Metaobjects::SemanticMetadata;

    abstract struct Meal;
    abstract feature meals : Meal [0..*] nonunique;
    metaclass <lunch> LunchKeyword :> SemanticMetadata {
        :>> baseType = meals meta KerML::Feature;
    }

    abstract struct Snack;
    abstract feature snacks : Snack [0..*] nonunique;
    metaclass <snack> SnackKeyword :> SemanticMetadata {
        :>> baseType = snacks meta KerML::Feature;
    }

    #lunch struct Pie;
    #snack #lunch struct Tart;
}
