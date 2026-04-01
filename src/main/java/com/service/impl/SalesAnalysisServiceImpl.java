// SalesAnalysisServiceImpl.java
package com.service.impl;

import com.service.SalesAnalysisService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service("salesAnalysisService")
public class SalesAnalysisServiceImpl implements SalesAnalysisService {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public Map<String, Integer> getRecent30DaysSales() {
        String sql = "SELECT shangpinmingcheng, SUM(dingdanshuliang) as total_sales " +
                "FROM xiaoshoudingdan " +
                "WHERE dingdanshijian >= DATE_SUB(NOW(), INTERVAL 30 DAY) " +
                "AND sfsh = '是' " +
                "GROUP BY shangpinmingcheng";

        Map<String, Integer> salesMap = new HashMap<>();
        jdbcTemplate.query(sql, rs -> {
            salesMap.put(rs.getString("shangpinmingcheng"), rs.getInt("total_sales"));
        });

        return salesMap;
    }

    @Override
    public Map<String, Integer> getCurrentStock() {
        String sql = "SELECT shangpinmingcheng, shuliang FROM shangpinxinxi";

        Map<String, Integer> stockMap = new HashMap<>();
        jdbcTemplate.query(sql, rs -> {
            stockMap.put(rs.getString("shangpinmingcheng"), rs.getInt("shuliang"));
        });

        return stockMap;
    }

    @Override
    public Map<String, String> getProductCodeMapping() {
        String sql = "SELECT shangpinbianhao, shangpinmingcheng FROM shangpinxinxi";

        Map<String, String> codeMap = new HashMap<>();
        jdbcTemplate.query(sql, rs -> {
            codeMap.put(rs.getString("shangpinmingcheng"), rs.getString("shangpinbianhao"));
        });

        return codeMap;
    }
}
