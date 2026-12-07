// Mini IDL: interfaces, records and operations
package MiniIDL {
    private import Metaobjects::SemanticMetadata;

    abstract struct Interface;
    abstract feature interfaces : Interface [0..*] nonunique;
    abstract datatype Record;
    abstract feature records : Record [0..*] nonunique;
    abstract function Operation;
    abstract expr operations : Operation [0..*] nonunique;

    metaclass <interface> InterfaceKeyword :> SemanticMetadata {
        :>> baseType = interfaces meta KerML::Feature;
    }
    metaclass <record> RecordKeyword :> SemanticMetadata {
        :>> baseType = records meta KerML::Feature;
    }
    metaclass <operation> OperationKeyword :> SemanticMetadata {
        :>> baseType = operations meta KerML::Feature;
    }
}

package SwampWeather {
    private import MiniIDL::*;
    private import ScalarValues::*;

    #record datatype Reading {
        feature celsius : Real [1];
        feature station : String [1];
    }
    #interface struct Thermometer {
        feature last : Reading [1];
        #operation function read {
            in feature unit : String [1];
            return feature r : Reading [1];
        }
    }
}
