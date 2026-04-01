package com.controller;

import com.annotation.IgnoreAuth;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.entity.YingxiaojianyiEntity;
import com.entity.view.YingxiaojianyiView;
import com.service.DeepSeekService;
import com.service.YingxiaojianyiService;
import com.utils.MPUtil;
import com.utils.PageUtils;
import com.utils.R;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.text.SimpleDateFormat;
import java.util.*;

/**
 * 商品信息
 * 后端接口
 * @author 
 * @email 
 * @date 2022-04-13 14:00:29
 */
@RestController
@RequestMapping("/yingxiaojianyi")
public class YingxiaojianyiController {
    @Autowired
    private YingxiaojianyiService yingxiaojianyiService;

    @Autowired
    private DeepSeekService deepseekService;


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, YingxiaojianyiEntity yingxiaojianyi,
                  HttpServletRequest request) {
        EntityWrapper<YingxiaojianyiEntity> ew = new EntityWrapper<YingxiaojianyiEntity>();
        PageUtils page = yingxiaojianyiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yingxiaojianyi), params), params));

        return R.ok().put("data", page);
    }

    /**
     * 前端列表
     */
    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, YingxiaojianyiEntity yingxiaojianyi,
                  HttpServletRequest request) {
        EntityWrapper<YingxiaojianyiEntity> ew = new EntityWrapper<YingxiaojianyiEntity>();
        PageUtils page = yingxiaojianyiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yingxiaojianyi), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 列表
     */
    @RequestMapping("/lists")
    public R list(YingxiaojianyiEntity yingxiaojianyi) {
        EntityWrapper<YingxiaojianyiEntity> ew = new EntityWrapper<YingxiaojianyiEntity>();
        ew.allEq(MPUtil.allEQMapPre(yingxiaojianyi, "yingxiaojianyi"));
        return R.ok().put("data", yingxiaojianyiService.selectListView(ew));
    }

    /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(YingxiaojianyiEntity yingxiaojianyi) {
        EntityWrapper<YingxiaojianyiEntity> ew = new EntityWrapper<YingxiaojianyiEntity>();
        ew.allEq(MPUtil.allEQMapPre(yingxiaojianyi, "yingxiaojianyi"));
        YingxiaojianyiView yingxiaojianyiView = yingxiaojianyiService.selectView(ew);
        return R.ok("查询商品信息成功").put("data", yingxiaojianyiView);
    }

    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id) {
        YingxiaojianyiEntity yingxiaojianyi = yingxiaojianyiService.selectById(id);
        return R.ok().put("data", yingxiaojianyi);
    }

    /**
     * 前端详情
     */
    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id) {
        YingxiaojianyiEntity yingxiaojianyi = yingxiaojianyiService.selectById(id);
        return R.ok().put("data", yingxiaojianyi);
    }


    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody YingxiaojianyiEntity yingxiaojianyi, HttpServletRequest request) {
        yingxiaojianyi.setId(new Date().getTime() + new Double(Math.floor(Math.random() * 1000)).longValue());
        //ValidatorUtils.validateEntity(yingxiaojianyi);
        yingxiaojianyiService.insert(yingxiaojianyi);
        return R.ok();
    }

    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody YingxiaojianyiEntity yingxiaojianyi, HttpServletRequest request) {
        yingxiaojianyi.setId(new Date().getTime() + new Double(Math.floor(Math.random() * 1000)).longValue());
        //ValidatorUtils.validateEntity(yingxiaojianyi);
        yingxiaojianyiService.insert(yingxiaojianyi);
        return R.ok();
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    public R update(@RequestBody YingxiaojianyiEntity yingxiaojianyi, HttpServletRequest request) {
        //ValidatorUtils.validateEntity(yingxiaojianyi);
        yingxiaojianyiService.updateById(yingxiaojianyi);//全部更新
        return R.ok();
    }


    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids) {
        yingxiaojianyiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    /**
     * 提醒接口
     */
    @RequestMapping("/remind/{columnName}/{type}")
    public R remindCount(@PathVariable("columnName") String columnName, HttpServletRequest request,
                         @PathVariable("type") String type, @RequestParam Map<String, Object> map) {
        map.put("column", columnName);
        map.put("type", type);

        if (type.equals("2")) {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Calendar c = Calendar.getInstance();
            Date remindStartDate = null;
            Date remindEndDate = null;
            if (map.get("remindstart") != null) {
                Integer remindStart = Integer.parseInt(map.get("remindstart").toString());
                c.setTime(new Date());
                c.add(Calendar.DAY_OF_MONTH, remindStart);
                remindStartDate = c.getTime();
                map.put("remindstart", sdf.format(remindStartDate));
            }
            if (map.get("remindend") != null) {
                Integer remindEnd = Integer.parseInt(map.get("remindend").toString());
                c.setTime(new Date());
                c.add(Calendar.DAY_OF_MONTH, remindEnd);
                remindEndDate = c.getTime();
                map.put("remindend", sdf.format(remindEndDate));
            }
        }

        Wrapper<YingxiaojianyiEntity> wrapper = new EntityWrapper<YingxiaojianyiEntity>();
        if (map.get("remindstart") != null) {
            wrapper.ge(columnName, map.get("remindstart"));
        }
        if (map.get("remindend") != null) {
            wrapper.le(columnName, map.get("remindend"));
        }


        int count = yingxiaojianyiService.selectCount(wrapper);
        return R.ok().put("count", count);
    }


    /**
     * 触发智能分析
     */
    @RequestMapping("/analyze")
    public R analyze() {
        try {
            String result = yingxiaojianyiService.analyzeSalesData();
            return R.ok().put("msg", result);
        } catch (Exception e) {
            return R.error("分析失败：" + e.getMessage());
        }
    }

    @GetMapping("/stats")
    public R getStats() {
        Map<String, Object> stats = yingxiaojianyiService.getAnalysisStats();
        return R.ok().put("stats", stats);
    }

    @PostMapping("/reAnalyze/{id}")
    public R reAnalyze(@PathVariable("id") Long id) {
        // 实现单个商品重新分析的逻辑
        return R.ok("重新分析成功");
    }

    /**
     * 单个商品重新分析
     */
    @PostMapping("/reAnalyzeSingle")
    public R reAnalyzeSingle(@RequestBody Map<String, Object> params) {
        try {
            String productName = (String) params.get("productName");
            Integer sales = (Integer) params.get("sales");
            Integer stock = (Integer) params.get("stock");

            // 调用DeepSeek服务获取新建议
            String aiSuggestion = deepseekService.getAISuggestion(productName, sales, stock);
            String suggestionType = deepseekService.extractSuggestionType(aiSuggestion);

            // 更新数据库
            YingxiaojianyiEntity entity = new YingxiaojianyiEntity();
            entity.setShangpinmingcheng(productName);
            entity.setXiaoliang(sales);
            entity.setDangqianKucun(stock);
            entity.setJianyi(aiSuggestion);
            entity.setJianyiLeixing(suggestionType);
            entity.setAddtime(new Date());

            // 这里需要根据商品名称找到对应记录并更新
            EntityWrapper<YingxiaojianyiEntity> ew = new EntityWrapper<>();
            ew.eq("shangpinmingcheng", productName);
            YingxiaojianyiEntity existEntity = yingxiaojianyiService.selectOne(ew);

            if (existEntity != null) {
                entity.setId(existEntity.getId());
                yingxiaojianyiService.updateById(entity);
                return R.ok("重新分析成功");
            } else {
                return R.error("未找到该商品记录");
            }
        } catch (Exception e) {
            return R.error("重新分析失败：" + e.getMessage());
        }
    }
    
    /**
     * 单个商品智能分析（新增时调用，只返回建议不保存）
     */
    @PostMapping("/analyzeSingle")
    public R analyzeSingle(@RequestBody Map<String, Object> params) {
        try {
            String productName = (String) params.get("productName");
            Integer sales = (Integer) params.get("sales");
            Integer stock = (Integer) params.get("stock");

            // 调用DeepSeek服务获取建议
            String aiSuggestion = deepseekService.getAISuggestion(productName, sales, stock);
            String suggestionType = deepseekService.extractSuggestionType(aiSuggestion);

            Map<String, Object> result = new HashMap<>();
            result.put("suggestion", aiSuggestion);
            result.put("suggestionType", suggestionType);
            
            return R.ok().put("data", result);
        } catch (Exception e) {
            return R.error("智能分析失败：" + e.getMessage());
        }
    }
}

