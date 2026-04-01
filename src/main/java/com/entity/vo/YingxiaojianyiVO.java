package com.entity.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.springframework.format.annotation.DateTimeFormat;

import java.io.Serializable;
import java.util.Date;


/**
 * 商品信息
 * 手机端接口返回实体辅助类 
 * （主要作用去除一些不必要的字段）
 * @author 
 * @email 
 * @date 2022-04-13 14:00:29
 */
public class YingxiaojianyiVO implements Serializable {
	private static final long serialVersionUID = 1L;

	/**
	 * 商品编号
	 */

	private String shangpinbianhao;

	/**
	 * 商品名称
	 */

	private String shangpinmingcheng;

	/**
	 * 建议类别
	 */

	private String jianyiLeixing;

	/**
	 * 当前库存
	 */

	private Integer dangqianKucun;

	/**
	 * 销量
	 */

	private Integer xiaoliang;


	/**
	 * 建议理由
	 */

	private String jianyi;


	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}

	/**
	 * 设置：商品编号
	 */
	public void setShangpinbianhao(String shangpinbianhao) {
		this.shangpinbianhao = shangpinbianhao;
	}
	/**
	 * 获取：商品编号
	 */
	public String getShangpinbianhao() {
		return shangpinbianhao;
	}
	/**
	 * 设置：商品名称
	 */
	public void setShangpinmingcheng(String shangpinmingcheng) {
		this.shangpinmingcheng = shangpinmingcheng;
	}
	/**
	 * 获取：商品名称
	 */
	public String getShangpinmingcheng() {
		return shangpinmingcheng;
	}
	/**
	 * 设置：建议类别
	 */
	public void setJianyiLeixing(String jianyiLeixing) {
		this.jianyiLeixing = jianyiLeixing;
	}
	/**
	 * 获取：建议类别
	 */
	public String getJianyiLeixing() {
		return jianyiLeixing;
	}
	/**
	 * 设置：当前库存
	 */
	public void setDangqianKucun(Integer dangqianKucun) {
		this.dangqianKucun = dangqianKucun;
	}
	/**
	 * 获取：当前库存
	 */
	public Integer getDangqianKucun() {
		return dangqianKucun;
	}
	/**
	 * 设置：销量
	 */
	public void setXiaoliang(Integer xiaoliang) {
		this.xiaoliang = xiaoliang;
	}
	/**
	 * 获取：销量
	 */
	public Integer getXiaoliang() {
		return xiaoliang;
	}
	/**
	 * 设置：建议
	 */
	public void setJianyi(String jianyi) {
		this.jianyi = jianyi;
	}
	/**
	 * 获取：建议
	 */
	public String getJianyi() {
		return jianyi;
	}
			
}
