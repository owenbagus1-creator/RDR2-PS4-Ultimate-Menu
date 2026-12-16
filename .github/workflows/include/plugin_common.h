#pragma once
#include <stdint.h>
#include <stddef.h>

extern "C" {
    int module_start(size_t argc, const void* args);
    int module_stop(size_t argc, const void* args);
}

struct Vector3 {
    float x;
    float _pad0;
    float y;
    float _pad1;
    float z;
    float _pad2;
};

typedef uint32_t Hash;
typedef int32_t Entity;
typedef int32_t Ped;
typedef int32_t Player;
