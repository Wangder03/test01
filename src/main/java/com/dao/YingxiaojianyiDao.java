package com.dao;

import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import com.entity.YingxiaojianyiEntity;
import com.entity.view.YingxiaojianyiView;
import com.entity.vo.YingxiaojianyiVO;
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
public interface YingxiaojianyiDao extends BaseMapper<YingxiaojianyiEntity> {
	
	List<YingxiaojianyiVO> selectListVO(@Param("ew") Wrapper<YingxiaojianyiEntity> wrapper);
	
	YingxiaojianyiVO selectVO(@Param("ew") Wrapper<YingxiaojianyiEntity> wrapper);
	
	List<YingxiaojianyiView> selectListView(@Param("ew") Wrapper<YingxiaojianyiEntity> wrapper);

	List<YingxiaojianyiView> selectListView(Pagination page,@Param("ew") Wrapper<YingxiaojianyiEntity> wrapper);
	
	YingxiaojianyiView selectView(@Param("ew") Wrapper<YingxiaojianyiEntity> wrapper);

	// 统计各类型数量
	Map<String, Integer> countByType();
}
