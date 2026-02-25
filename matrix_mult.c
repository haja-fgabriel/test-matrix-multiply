#include <stdio.h>
#include <stdlib.h>

int main() {
    // Allocate memory for matrices
    const int maxSize = 8192;
    long *m1 = (long *)malloc(sizeof(long) * maxSize);
    long *m2 = (long *)malloc(sizeof(long) * maxSize);
    long *result = (long *)malloc(sizeof(long) * maxSize);

    if (!m1 || !m2 || !result) {
        printf("Memory allocation failed\n");
        return 1;
    }

    // Read matrix 1
    FILE *f1 = fopen("m1.txt", "r");
    if (!f1) {
        printf("Cannot open m1.txt\n");
        return 1;
    }

    long n1, m1_cols;
    fscanf(f1, "%ld %ld", &n1, &m1_cols);
    printf("Matrix 1: %ld x %ld\n", n1, m1_cols);

    for (long i = 0; i < n1 * m1_cols; i++) {
        fscanf(f1, "%ld", &m1[i]);
    }
    fclose(f1);

    // Read matrix 2
    FILE *f2 = fopen("m2.txt", "r");
    if (!f2) {
        printf("Cannot open m2.txt\n");
        return 1;
    }

    long n2, m2_cols;
    fscanf(f2, "%ld %ld", &n2, &m2_cols);
    printf("Matrix 2: %ld x %ld\n", n2, m2_cols);

    for (long i = 0; i < n2 * m2_cols; i++) {
        fscanf(f2, "%ld", &m2[i]);
    }
    fclose(f2);

    // Check dimensions
    if (m1_cols != n2) {
        printf("Dimension mismatch\n");
        return 1;
    }

    // Multiply
    for (long i = 0; i < n1; i++) {
        for (long j = 0; j < m2_cols; j++) {
            long sum = 0;
            for (long k = 0; k < m1_cols; k++) {
                sum += m1[i * m1_cols + k] * m2[k * m2_cols + j];
            }
            result[i * m2_cols + j] = sum;
        }
    }

    // Write result
    FILE *fout = fopen("result.txt", "w");
    fprintf(fout, "%ld %ld\n", n1, m2_cols);
    for (long i = 0; i < n1; i++) {
        for (long j = 0; j < m2_cols; j++) {
            if (j > 0) fprintf(fout, " ");
            fprintf(fout, "%ld", result[i * m2_cols + j]);
        }
        fprintf(fout, "\n");
    }
    fclose(fout);

    printf("Matrix multiplication completed successfully!\n");

    free(m1);
    free(m2);
    free(result);

    return 0;
}
