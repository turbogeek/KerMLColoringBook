package BobsShoals {
    private import ScalarValues::*;
    struct Shoals {
        feature depths : Real [*] ordered nonunique =
            ((1.5, 0.5), (2.0, 0.25), 3.0);
        // the third sandbar, counting from zero
        feature third : Real [0..1] = depths#(2);
        feature anyShallow : Boolean [1] =
            depths#(1) < 1.0 or depths#(2) < 1.0
            or depths#(3) < 1.0 or depths#(4) < 1.0
            or depths#(5) < 1.0;
    }
}
