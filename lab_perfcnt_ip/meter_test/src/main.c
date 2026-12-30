#include "xparameters.h"
#include "xil_io.h"
#include "xil_printf.h"

#define BASE XPAR_PERFCNT_IP_0_S00_AXI_BASEADDR
#define RUNNING (BASE + 4U)
#define COUNT(ch) (BASE + 8U + 4U * (ch))
#define DEMO_START (1U << 12)
#define ALL_CHANNELS 0xFU
#define NS_PER_CYCLE 10U

volatile u32 cycles[4];
volatile u32 passed;

static void pulse(u32 command)
{
    Xil_Out32(BASE, command);
    Xil_Out32(BASE, 0U);
}

static int test_counter(void)
{
    passed = 0;
    pulse(ALL_CHANNELS << 8);
    if (Xil_In32(RUNNING) & ALL_CHANNELS) return 1;
    for (unsigned i = 0; i < 4; ++i) {
        if (Xil_In32(COUNT(i)) != 0) return 2;
    }

    /* Hardware generates all four STOP edges. A fast run may finish
       before the processor reads RUNNING for the first time. */
    pulse(DEMO_START);
    for (unsigned retry = 0; retry < 10000U; ++retry) {
        if (!(Xil_In32(RUNNING) & ALL_CHANNELS) && Xil_In32(COUNT(3)) != 0) {
            for (unsigned i = 0; i < 4; ++i) {
                const u32 expected = 10U * (i + 1U);
                cycles[i] = Xil_In32(COUNT(i));
                if (cycles[i] == expected && Xil_In32(COUNT(i)) == expected)
                    passed |= 1U << i;
                xil_printf("CH%d: %d cycles, %d ns (expected %d)\r\n",
                           i, cycles[i], cycles[i] * NS_PER_CYCLE, expected);
            }
            return passed == ALL_CHANNELS ? 0 : 4;
        }
    }
    return 3;
}

int main(void)
{
    xil_printf("\r\nPERFCNT | MicroBlaze | 100 MHz | 10 ns/cycle\r\n");
    int result = test_counter();
    if (result == 0)
        xil_printf("Status: PASS\r\n");
    else
        xil_printf("Status: FAIL, step %d\r\n", result);
    while (1) {}
}
