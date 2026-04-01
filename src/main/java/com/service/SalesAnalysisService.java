package com.service;

import java.util.Map;

public interface SalesAnalysisService {
    // 获取30天销量数据
    Map<String, Integer> getRecent30DaysSales();

    // 获取当前库存
    Map<String, Integer> getCurrentStock();

    // 获取商品编号映射
    Map<String, String> getProductCodeMapping();
}
