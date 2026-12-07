// Stop 18 examples: new keywords for things from earlier stops
package K18Examples {
    private import Metaobjects::SemanticMetadata;
    private import ScalarValues::*;

    // 1. Grandma's recipes (stop 6) get their own word
    abstract behavior Recipe;
    abstract step recipes : Recipe [0..*] nonunique;
    metaclass <recipe> RecipeKeyword
            :> SemanticMetadata {
        :>> baseType = recipes meta KerML::Feature;
    }
    #recipe behavior Cornbread {
        step mix;
        step bake;
        succession first mix then bake;
    }

    // 2. The snack bar's house rules (stop 7)
    abstract predicate HouseRule;
    metaclass <rule> RuleKeyword
            :> SemanticMetadata {
        :>> baseType =
            HouseRule meta KerML::Classifier;
    }
    #rule predicate Plump {
        in feature weight : Real [1];
        weight > 2.0
    }

    // 3. Two keywords at once (stop 10): one gives meaning,
    //    the other is a plain label
    metaclass <tested> Tested;
    #tested #recipe behavior SwampSoup {
        step simmer;
    }
}
