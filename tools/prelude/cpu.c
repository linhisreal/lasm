typedef struct {
    // Intel's Cooper Lake.
    unsigned vendor, type, subtype, features[1];
} model;
// The same as lasm's `cpuid` says.
model __cpu_model = { 1, 3, 23, { 0xffffc7ff } };
unsigned __cpu_features2[4] = { 0x56cedf3f, 0xe0024576, 7 };
int __cpu_indicator_init(void) { return 0; }
