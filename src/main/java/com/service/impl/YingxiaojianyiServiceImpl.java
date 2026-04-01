package com.service.impl;

import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.YingxiaojianyiDao;
import com.entity.ShangpinxinxiEntity;
import com.entity.YingxiaojianyiEntity;
import com.entity.view.YingxiaojianyiView;
import com.entity.vo.YingxiaojianyiVO;
import com.service.DeepSeekService;
import com.service.SalesAnalysisService;
import com.service.ShangpinxinxiService;
import com.service.YingxiaojianyiService;
import com.utils.PageUtils;
import com.utils.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service("yingxiaojianyiService")
public class YingxiaojianyiServiceImpl extends ServiceImpl<YingxiaojianyiDao, YingxiaojianyiEntity> implements YingxiaojianyiService {

	@Override
	public PageUtils queryPage(Map<String, Object> params) {
		// 处理搜索参数
		String shangpinmingcheng = (String) params.get("shangpinmingcheng");
		String jianyiLeixing = (String) params.get("jianyiLeixing");

		// 创建EntityWrapper（2.x版本）
		EntityWrapper<YingxiaojianyiEntity> ew = new EntityWrapper<>();

		if (shangpinmingcheng != null && !shangpinmingcheng.trim().isEmpty()) {
			ew.like("shangpinmingcheng", shangpinmingcheng);
		}

		if (jianyiLeixing != null && !jianyiLeixing.trim().isEmpty()) {
			ew.eq("jianyi_leixing", jianyiLeixing);
		}

		// 排序：create_time降序
		ew.orderBy("create_time", false);

		// 分页查询
		Page<YingxiaojianyiEntity> page = this.selectPage(
				new Query<YingxiaojianyiEntity>(params).getPage(),
				ew
		);
		return new PageUtils(page);
	}

    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<YingxiaojianyiEntity> wrapper) {
		  Page<YingxiaojianyiView> page =new Query<YingxiaojianyiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<YingxiaojianyiVO> selectListVO(Wrapper<YingxiaojianyiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public YingxiaojianyiVO selectVO(Wrapper<YingxiaojianyiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<YingxiaojianyiView> selectListView(Wrapper<YingxiaojianyiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public YingxiaojianyiView selectView(Wrapper<YingxiaojianyiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}

	@Autowired
	private SalesAnalysisService salesAnalysisService;

	@Autowired
	private DeepSeekService deepSeekService;

	@Autowired
	private ShangpinxinxiService shangpinxinxiService;

	@Override
	@Transactional
	public String analyzeSalesData() {
		try {
			// 1. 获取所有商品信息
			List<ShangpinxinxiEntity> allProducts = shangpinxinxiService.selectList(new EntityWrapper<>());
			
			// 2. 获取销量数据
			Map<String, Integer> salesData = salesAnalysisService.getRecent30DaysSales();
			Map<String, Integer> stockData = salesAnalysisService.getCurrentStock();
			Map<String, String> codeMapping = salesAnalysisService.getProductCodeMapping();

//			System.out.println("开始智能分析，共找到" + allProducts.size() + "个商品");

			// 3. 清空旧数据 - 使用delete方法（2.x版本）
			this.delete(new EntityWrapper<YingxiaojianyiEntity>());
//			System.out.println("已清空旧的AI建议数据");

			// 4. 分析每个商品
			int successCount = 0;
			int totalProducts = allProducts.size();
			int currentIndex = 0;

			for (ShangpinxinxiEntity product : allProducts) {
				currentIndex++;
				String productName = product.getShangpinmingcheng();
				String productCode = product.getShangpinbianhao();
				
				// 如果商品信息表中有库存则使用，否则从stockData获取
				Integer stock = product.getShuliang();
				if (stock == null) {
					stock = stockData.getOrDefault(productName, 0);
				}
				
				// 如果没有销量记录则销量为0
				Integer sales = salesData.getOrDefault(productName, 0);

//				System.out.println("正在分析商品 [" + currentIndex + "/" + totalProducts + "]: " + productName + " (销量:" + sales + ", 库存:" + stock + ")");

				// 5. 获取AI建议
				String aiSuggestion = deepSeekService.getAISuggestion(productName, sales, stock);
				String suggestionType = deepSeekService.extractSuggestionType(aiSuggestion);

				// 6. 保存到数据库
				YingxiaojianyiEntity entity = new YingxiaojianyiEntity();
				entity.setId(new Date().getTime() + new Double(Math.floor(Math.random() * 1000)).longValue());
				entity.setShangpinbianhao(productCode);
				entity.setShangpinmingcheng(productName);
				entity.setXiaoliang(sales);
				entity.setDangqianKucun(stock);
				entity.setJianyi(aiSuggestion);
				entity.setJianyiLeixing(suggestionType);
				entity.setAddtime(new Date());

				boolean saveResult = this.insert(entity);

				if (saveResult) {
					successCount++;
//					System.out.println("商品 '" + productName + "' 分析成功，建议: " + suggestionType);
				} else {
//					System.out.println("商品 '" + productName + "' 保存失败");
				}

				// 避免API调用频率过高（每2秒分析一个商品）
				try {
					Thread.sleep(2000);
				} catch (InterruptedException e) {
					Thread.currentThread().interrupt();
//					System.out.println("分析过程被中断");
					break;
				}
			}

			String result = "智能分析完成！共分析" + totalProducts + "个商品，成功生成" + successCount + "条建议。";
			System.out.println(result);

			return result;

		} catch (Exception e) {
			e.printStackTrace();
			return "智能分析失败：" + e.getMessage();
		}
	}

	@Override
	public Map<String, Object> getAnalysisStats() {
		Map<String, Object> stats = new HashMap<>();

		try {
			// 统计各类型数量
			EntityWrapper<YingxiaojianyiEntity> ewMore = new EntityWrapper<>();
			ewMore.eq("jianyi_leixing", "多进");
			long moreCount = this.selectCount(ewMore);

			EntityWrapper<YingxiaojianyiEntity> ewLess = new EntityWrapper<>();
			ewLess.eq("jianyi_leixing", "少进");
			long lessCount = this.selectCount(ewLess);

			EntityWrapper<YingxiaojianyiEntity> ewEqual = new EntityWrapper<>();
			ewEqual.eq("jianyi_leixing", "持平");
			long equalCount = this.selectCount(ewEqual);

			long totalCount = this.selectCount(new EntityWrapper<YingxiaojianyiEntity>());

			stats.put("moreCount", moreCount);
			stats.put("lessCount", lessCount);
			stats.put("equalCount", equalCount);
			stats.put("totalCount", totalCount);
			stats.put("analysisTime", new Date());

//			System.out.println("获取统计信息成功: 多进=" + moreCount + ", 少进=" + lessCount +
//					", 持平=" + equalCount + ", 总计=" + totalCount);

		} catch (Exception e) {
			e.printStackTrace();
			// 设置默认值
			stats.put("moreCount", 0);
			stats.put("lessCount", 0);
			stats.put("equalCount", 0);
			stats.put("totalCount", 0);
			stats.put("analysisTime", new Date());
		}

		return stats;
	}

}
