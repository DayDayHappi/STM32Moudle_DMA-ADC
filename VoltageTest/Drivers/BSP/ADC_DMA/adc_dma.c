/*
 * adc.c
 *
 *  Created on: Oct 17, 2025
 *      Author: wjw
 */

#include "adc_dma.h"

float voltage_current[2] = {0};
uint16_t g_adc_dma_buf[ADC_DMA_BUF_SIZE];   /* ADC DMA BUF */

/*
 * DMA+ADC多通道连续扫描模式
 * */
void ADC_Collection_DMA()
{
	if (g_adc_dma_sta == 1)
	    {
	        for (uint8_t ch = 0; ch < 2; ch++)
	        {
	            uint32_t sum = 0;
	            // 累加每个通道的采样值（10次）
	            for (uint16_t i = 0; i < ADC_DMA_BUF_SIZE / NbrofADCChannel; i++)
	            {
	                sum += g_adc_dma_buf[(2 * i) + ch];
	            }
	            uint16_t avg = sum / (ADC_DMA_BUF_SIZE / NbrofADCChannel);  // 求平均值
	            voltage_current[ch] = (float)avg / 4096.0f *3.3f;
	            printf("voltage[%d] = %.4f\r\n",ch, voltage_current[ch]);
	        }
	        g_adc_dma_sta = 0;                      // 清除采集完成标志
	        adc_dma_enable(ADC_DMA_BUF_SIZE);       // 启动下一次采样
	    }
}
