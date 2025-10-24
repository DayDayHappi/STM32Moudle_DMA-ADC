/*
 * conversion.c
 *
 *  Created on: Oct 17, 2025
 *      Author: wjw
 */

#include "conversion.h"
/*
 *
 * */
void UART_SendFloat(UART_HandleTypeDef *huart, float value)
{
    int sign = 0;
    if (value < 0) {
        sign = 1;
        value = -value;
    }

    int int_part = (int)value;
    int frac_part = (int)roundf((value - int_part) * 10000.0f);  // 四位小数

    if (frac_part >= 10000) {  // 修正进位
        int_part += 1;
        frac_part -= 10000;
    }

    char buf[64];
    if (sign)
        snprintf(buf, sizeof(buf), "-%d.%04d\r\n", int_part  , frac_part);
    else
        snprintf(buf, sizeof(buf), "%d.%04dV\r\n", int_part, frac_part);

    HAL_UART_Transmit(huart, (uint8_t*)buf, strlen(buf), HAL_MAX_DELAY);
}
