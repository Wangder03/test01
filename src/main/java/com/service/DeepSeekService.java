package com.service;

public interface DeepSeekService {

    // 调用DeepSeek API获取建议
    String getAISuggestion(String productName, Integer sales, Integer stock);

    // 提取建议类型
    String extractSuggestionType(String suggestion);
}
