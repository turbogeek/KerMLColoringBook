package K10Examples {
    private import ScalarValues::*;

    // 1. The Census marks who filled in the form
    metaclass Counted {
        feature year : Integer;
    }
    struct Frog;
    struct Salamander;
    struct Pond {
        composite feature frogs : Frog [*];
        @Counted { year = 2030; }
    }

    // 2. Grandma's tested recipes
    metaclass Tested;
    behavior Cornbread { @Tested; }
    behavior Soup;
    package TestedRecipes {
        public import K10Examples::*[@Tested];
    }

    // 3. A tag only behaviors may wear
    metaclass PickleballMove {
        subsets annotatedElement : KerML::Behavior;
    }
    behavior Dink { @PickleballMove; }
    behavior Smash { @PickleballMove; }
}
