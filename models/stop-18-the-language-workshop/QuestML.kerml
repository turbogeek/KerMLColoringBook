// QuestML: a language for treasure hunts
package QuestML {
    private import Metaobjects::SemanticMetadata;
    private import ScalarValues::String;

    abstract struct Place {
        feature clue : String [0..1];
    }
    abstract feature places : Place [0..*] nonunique;
    abstract struct GoldCard {
        feature title : String [1];
    }
    abstract feature cards : GoldCard [0..*] nonunique;
    abstract struct Map;
    abstract feature maps : Map [0..*] nonunique;

    metaclass <stop> StopKeyword :> SemanticMetadata {
        :>> baseType = places meta KerML::Feature;
    }
    metaclass <card> CardKeyword :> SemanticMetadata {
        :>> baseType = cards meta KerML::Feature;
    }
    metaclass <map> MapKeyword :> SemanticMetadata {
        :>> baseType = maps meta KerML::Feature;
    }
}

package TheLastLeg {
    private import QuestML::*;

    #stop struct Shoals {
        :>> clue = "Footprint #(3) marks the spot.";
    }
    #stop struct Lighthouse {
        :>> clue = "It speaks two languages.";
    }
    #card struct Card17 {
        :>> title = "KerML and SysML v2";
    }
    #map struct LastLeg {
        composite #stop feature stop16 : Shoals [1];
        composite #stop feature stop17 : Lighthouse [1];
        #card feature prize : Card17 [1];
    }
}
