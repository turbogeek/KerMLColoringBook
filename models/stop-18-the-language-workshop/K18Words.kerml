// The code on Grandma Edsel's Stop 18 word cards
package K18Words {
    private import Metaobjects::SemanticMetadata;
    private import ScalarValues::String;

    // semantic metadata and its base type
    abstract struct Place {
        feature clue : String [0..1];
    }
    abstract feature places : Place [0..*] nonunique;
    metaclass <stop> StopKeyword :> SemanticMetadata {
        :>> baseType = places meta KerML::Feature;
    }

    // a base type that is a classifier
    abstract behavior Recipe;
    metaclass <recipe> RecipeKeyword :> SemanticMetadata {
        :>> baseType = Recipe meta KerML::Classifier;
    }

    // user-defined keywords on a classifier and on a feature
    #stop struct Swamp {
        :>> clue = "Look under the lily pad.";
    }
    #recipe behavior Cornbread;
    struct Trip {
        composite #stop feature first16 : Swamp [1];
    }
}
