#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    int i;
    int n = 3; // We will create 3 child processes
    pid_t pid;

    printf("Parent process started (PID: %d)\n", getpid());

    for (i = 0; i < n; i++) {
        pid = fork();

        if (pid < 0) {
            // Handle error if fork fails
            perror("Fork failed");
            exit(1);
        }

        if (pid == 0) {
            // This block runs in the Child process
            printf("  -> Child %d (PID: %d) is running...\n", i + 1, getpid());
            sleep(2); // Simulate some work
            printf("  -> Child %d (PID: %d) is finishing.\n", i + 1, getpid());
            exit(0); 
        }
    }

    // This block runs only in the Parent process
    printf("Parent is waiting to reap children...\n");
    
    for (i = 0; i < n; i++) {
        // wait(NULL) blocks the parent until a child finishes
        // It returns the PID of the cleaned-up child
        pid_t child_pid = wait(NULL); 
        printf("Cleanup: Parent just reaped Child with PID %d\n", child_pid);
    }

    printf("All children cleaned up. No zombies left. Parent exiting.\n");
    return 0;
}
