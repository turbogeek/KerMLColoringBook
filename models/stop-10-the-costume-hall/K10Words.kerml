package K10Words {
    private import ScalarValues::*;
    metaclass Reviewed {
        feature reviewer : String;
        feature passed : Boolean;
    }
    metaclass Secret;
    struct Recipe {
        @Reviewed { reviewer = "Grandma"; passed = true; }
    }
    metadata Secret about Recipe;
    metaclass <sweet> SweetTag;
    #sweet behavior Bake;
    struct Cake {
        metadata Reviewed {
            redefines reviewer = "Bob";
            redefines passed = false;
        }
    }
    package OnlyReviewed {
        public import K10Words::*[@Reviewed];
    }
    feature reviewedRecipe : Boolean = Recipe @@ Reviewed;
}
