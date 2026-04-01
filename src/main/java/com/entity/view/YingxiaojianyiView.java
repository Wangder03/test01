package com.entity.view;

import com.baomidou.mybatisplus.annotations.TableName;
import com.entity.YingxiaojianyiEntity;
import org.apache.commons.beanutils.BeanUtils;

import java.io.Serializable;
import java.lang.reflect.InvocationTargetException;


/**
 * 商品信息
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2022-04-13 14:00:29
 */
@TableName("yingxiaojianyi")
public class YingxiaojianyiView extends YingxiaojianyiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public YingxiaojianyiView(){
	}
 
 	public YingxiaojianyiView(YingxiaojianyiEntity yingxiaojianyiEntity){
 	try {
			BeanUtils.copyProperties(this, yingxiaojianyiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}
}
