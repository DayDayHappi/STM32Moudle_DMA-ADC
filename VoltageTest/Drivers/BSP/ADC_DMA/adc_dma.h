/*
 * adc.h
 *
 *  Created on: Oct 17, 2025
 *      Author: wjw
 */

#ifndef BSP_ADC_DMA_ADC_DMA_H_
#define BSP_ADC_DMA_ADC_DMA_H_
#include <stdint.h>
#include "./common/DataTypeConversion/conversion.h"
#define NbrofADCChannel 2
#define DepthofChannel 10
#define ADC_DMA_BUF_SIZE        NbrofADCChannel * DepthofChannel      /* ADC DMA采集 BUF大小, 应等于ADC通道数的整数倍 */
extern uint8_t g_adc_dma_sta;               /* DMA传输状态标志, 0,未完成; 1, 已完成 */
void ADC_Collection_DMA();

#endif /* BSP_ADC_DMA_ADC_DMA_H_ */
