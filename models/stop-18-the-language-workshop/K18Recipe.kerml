// Bonus card 18: the recipe for a word of your own
package MyLanguage {
    private import Metaobjects::SemanticMetadata;

    // 1. meaning: a library type and a feature of it
    abstract struct Thing;
    abstract feature things : Thing [0..*] nonunique;

    // 2. label: a metaclass that points at it
    metaclass <thing> ThingKeyword :> SemanticMetadata {
        :>> baseType = things meta KerML::Feature;
    }
}

// 3. spelling: use the short name after #
package MyModel {
    private import MyLanguage::*;

    #thing struct Lamp;                          // Lamp :> Thing
    #thing struct Shed {
        composite #thing feature lamp : Lamp;    // lamp subsets things
    }
}
