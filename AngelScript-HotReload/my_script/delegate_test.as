
funcdef void process_f(int);

process_f@ g_func;

void my_func(int v) {
    println("My Value is " + v);
}

int tick_frame() {
    println("tick_frame() is called");

    if (g_func !is null) {
        g_func(9999);
    }

    println("start!");

    if (g_func is null) {
        @g_func = my_func;
        g_func(696);
    }

    return 123;
}

// AngelScript のハンドル @ は、ポインタと言うより後から取っ付け可能な参照渡しと考えるといいかも
