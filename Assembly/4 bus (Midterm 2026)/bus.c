typedef struct {
    char line;
    short stops[3];
    int *delays;
} Bus;

typedef int (*Ride)(Bus *);

int late(Bus *bus) {
    return bus->stops[2] + bus->delays[bus->line];
}

int timetable(Bus *buses, int count, Ride ride) {
    int total = 0;

    for (int i = 0; i < count; i++) {
        short minutes = (short)ride(buses + i);
        total += minutes;
    }

    return total;
}
