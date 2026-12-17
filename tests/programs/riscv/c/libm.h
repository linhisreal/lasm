#define FE_INEXACT 1
#define FE_UNDERFLOW 2
#define FE_OVERFLOW 4
#define FE_DIVBYZERO 8
#define FE_INVALID 16
#define FE_ALL_EXCEPT 31
#define FE_TONEAREST 0
#define FE_TOWARDZERO 1
#define FE_DOWNWARD 2
#define FE_UPWARD 3

double sqrt(double);
float sqrtf(float);
double fabs(double);
double fmin(double, double);
double fmax(double, double);
double fma(double, double, double);
float fmaf(float, float, float);
double floor(double);
double ceil(double);
double trunc(double);
double rint(double);
long lrint(double);
int fesetround(int);
int fegetround(void);
int fetestexcept(int);
int feclearexcept(int);
void *memcpy(void *, const void *, __SIZE_TYPE__);
void *memset(void *, int, __SIZE_TYPE__);
