// A tiny SysML: two SysML v2 words made in KerML
package MiniSysML {
    private import Metaobjects::SemanticMetadata;

    // the meaning: library types (SysML: Parts, Actions)
    abstract struct Part;
    abstract composite feature parts : Part [0..*] nonunique;
    abstract behavior Action;
    abstract step actions : Action [0..*] nonunique;

    // the label and the spelling: one keyword for each
    metaclass <part> PartKeyword :> SemanticMetadata {
        :>> baseType = parts meta KerML::Feature;
    }
    metaclass <action> ActionKeyword :> SemanticMetadata {
        :>> baseType = actions meta KerML::Feature;
    }
}

package Lighthouse {
    private import MiniSysML::*;

    #part struct Lamp;
    #action behavior Shine;
    #part struct Tower {
        composite #part feature lamp : Lamp [1];
    }
    #action behavior Night {
        #action step warmUp : Shine;
        #action step sweep : Shine;
        succession first warmUp then sweep;
    }
}
