#include <svdpi.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <assert.h>
#include <string.h>

#define MIN_INT32 INT32_MIN
#define MAX_INT32 INT32_MAX

int32_t fixed_point_mul(int32_t a, int32_t b) {
    int overflow = (a == MIN_INT32 && b == MIN_INT32);
    int64_t a_64 = (int64_t)a;
    int64_t b_64 = (int64_t)b;
    int64_t ab_64 = a_64 * b_64;
    int64_t nudge = ((int64_t)1 << 30);
    int32_t ab_x2_high32 = (int32_t)((ab_64 + nudge) / ((int64_t)1 << 31));
    return overflow ? MAX_INT32 : ab_x2_high32;
}

int32_t rounding_right_shift(int32_t x, int exponent) {
    assert(0 <= exponent && exponent <= 31);
    int32_t mask = (1 << exponent) - 1;
    int32_t remainder = x & mask;
    int32_t threshold = (mask >> 1) + ((x < 0) & 1);
    int32_t result = (x >> exponent) + ((remainder > threshold) & 1);
    return result;
}

void convert_fixed_point(double m, int bits, int32_t* m0, int* n) {
    int exp;
    double m0_double = frexp(m, &exp);
    // printf("m0_double: %f\n", m0_double);
    // printf("%f, %f\n", m0_double * (uint32_t)(1 << bits), round(m0_double * (uint32_t)(1 << bits)));
    *m0 = (int32_t)round(m0_double * (uint32_t)(1 << bits));
    *n = -exp;
}

void quant_matmul(int8_t* inputs, int8_t* weights, int32_t* biases, 
                  double inp_q_scale, int8_t inp_q_zero_point,
                  double w_q_scale, int8_t w_q_zero_point,
                  double out_q_scale, int8_t out_q_zero_point,
                  int input_size, int output_size, int relu,
                  int8_t* output) {
    int32_t m0;
    int n;
    convert_fixed_point(inp_q_scale * w_q_scale / out_q_scale, 31, &m0, &n);
    printf("m0: %d, n: %d\n", m0, n);

    int16_t* z_inputs = (int16_t*)malloc(input_size * sizeof(int16_t));
    int16_t* z_weights = (int16_t*)malloc(input_size * output_size * sizeof(int16_t));
    int32_t* matmul_out = (int32_t*)malloc(output_size * sizeof(int32_t));

    for (int i = 0; i < input_size; i++) {
        z_inputs[i] = (int16_t)inputs[i] - (int16_t)inp_q_zero_point;
    }

    for (int i = 0; i < input_size * output_size; i++) {
        z_weights[i] = (int16_t)weights[i] - (int16_t)w_q_zero_point;
    }

    for (int i = 0; i < output_size; i++) {
        int32_t sum = 0;
        for (int j = 0; j < input_size; j++) {
            sum += (int32_t)z_inputs[j] * (int32_t)z_weights[j + i * input_size];
        }
        matmul_out[i] = sum + biases[i];
    }

    for (int i = 0; i < output_size; i++) {
        int32_t scaled = rounding_right_shift(fixed_point_mul(matmul_out[i], m0), n);
        int16_t clipped = (int16_t)(scaled < -32768 ? -32768 : (scaled > 32767 ? 32767 : scaled));
        if (relu && clipped < 0) clipped = 0;
        int16_t added = clipped + out_q_zero_point;
        output[i] = (int8_t)(added < -128 ? -128 : (added > 127 ? 127 : added));
    }

    free(z_inputs);
    free(z_weights);
    free(matmul_out);
}

size_t load_npy(const char* filename, void* data, size_t size) {
    FILE* file = fopen(filename, "rb");
    if (!file) {
        fprintf(stderr, "Error opening file: %s\n", filename);
        exit(1);
    }
    
    // Skip the header (this is a simplified approach)
    fseek(file, 128, SEEK_SET);
    
    // Read the data
    size_t read_size = fread(data, 1, size, file);
    if (read_size != size) {
        fprintf(stderr, "Warning: Expected to read %zu bytes, but read %zu bytes from %s\n", 
                size, read_size, filename);
    }
    
    fclose(file);
    return read_size;
}

extern int calculate_layer(char idx) {
    int input_size = 16384; // 256

    size_t w1_size = 33554432; // 16384
    size_t b1_size = 2048; // 64
    size_t l1_out_size = 2048; // 64

    size_t w2_size = 2097152; // 2048
    size_t b2_size = 1024; // 32
    size_t l2_out_size = 1024; // 32

    size_t w3_size = 2048; // 64 
    size_t b3_size = 2; // 2

    int output_size = 2;

    // array (pointers) to hold the numpy arrays
    int8_t* inp = (int8_t*)malloc(input_size * sizeof(int8_t));
    int8_t* w1 = (int8_t*)malloc(w1_size * sizeof(int8_t));
    int32_t* b1 = (int32_t*)malloc(b1_size * sizeof(int32_t));
    int8_t* l1_out = (int8_t*)malloc(l1_out_size * sizeof(int8_t));    

    int8_t* w2 = (int8_t*)malloc(w2_size * sizeof(int8_t));
    int32_t* b2 = (int32_t*)malloc(b2_size * sizeof(int32_t));
    int8_t* l2_out = (int8_t*)malloc(l2_out_size * sizeof(int8_t));

    int8_t* w3 = (int8_t*)malloc(w3_size * sizeof(int8_t));
    int32_t* b3 = (int32_t*)malloc(b3_size * sizeof(int32_t));
    int8_t* l3_res = (int8_t*)malloc(output_size * sizeof(int8_t));
    
    if ( (!l2_out || !w3 || !b3) || (!l1_out || !w2 || !b2) || (!inp || !w1 || !b1) ) {
        fprintf(stderr, "Memory allocation failed\n");
        exit(1);
    }

    if (!l3_res) {
        fprintf(stderr, "Memory allocation failed for l3_res\n");
        exit(1);
    }

    char base_path[] = "./vitmodel/";
    char inp_base_path[] = "./../python_test_data/inputs/";

    char inp_path[100];
    char inp_filename[5]; 
    inp_filename[0] = idx+'0';
    strcat(inp_filename, ".npy");
    strcpy(inp_path, inp_base_path);
    strcat(inp_path, inp_filename);

    char w1_path[100];
    char w1_filename[] = "w1.npy";
    strcpy(w1_path, base_path);
    strcat(w1_path, w1_filename);

    char b1_path[100];
    char b1_filename[] = "b1.npy";
    strcpy(b1_path, base_path);
    strcat(b1_path, b1_filename);

    char w2_path[100];
    char w2_filename[] = "w2.npy";
    strcpy(w2_path, base_path);
    strcat(w2_path, w2_filename);

    char b2_path[100];
    char b2_filename[] = "b2.npy";
    strcpy(b2_path, base_path);
    strcat(b2_path, b2_filename);

    char w3_path[100];
    char w3_filename[] = "w3.npy";
    strcpy(w3_path, base_path);
    strcat(w3_path, w3_filename);

    char b3_path[100];
    char b3_filename[] = "b3.npy";
    strcpy(b3_path, base_path);
    strcat(b3_path, b3_filename);

    load_npy(inp_path, inp, input_size * sizeof(int8_t));
    load_npy(w1_path, w1, w1_size * sizeof(int8_t));
    load_npy(b1_path, b1, b1_size * sizeof(int32_t));

    // load_npy("./testmodel_bias/l1_out.npy", l1_out, l1_out_size * sizeof(int8_t));
    load_npy(w2_path, w2, w2_size * sizeof(int8_t));
    load_npy(b2_path, b2, b2_size * sizeof(int32_t));

    // load_npy("./testmodel_bias/l2_out.npy", l2_out, l2_out_size * sizeof(int8_t));
    load_npy(w3_path, w3, w3_size * sizeof(int8_t));
    load_npy(b3_path, b3, b3_size * sizeof(int32_t));

    // printf("Read %zu bytes for w3 (expected %zu)\n", w3_read, w3_size * sizeof(int8_t));
    // printf("Read %zu bytes for b3 (expected %zu)\n", b3_read, b3_size * sizeof(int32_t));

    // // Print l2_out values
    // printf("l2_out values:\n");
    // for (int i = 0; i < l2_out_size; i++) {
    //     printf("%d ", l2_out[i]);
    //     if ((i + 1) % 16 == 0) printf("\n");
    // }
    // printf("\n\n");

    // // Print w3 values
    // printf("w3 values:\n");
    // for (int i = 0; i < w3_size; i++) {
    //     printf("%d ", w3[i]);
    //     if ((i + 1) % 16 == 0) printf("\n");
    // }
    // printf("\n...\n");

    // // Print b3 values
    // printf("b3 values:\n");
    // for (int i = 0; i < b3_size; i++) {
    //     printf("%d ", b3[i]);
    //     if ((i + 1) % 8 == 0) printf("\n");
    // }
    // printf("\n\n");

    double inp_q_scale = 0.012684423476457596;
    int8_t inp_q_zero_point = 1;

    double w1_q_scale = 0.004072853364050388;
    int8_t w1_q_zero_point = 0;

    double l1_out_q_scale = 0.0934368297457695;
    int8_t l1_out_q_zero_point = -111;

    double w2_q_scale = 0.0027662944048643112;
    int8_t w2_q_zero_point = 0;

    double l2_out_q_scale = 0.2104179710149765;
    int8_t l2_out_q_zero_point = -120;

    double w3_q_scale = 0.0015251103322952986;
    int8_t w3_q_zero_point = 0;

    double l3_out_q_scale = 0.18244023621082306;
    int8_t l3_out_q_zero_point = 58;

    // 1st layer computation
    quant_matmul(inp, w1, b1, 
                 inp_q_scale, inp_q_zero_point,
                 w1_q_scale, w1_q_zero_point,
                 l1_out_q_scale, l1_out_q_zero_point,
                 input_size, l1_out_size, 1, l1_out);

    // 2nd layer computation
    quant_matmul(l1_out, w2, b2, 
                 l1_out_q_scale, l1_out_q_zero_point,
                 w2_q_scale, w2_q_zero_point,
                 l2_out_q_scale, l2_out_q_zero_point,
                 l1_out_size, l2_out_size, 1, l2_out);

    // 3rd layer computation
    quant_matmul(l2_out, w3, b3, 
                 l2_out_q_scale, l2_out_q_zero_point,
                 w3_q_scale, w3_q_zero_point,
                 l3_out_q_scale, l3_out_q_zero_point,
                 l2_out_size, output_size, 0, l3_res);

    FILE* fptr;
    fptr = fopen("log.txt", "w");
    for (int i = 0; i < output_size; i++) {
        fprintf(fptr, "%d\n", l3_res[i]);
    }
    fclose(fptr);

    // // Print l3_res
    // printf("l3_res values:\n");
    // for (int i = 0; i < output_size; i++) {
    //     printf("%d ", l3_res[i]);
    //     if ((i + 1) % 16 == 0) printf("\n");
    // }
    // printf("\n");

    // Free allocated memory
    int res = (int)(l3_res[0] | (l3_res[1] << 8));
    free(l2_out);
    free(w3);
    free(b3);
    free(l3_res);

    return res;
}