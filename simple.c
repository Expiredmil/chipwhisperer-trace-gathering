#include "hal.h"
#include "stm32f3xx.h"
#include "core_cm4.h"
#include <stdint.h>
#include <string.h>

#include "simpleserial.h"

extern uint32_t sample_a(uint32_t *values);

static volatile uint32_t TARGET_ADDR[8];

uint8_t set_data(uint8_t *data, uint8_t len)
{
    if (len != 32) {
        return 1;
    }

    memcpy((void*)TARGET_ADDR, data, 32);

    return 0; 
}

uint8_t get_pt(uint8_t* cmd, uint8_t len)
{
    volatile uint32_t cycles = sample_a((uint32_t*)TARGET_ADDR);

    simpleserial_put('c', 4, (uint8_t*) &cycles);
    
    return 0;
}

int main(void)
{
    platform_init();
    init_uart();
    trigger_setup();

    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL |= DWT_CTRL_CYCCNTENA_Msk;

    simpleserial_init();
    
    simpleserial_addcmd('p', 32, set_data);
    simpleserial_addcmd('t', 0, get_pt);

    while(1)
        simpleserial_get();
}