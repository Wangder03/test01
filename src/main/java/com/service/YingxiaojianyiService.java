package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.entity.YingxiaojianyiEntity;
import com.entity.view.YingxiaojianyiView;
import com.entity.vo.YingxiaojianyiVO;
import com.utils.PageUtils;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;


/**
 * 商品信息
 *
 * @author 
 * @email 
 * @date 2022-04-13 14:00:29
 */
public interface YingxiaojianyiService extends IService<YingxiaojianyiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<YingxiaojianyiVO> selectListVO(Wrapper<YingxiaojianyiEntity> wrapper);
   	
   	YingxiaojianyiVO selectVO(@Param("ew") Wrapper<YingxiaojianyiEntity> wrapper);
   	
   	List<YingxiaojianyiView> selectListView(Wrapper<YingxiaojianyiEntity> wrapper);
   	
   	YingxiaojianyiView selectView(@Param("ew") Wrapper<YingxiaojianyiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<YingxiaojianyiEntity> wrapper);

	// 触发智能分析
	String analyzeSalesData();

	// 获取建议统计
	Map<String, Object> getAnalysisStats();
}

