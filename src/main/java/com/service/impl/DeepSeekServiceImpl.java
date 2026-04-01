// DeepSeekServiceImpl.java
package com.service.impl;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.service.DeepSeekService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;

@Service("deepSeekService")
public class DeepSeekServiceImpl implements DeepSeekService {

    // 使用DeepSeek API
    @Value("${deepseek.api.url}")
    private String apiUrl;

    @Value("${deepseek.api.key}")
    private String apiKey;

    @Value("${deepseek.api.model}")
    private String model;

    @Override
    public String getAISuggestion(String productName, Integer sales, Integer stock) {
        try {
            // 构建提示词
            String prompt = String.format(
                    "作为超市库存管理专家，请分析以下商品数据并给出进货建议：\n" +
                            "商品名称：%s\n" +
                            "最近30天销量：%d件\n" +
                            "当前库存：%d件\n\n" +
                            "请给出明确的建议：\n" +
                            "1. 建议类型：[多进/少进/持平]\n" +
                            "2. 简要理由\n" +
                            "格式：多进/少进/持平:理由\n" +
                            "例如：多进:销量良好，库存偏低",
                    productName, sales, stock
            );

            // 构建请求JSON
            Map<String, Object> requestBody = new HashMap<>();
            requestBody.put("model", model);

            Map<String, String> message = new HashMap<>();
            message.put("role", "user");
            message.put("content", prompt);

            requestBody.put("messages", new Map[]{message});
            requestBody.put("temperature", 0.7);
            requestBody.put("max_tokens", 200);

            String jsonBody = JSON.toJSONString(requestBody);

            // 使用HttpURLConnection发送请求
            URL url = new URL(apiUrl);
            HttpURLConnection connection = (HttpURLConnection) url.openConnection();

            // 设置请求头
            connection.setRequestMethod("POST");
            connection.setRequestProperty("Content-Type", "application/json");
            connection.setRequestProperty("Accept", "application/json");
            connection.setRequestProperty("Authorization", "Bearer " + apiKey);

            connection.setDoOutput(true);
            connection.setDoInput(true);

            // 发送请求体
            try (OutputStream os = connection.getOutputStream()) {
                byte[] input = jsonBody.getBytes(StandardCharsets.UTF_8);
                os.write(input, 0, input.length);
            }

            // 获取响应
            int responseCode = connection.getResponseCode();

            if (responseCode == HttpURLConnection.HTTP_OK) {
                try (BufferedReader br = new BufferedReader(
                        new InputStreamReader(connection.getInputStream(), StandardCharsets.UTF_8))) {
                    StringBuilder response = new StringBuilder();
                    String responseLine;
                    while ((responseLine = br.readLine()) != null) {
                        response.append(responseLine.trim());
                    }

                    JSONObject jsonResponse = JSON.parseObject(response.toString());

                    if (jsonResponse.containsKey("choices") &&
                            jsonResponse.getJSONArray("choices").size() > 0) {
                        String content = jsonResponse.getJSONArray("choices")
                                .getJSONObject(0)
                                .getJSONObject("message")
                                .getString("content")
                                .trim();

//                        System.out.println("DeepSeek API返回: " + content);
                        return content;
                    } else {
//                        System.out.println("DeepSeek API返回格式异常: " + response.toString());
                        return generateDefaultSuggestion(sales, stock);
                    }
                }
            } else {
                System.out.println("DeepSeek API调用失败，状态码: " + responseCode);
                return generateDefaultSuggestion(sales, stock);
            }

        } catch (Exception e) {
            e.printStackTrace();
            return generateDefaultSuggestion(sales, stock);
        }
    }

    @Override
    public String extractSuggestionType(String suggestion) {
        if (suggestion == null || suggestion.isEmpty()) {
            return "持平";
        }

        if (suggestion.startsWith("多进") || suggestion.contains("多进")) {
            return "多进";
        } else if (suggestion.startsWith("少进") || suggestion.contains("少进")) {
            return "少进";
        } else if (suggestion.startsWith("持平") || suggestion.contains("持平")) {
            return "持平";
        } else {
            // 尝试从内容中提取
            if (suggestion.contains("增加") || suggestion.contains("补货") ||
                    suggestion.contains("热销")) {
                return "多进";
            } else if (suggestion.contains("减少") || suggestion.contains("滞销") ||
                    suggestion.contains("积压")) {
                return "少进";
            } else {
                return "持平";
            }
        }
    }

    private String generateDefaultSuggestion(Integer sales, Integer stock) {
        if (sales == 0) {
            return "少进:无销量记录，建议清理库存";
        }

        // 简单规则：库存周转天数
        double turnoverDays = stock / (sales / 30.0);

        if (turnoverDays < 7) {
            return "多进:库存周转快，需及时补货";
        } else if (turnoverDays > 45) {
            return "少进:库存积压严重，建议减少进货";
        } else {
            return "持平:库存状态正常，保持现有水平";
        }
    }
}