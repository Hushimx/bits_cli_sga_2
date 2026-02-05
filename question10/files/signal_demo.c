#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <sys/wait.h>

// Global flag to control the parent's loop
int keep_running = 1;

// Signal handler function
void handle_signal(int sig) {
    if (sig == SIGTERM) {
        printf("\n[Parent] Received SIGTERM (Termination Signal) from child. Preparing to close...\n");
    } else if (sig == SIGINT) {
        printf("\n[Parent] Received SIGINT (Interrupt Signal) from child. Graceful exit initiated.\n");
        keep_running = 0; // Break the infinite loop
    }
}

int main() {
    // Register the handler for both signals
    signal(SIGTERM, handle_signal);
    signal(SIGINT, handle_signal);

    printf("Parent Process (PID: %d) is now running indefinitely...\n", getpid());

    // Create Child 1 to send SIGTERM
    if (fork() == 0) {
        sleep(5);
        printf("[Child 1] Sending SIGTERM to parent...\n");
        kill(getppid(), SIGTERM);
        exit(0);
    }

    // Create Child 2 to send SIGINT
    if (fork() == 0) {
        sleep(10);
        printf("[Child 2] Sending SIGINT to parent...\n");
        kill(getppid(), SIGINT);
        exit(0);
    }

    // Parent's "indefinite" loop
    while (keep_running) {
        printf("Parent is working...\n");
        sleep(2);
    }

    printf("Parent has exited gracefully. Goodbye!\n");
    return 0;
}
