package K14Examples {
    private import ScalarValues::*;
    private import Collections::*;
    private import VectorValues::*;
    private import VectorFunctions::*;
    // 1. Grandma's recipe box (K6 behaviors)
    struct RecipeBox {
        feature cards : List [1];
        feature cups : Rational [1];
    }
    // 2. The pickleball scoreboard (K5 var features)
    struct Scoreboard {
        var feature us : Natural [1];
        var feature them : Natural [1];
        feature server : Positive [1];
    }
    // 3. The ferry's heading (K11 objects, K13 frames)
    struct Ferry {
        feature heading
            : CartesianThreeVectorValue [1] =
            CartesianThreeVectorOf(
                (1.0, 1.0, 0.0));
    }
}
