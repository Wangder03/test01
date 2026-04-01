<template>
  <div class="addEdit-block">
    <el-form
        class="detail-form-content"
        ref="ruleForm"
        :model="ruleForm"
        :rules="rules"
        label-width="80px"
        :style="{backgroundColor:addEditForm.addEditBoxColor}"
    >
      <el-row >
        <!-- 商品编号 -->
        <el-col :span="12">
          <el-form-item class="input" v-if="type!='info'" label="商品编号" prop="shangpinbianhao">
            <el-select
                v-model="ruleForm.shangpinbianhao"
                placeholder="请选择商品编号"
                filterable
                clearable
                @change="handleProductChange">
              <el-option
                  v-for="item in productOptions"
                  :key="item.shangpinbianhao"
                  :label="item.shangpinbianhao"
                  :value="item.shangpinbianhao">
                <span style="float: left">{{ item.shangpinbianhao }}</span>
                <span style="float: right; color: #8492a6; font-size: 12px">{{ item.shangpinmingcheng }}</span>
              </el-option>
            </el-select>
          </el-form-item>
          <div v-else>
            <el-form-item class="input" v-if="ruleForm.shangpinbianhao" label="商品编号" prop="shangpinbianhao">
              <el-input v-model="ruleForm.shangpinbianhao"
                        placeholder="商品编号" readonly></el-input>
            </el-form-item>
          </div>
        </el-col>

        <!-- 商品名称 -->
        <el-col :span="12">
          <el-form-item class="input" v-if="type!='info'"  label="商品名称" prop="shangpinmingcheng">
            <el-select
                v-model="ruleForm.shangpinmingcheng"
                placeholder="请选择商品名称"
                filterable
                clearable
                @change="handleProductNameChange">
              <el-option
                  v-for="item in productOptions"
                  :key="item.shangpinmingcheng"
                  :label="item.shangpinmingcheng"
                  :value="item.shangpinmingcheng">
                <span style="float: left">{{ item.shangpinmingcheng }}</span>
                <span style="float: right; color: #8492a6; font-size: 12px">{{ item.shangpinbianhao }}</span>
              </el-option>
            </el-select>
          </el-form-item>
          <div v-else>
            <el-form-item class="input" label="商品名称" prop="shangpinmingcheng">
              <el-input v-model="ruleForm.shangpinmingcheng"
                        placeholder="商品名称" readonly></el-input>
            </el-form-item>
          </div>
        </el-col>

        <!-- 30天销量 -->
        <el-col :span="12">
          <el-form-item class="input" v-if="type!='info'"  label="30天销量" prop="xiaoliang">
            <el-input v-model="ruleForm.xiaoliang"
                      placeholder="30天销量" clearable  :readonly="ro.xiaoliang" type="number">
              <template slot="append">件</template>
            </el-input>
          </el-form-item>
          <div v-else>
            <el-form-item class="input" label="30天销量" prop="xiaoliang">
              <el-input v-model="ruleForm.xiaoliang"
                        placeholder="30天销量" readonly>
                <template slot="append">件</template>
              </el-input>
            </el-form-item>
          </div>
        </el-col>

        <!-- 当前库存 -->
        <el-col :span="12">
          <el-form-item class="input" v-if="type!='info'"  label="当前库存" prop="dangqianKucun">
            <el-input v-model="ruleForm.dangqianKucun"
                      placeholder="当前库存" clearable  :readonly="ro.dangqianKucun" type="number">
              <template slot="append">件</template>
            </el-input>
          </el-form-item>
          <div v-else>
            <el-form-item class="input" label="当前库存" prop="dangqianKucun">
              <el-input v-model="ruleForm.dangqianKucun"
                        placeholder="当前库存" readonly>
                <template slot="append">件</template>
              </el-input>
            </el-form-item>
          </div>
        </el-col>

        <!-- 建议类型（AI自动生成） -->
        <el-col :span="12">
          <el-form-item class="select" v-if="type!='info'" label="建议类型" prop="jianyiLeixing">
            <el-input v-model="ruleForm.jianyiLeixing" placeholder="智能分析后自动生成" readonly>
              <template slot="prepend">
                <el-tag
                    :type="ruleForm.jianyiLeixing === '多进' ? 'success' : ruleForm.jianyiLeixing === '少进' ? 'danger' : 'info'"
                    size="mini">
                  <i v-if="ruleForm.jianyiLeixing === '多进'" class="el-icon-top"></i>
                  <i v-else-if="ruleForm.jianyiLeixing === '少进'" class="el-icon-bottom"></i>
                  <i v-else class="el-icon-sort"></i>
                  {{ ruleForm.jianyiLeixing || '待分析' }}
                </el-tag>
              </template>
            </el-input>
            <div style="font-size: 12px; color: #999; margin-top: 5px;">
              <i class="el-icon-info"></i> 提示：建议类型由智能分析自动生成，手动新增时无需填写
            </div>
          </el-form-item>
          <div v-else>
            <el-form-item class="input" label="建议类型" prop="jianyiLeixing">
              <el-input v-model="ruleForm.jianyiLeixing"
                        placeholder="建议类型" readonly>
                <template slot="prepend">
                  <el-tag
                      :type="ruleForm.jianyiLeixing === '多进' ? 'success' : ruleForm.jianyiLeixing === '少进' ? 'danger' : 'info'"
                      size="mini"
                      style="border: none; background: transparent;">
                    <i v-if="ruleForm.jianyiLeixing === '多进'" class="el-icon-top"></i>
                    <i v-else-if="ruleForm.jianyiLeixing === '少进'" class="el-icon-bottom"></i>
                    <i v-else class="el-icon-sort"></i>
                  </el-tag>
                </template>
              </el-input>
            </el-form-item>
          </div>
        </el-col>

        <!-- 智能分析按钮（仅详情页显示） -->
        <el-col :span="12" v-if="type=='info'">
          <el-form-item label="智能分析" class="ai-analysis">
            <el-button
                type="warning"
                icon="el-icon-cpu"
                size="small"
                @click="reAnalyzeProduct"
                :loading="reAnalyzing">
              重新智能分析
            </el-button>
          </el-form-item>
        </el-col>

        <!-- 库存周转率（计算显示，只读） -->
        <el-col :span="12" v-if="type=='info' && ruleForm.xiaoliang > 0">
          <el-form-item class="input" label="库存周转">
            <el-input :value="calculateTurnover()" readonly>
              <template slot="append">天</template>
            </el-input>
          </el-form-item>
        </el-col>
      </el-row>

      <!-- 建议理由（AI自动生成） -->
      <el-row>
        <el-col :span="24">
          <el-form-item v-if="type!='info'"  label="建议理由" prop="jianyi">
            <el-input
                type="textarea"
                v-model="ruleForm.jianyi"
                :autosize="{ minRows: 3, maxRows: 6 }"
                placeholder="智能分析后自动生成，建议理由..."
                readonly>
            </el-input>
            <div style="font-size: 12px; color: #999; margin-top: 5px;">
              <i class="el-icon-info"></i> 提示：建议理由由智能分析自动生成，手动新增时无需填写
            </div>
          </el-form-item>
          <div v-else>
            <el-form-item v-if="ruleForm.jianyi" label="建议理由" prop="jianyi">
              <el-card class="box-card" shadow="never">
                <div style="padding: 10px; color: #333; line-height: 1.6;">
                  {{ ruleForm.jianyi }}
                </div>
              </el-card>
            </el-form-item>
          </div>
        </el-col>
      </el-row>

      <!-- 分析时间（详情页显示） -->
      <el-row v-if="type=='info' && ruleForm.createTime">
        <el-col :span="12">
          <el-form-item class="input" label="分析时间" prop="createTime">
            <el-input :value="formatTime(ruleForm.createTime)" readonly></el-input>
          </el-form-item>
        </el-col>
      </el-row>

      <!-- 操作按钮 -->
      <el-form-item class="btn">
        <el-button v-if="type!='info'" type="primary" class="btn-success" @click="onSubmit">提交</el-button>
        <el-button v-if="type!='info'" class="btn-close" @click="back()">取消</el-button>
        <el-button v-if="type=='info'" class="btn-close" @click="back()">返回</el-button>
      </el-form-item>
    </el-form>
  </div>
</template>

<script>
// 数字，邮件，手机，url，身份证校验
import { isNumber,isIntNumer,isEmail,isPhone, isMobile,isURL,checkIdCard } from "@/utils/validate";
export default {
  data() {
    let self = this

    return {
      addEditForm: {"btnSaveFontColor":"rgba(0, 0, 0, 1)","selectFontSize":"16px","btnCancelBorderColor":"rgba(188, 188, 188, 1)","inputBorderRadius":"0","inputFontSize":"16px","textareaBgColor":"#fff","btnSaveFontSize":"14px","textareaBorderRadius":"0","uploadBgColor":"#fff","textareaBorderStyle":"solid","btnCancelWidth":"88px","textareaHeight":"120px","dateBgColor":"#fff","btnSaveBorderRadius":"0","uploadLableFontSize":"14px","textareaBorderWidth":"1px","inputLableColor":"rgba(0, 0, 0, 1)","addEditBoxColor":"#fff","dateIconFontSize":"16px","btnSaveBgColor":"rgba(219, 244, 255, 1)","uploadIconFontColor":"rgba(0, 0, 0, 1)","textareaBorderColor":"rgba(112, 112, 112, 1)","btnCancelBgColor":"rgba(241, 241, 241, 1)","selectLableColor":"rgba(0, 0, 0, 1)","btnSaveBorderStyle":"solid","dateBorderWidth":"1px","dateLableFontSize":"14px","dateBorderRadius":"0","btnCancelBorderStyle":"solid","selectLableFontSize":"14px","selectBorderStyle":"solid","selectIconFontColor":"rgba(0, 0, 0, 1)","btnCancelHeight":"44px","inputHeight":"40px","btnCancelFontColor":"rgba(0, 0, 0, 1)","dateBorderColor":"rgba(112, 112, 112, 1)","dateIconFontColor":"rgba(0, 0, 0, 1)","uploadBorderStyle":"solid","dateBorderStyle":"solid","dateLableColor":"rgba(0, 0, 0, 1)","dateFontSize":"16px","inputBorderWidth":"1px","uploadIconFontSize":"28px","selectHeight":"40px","inputFontColor":"rgba(0, 0, 0, 1)","uploadHeight":"148px","textareaLableColor":"rgba(0, 0, 0, 1)","textareaLableFontSize":"14px","btnCancelFontSize":"14px","inputBorderStyle":"solid","btnCancelBorderRadius":"0","inputBgColor":"#fff","inputLableFontSize":"14px","uploadLableColor":"rgba(0, 0, 0, 1)","uploadBorderRadius":"0","btnSaveHeight":"44px","selectBgColor":"#fff","btnSaveWidth":"88px","selectIconFontSize":"16px","dateHeight":"40px","selectBorderColor":"rgba(112, 112, 112, 1)","inputBorderColor":"rgba(112, 112, 112, 1)","uploadBorderColor":"rgba(112, 112, 112, 1)","textareaFontColor":"rgba(0, 0, 0, 1)","selectBorderWidth":"1px","dateFontColor":"#606266","btnCancelBorderWidth":"0 5px 5px","uploadBorderWidth":"1px","textareaFontSize":"16px","selectBorderRadius":"0","selectFontColor":"rgba(0, 0, 0, 1)","btnSaveBorderColor":"rgba(109, 109, 148, 1)","btnSaveBorderWidth":"0 5px 5px"},
      id: '',
      type: '',
      reAnalyzing: false,
      productOptions: [],
      ro:{
        shangpinbianhao: false,
        shangpinmingcheng: false,
        jianyiLeixing: false,
        xiaoliang: false,
        dangqianKucun: false,
        jianyi: false,
      },
      ruleForm: {
        shangpinbianhao: '',
        shangpinmingcheng: '',
        jianyiLeixing: '',
        xiaoliang: '',
        dangqianKucun: '',
        jianyi: '',
      },
      rules: {
        shangpinbianhao: [],
        shangpinmingcheng: [
          { required: true, message: '商品名称不能为空', trigger: 'blur' }
        ],
        xiaoliang: [
          { required: true, message: '30天销量不能为空', trigger: 'blur' },
          { validator: this.validateNumber, trigger: 'blur' }
        ],
        dangqianKucun: [
          { required: true, message: '当前库存不能为空', trigger: 'blur' },
          { validator: this.validateNumber, trigger: 'blur' }
        ],
      }
    };
  },
  props: ["parent"],
  computed: {
    // 计算库存周转天数
    turnoverDays() {
      if (!this.ruleForm.xiaoliang || this.ruleForm.xiaoliang <= 0) {
        return 0;
      }
      return Math.round(this.ruleForm.dangqianKucun / (this.ruleForm.xiaoliang / 30.0) * 10) / 10;
    }
  },
  created() {
    this.addEditStyleChange()
    this.addEditUploadStyleChange()
    this.loadProductOptions()
  },
  methods: {
    // 加载商品列表
    loadProductOptions() {
      this.$http({
        url: "shangpinxinxi/list",
        method: "get",
        params: {
          page: 1,
          limit: 1000
        }
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.productOptions = data.data.list || [];
        }
      });
    },
    
    // 根据商品编号选择商品
    handleProductChange(shangpinbianhao) {
      if (!shangpinbianhao) {
        this.ruleForm.shangpinmingcheng = '';
        this.ruleForm.xiaoliang = '';
        this.ruleForm.dangqianKucun = '';
        return;
      }
      
      const product = this.productOptions.find(item => item.shangpinbianhao === shangpinbianhao);
      if (product) {
        this.ruleForm.shangpinmingcheng = product.shangpinmingcheng;
        this.ruleForm.dangqianKucun = product.shuliang || 0;
        // 查询真实销量
        this.$http({
          url: "shangpinxinxi/getProductSales",
          method: "get",
          params: { productName: product.shangpinmingcheng }
        }).then(({ data }) => {
          if (data && data.code === 0) {
            this.ruleForm.xiaoliang = data.sales || 0;
          } else {
            this.ruleForm.xiaoliang = 0;
          }
        }).catch(() => {
          this.ruleForm.xiaoliang = 0;
        });
      }
    },
    
    // 根据商品名称选择商品
    handleProductNameChange(shangpinmingcheng) {
      if (!shangpinmingcheng) {
        this.ruleForm.shangpinbianhao = '';
        this.ruleForm.xiaoliang = '';
        this.ruleForm.dangqianKucun = '';
        return;
      }
      
      const product = this.productOptions.find(item => item.shangpinmingcheng === shangpinmingcheng);
      if (product) {
        this.ruleForm.shangpinbianhao = product.shangpinbianhao;
        this.ruleForm.dangqianKucun = product.shuliang || 0;
        // 查询真实销量
        this.$http({
          url: "shangpinxinxi/getProductSales",
          method: "get",
          params: { productName: shangpinmingcheng }
        }).then(({ data }) => {
          if (data && data.code === 0) {
            this.ruleForm.xiaoliang = data.sales || 0;
          } else {
            this.ruleForm.xiaoliang = 0;
          }
        }).catch(() => {
          this.ruleForm.xiaoliang = 0;
        });
      }
    },

    // 重新智能分析商品
    reAnalyzeProduct() {
      this.$confirm(`确定要重新分析商品"${this.ruleForm.shangpinmingcheng}"吗？`, '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        this.reAnalyzing = true;

        // 构建请求参数
        const params = {
          productName: this.ruleForm.shangpinmingcheng,
          sales: this.ruleForm.xiaoliang,
          stock: this.ruleForm.dangqianKucun
        };

        this.$http({
          url: "yingxiaojianyi/reAnalyzeSingle",
          method: "post",
          data: params
        }).then(({ data }) => {
          this.reAnalyzing = false;

          if (data && data.code === 0) {
            this.$message({
              type: 'success',
              message: 'AI重新分析成功',
              duration: 1500,
              onClose: () => {
                // 重新加载当前数据
                if (this.id) {
                  this.info(this.id);
                }
                // 通知父组件刷新列表
                if (this.parent) {
                  this.parent.getDataList();
                  this.parent.getStats();
                }
              }
            });
          } else {
            this.$message.error(data.msg || '重新分析失败');
          }
        }).catch(() => {
          this.reAnalyzing = false;
          this.$message.error('重新分析失败，请检查网络连接');
        });
      });
    },

    // 计算库存周转天数
    calculateTurnover() {
      if (!this.ruleForm.xiaoliang || this.ruleForm.xiaoliang <= 0) {
        return '0';
      }
      const days = this.ruleForm.dangqianKucun / (this.ruleForm.xiaoliang / 30.0);
      return days.toFixed(1);
    },

    // 格式化时间
    formatTime(time) {
      if (!time) return '-';
      const date = new Date(time);
      const year = date.getFullYear();
      const month = (date.getMonth() + 1).toString().padStart(2, '0');
      const day = date.getDate().toString().padStart(2, '0');
      const hours = date.getHours().toString().padStart(2, '0');
      const minutes = date.getMinutes().toString().padStart(2, '0');
      const seconds = date.getSeconds().toString().padStart(2, '0');
      return `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;
    },

    // 数字验证
    validateNumber(rule, value, callback) {
      if (!value && value !== 0) {
        callback(new Error('不能为空'));
        return;
      }
      if (!isNumber(value)) {
        callback(new Error('请输入数字'));
        return;
      }
      if (value < 0) {
        callback(new Error('不能为负数'));
        return;
      }
      callback();
    },

    // 下载
    download(file){
      window.open(`${file}`)
    },

    // 初始化
    init(id,type) {
      if (id) {
        this.id = id;
        this.type = type;
      }
      if(this.type=='info'||this.type=='else'){
        this.info(id);
      }else if(this.type=='logistics'){
        this.logistics=false;
        this.info(id);
      }else if(this.type=='cross'){
        var obj = this.$storage.getObj('crossObj');
        for (var o in obj){
          if(o=='shangpinbianhao'){
            this.ruleForm.shangpinbianhao = obj[o];
            this.ro.shangpinbianhao = true;
            continue;
          }
          if(o=='shangpinmingcheng'){
            this.ruleForm.shangpinmingcheng = obj[o];
            this.ro.shangpinmingcheng = true;
            continue;
          }
          if(o=='xiaoliang'){
            this.ruleForm.xiaoliang = obj[o];
            this.ro.xiaoliang = true;
            continue;
          }
          if(o=='dangqianKucun'){
            this.ruleForm.dangqianKucun = obj[o];
            this.ro.dangqianKucun = true;
            continue;
          }
          if(o=='jianyiLeixing'){
            this.ruleForm.jianyiLeixing = obj[o];
            this.ro.jianyiLeixing = true;
            continue;
          }
          if(o=='jianyi'){
            this.ruleForm.jianyi = obj[o];
            this.ro.jianyi = true;
            continue;
          }
        }
      }

      // 获取用户信息
      this.$http({
        url: `${this.$storage.get('sessionTable')}/session`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code === 0) {
          var json = data.data;
        } else {
          this.$message.error(data.msg);
        }
      });
    },

    // 信息获取
    info(id) {
      this.$http({
        url: `yingxiaojianyi/info/${id}`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.ruleForm = data.data;
          // 解决前台上传图片后台不显示的问题
          let reg = new RegExp('../../../upload','g') // g代表全部
          if (this.ruleForm.jianyi) {
            this.ruleForm.jianyi = this.ruleForm.jianyi.replace(reg,'../../../springboots5264/upload');
          }
        } else {
          this.$message.error(data.msg);
        }
      });
    },

    // 提交
    onSubmit() {
      var objcross = this.$storage.getObj('crossObj');

      // 更新跨表属性
      var crossuserid;
      var crossrefid;
      var crossoptnum;
      if(this.type=='cross'){
        var statusColumnName = this.$storage.get('statusColumnName');
        var statusColumnValue = this.$storage.get('statusColumnValue');
        if(statusColumnName!='') {
          var obj = this.$storage.getObj('crossObj');
          if(!statusColumnName.startsWith("[")) {
            for (var o in obj){
              if(o==statusColumnName){
                obj[o] = statusColumnValue;
              }
            }
            var table = this.$storage.get('crossTable');
            this.$http({
              url: `${table}/update`,
              method: "post",
              data: obj
            }).then(({ data }) => {});
          } else {
            crossuserid = this.$storage.get('userid');
            crossrefid = obj['id'];
            crossoptnum = this.$storage.get('statusColumnName');
            crossoptnum = crossoptnum.replace(/\[/,"").replace(/\]/,"");
          }
        }
      }

      this.$refs["ruleForm"].validate(valid => {
        if (valid) {
          if(crossrefid && crossuserid) {
            this.ruleForm.crossuserid = crossuserid;
            this.ruleForm.crossrefid = crossrefid;
            let params = {
              page: 1,
              limit: 10,
              crossuserid: this.ruleForm.crossuserid,
              crossrefid: this.ruleForm.crossrefid,
            }
            this.$http({
              url: "yingxiaojianyi/page",
              method: "get",
              params: params
            }).then(({ data }) => {
              if (data && data.code === 0) {
                if(data.data.total >= crossoptnum) {
                  this.$message.error(this.$storage.get('tips'));
                  return false;
                } else {
                  this.submitData();
                }
              } else {
                this.$message.error('查询失败');
              }
            });
          } else {
            this.submitData();
          }
        }
      });
    },

    // 提交数据
    submitData() {
      // 如果是新增，设置创建时间
      if (!this.ruleForm.id) {
        this.ruleForm.createTime = new Date();
      }

      // 如果是新增，先调用智能分析
      if (!this.ruleForm.id && this.ruleForm.shangpinmingcheng) {
        this.analyzing = true;
        const params = {
          productName: this.ruleForm.shangpinmingcheng,
          sales: this.ruleForm.xiaoliang || 0,
          stock: this.ruleForm.dangqianKucun || 0
        };

        this.$http({
          url: "yingxiaojianyi/analyzeSingle",
          method: "post",
          data: params
        }).then(({ data }) => {
          this.analyzing = false;
          if (data && data.code === 0) {
            // 智能分析成功，使用返回的建议
            this.ruleForm.jianyi = data.data.suggestion || '';
            this.ruleForm.jianyiLeixing = data.data.suggestionType || '持平';
            this.saveData();
          } else {
            this.$message.warning('智能分析失败，将保存原始数据');
            this.saveData();
          }
        }).catch(() => {
          this.analyzing = false;
          this.$message.warning('智能分析失败，将保存原始数据');
          this.saveData();
        });
      } else {
        this.saveData();
      }
    },

    // 保存数据
    saveData() {
      this.$http({
        url: `yingxiaojianyi/${!this.ruleForm.id ? "save" : "update"}`,
        method: "post",
        data: this.ruleForm
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.$message({
            message: "操作成功",
            type: "success",
            duration: 1500,
            onClose: () => {
              this.parent.showFlag = true;
              this.parent.addOrUpdateFlag = false;
              this.parent.search();
              this.parent.contentStyleChange();
              this.parent.getStats();
            }
          });
        } else {
          this.$message.error(data.msg);
        }
      });
    },

    // 获取uuid
    getUUID () {
      return new Date().getTime();
    },

    // 返回
    back() {
      this.parent.showFlag = true;
      this.parent.addOrUpdateFlag = false;
      this.parent.contentStyleChange();
    },

    // 样式相关方法（保持不变）
    addEditStyleChange() {
      this.$nextTick(()=>{
        // input
        document.querySelectorAll('.addEdit-block .input .el-input__inner').forEach(el=>{
          el.style.height = this.addEditForm.inputHeight
          el.style.color = this.addEditForm.inputFontColor
          el.style.fontSize = this.addEditForm.inputFontSize
          el.style.borderWidth = this.addEditForm.inputBorderWidth
          el.style.borderStyle = this.addEditForm.inputBorderStyle
          el.style.borderColor = this.addEditForm.inputBorderColor
          el.style.borderRadius = this.addEditForm.inputBorderRadius
          el.style.backgroundColor = this.addEditForm.inputBgColor
        })
        document.querySelectorAll('.addEdit-block .input .el-form-item__label').forEach(el=>{
          el.style.lineHeight = this.addEditForm.inputHeight
          el.style.color = this.addEditForm.inputLableColor
          el.style.fontSize = this.addEditForm.inputLableFontSize
        })
        // select
        document.querySelectorAll('.addEdit-block .select .el-input__inner').forEach(el=>{
          el.style.height = this.addEditForm.selectHeight
          el.style.color = this.addEditForm.selectFontColor
          el.style.fontSize = this.addEditForm.selectFontSize
          el.style.borderWidth = this.addEditForm.selectBorderWidth
          el.style.borderStyle = this.addEditForm.selectBorderStyle
          el.style.borderColor = this.addEditForm.selectBorderColor
          el.style.borderRadius = this.addEditForm.selectBorderRadius
          el.style.backgroundColor = this.addEditForm.selectBgColor
        })
        document.querySelectorAll('.addEdit-block .select .el-form-item__label').forEach(el=>{
          el.style.lineHeight = this.addEditForm.selectHeight
          el.style.color = this.addEditForm.selectLableColor
          el.style.fontSize = this.addEditForm.selectLableFontSize
        })
        document.querySelectorAll('.addEdit-block .select .el-select__caret').forEach(el=>{
          el.style.color = this.addEditForm.selectIconFontColor
          el.style.fontSize = this.addEditForm.selectIconFontSize
        })
        // textarea
        document.querySelectorAll('.addEdit-block .textarea .el-textarea__inner').forEach(el=>{
          el.style.height = this.addEditForm.textareaHeight
          el.style.color = this.addEditForm.textareaFontColor
          el.style.fontSize = this.addEditForm.textareaFontSize
          el.style.borderWidth = this.addEditForm.textareaBorderWidth
          el.style.borderStyle = this.addEditForm.textareaBorderStyle
          el.style.borderColor = this.addEditForm.textareaBorderColor
          el.style.borderRadius = this.addEditForm.textareaBorderRadius
          el.style.backgroundColor = this.addEditForm.textareaBgColor
        })
        document.querySelectorAll('.addEdit-block .textarea .el-form-item__label').forEach(el=>{
          el.style.color = this.addEditForm.textareaLableColor
          el.style.fontSize = this.addEditForm.textareaLableFontSize
        })
        // 保存
        document.querySelectorAll('.addEdit-block .btn .btn-success').forEach(el=>{
          el.style.width = this.addEditForm.btnSaveWidth
          el.style.height = this.addEditForm.btnSaveHeight
          el.style.color = this.addEditForm.btnSaveFontColor
          el.style.fontSize = this.addEditForm.btnSaveFontSize
          el.style.borderWidth = this.addEditForm.btnSaveBorderWidth
          el.style.borderStyle = this.addEditForm.btnSaveBorderStyle
          el.style.borderColor = this.addEditForm.btnSaveBorderColor
          el.style.borderRadius = this.addEditForm.btnSaveBorderRadius
          el.style.backgroundColor = this.addEditForm.btnSaveBgColor
        })
        // 返回
        document.querySelectorAll('.addEdit-block .btn .btn-close').forEach(el=>{
          el.style.width = this.addEditForm.btnCancelWidth
          el.style.height = this.addEditForm.btnCancelHeight
          el.style.color = this.addEditForm.btnCancelFontColor
          el.style.fontSize = this.addEditForm.btnCancelFontSize
          el.style.borderWidth = this.addEditForm.btnCancelBorderWidth
          el.style.borderStyle = this.addEditForm.btnCancelBorderStyle
          el.style.borderColor = this.addEditForm.btnCancelBorderColor
          el.style.borderRadius = this.addEditForm.btnCancelBorderRadius
          el.style.backgroundColor = this.addEditForm.btnCancelBgColor
        })
      })
    },

    addEditUploadStyleChange() {
      this.$nextTick(()=>{
        document.querySelectorAll('.addEdit-block .upload .el-upload-list--picture-card .el-upload-list__item').forEach(el=>{
          el.style.width = this.addEditForm.uploadHeight
          el.style.height = this.addEditForm.uploadHeight
          el.style.borderWidth = this.addEditForm.uploadBorderWidth
          el.style.borderStyle = this.addEditForm.uploadBorderStyle
          el.style.borderColor = this.addEditForm.uploadBorderColor
          el.style.borderRadius = this.addEditForm.uploadBorderRadius
          el.style.backgroundColor = this.addEditForm.uploadBgColor
        })
      })
    },
  }
};
</script>

<style lang="scss" scoped>
.addEdit-block {
  margin: -10px;
}

.detail-form-content {
  padding: 12px;
  background-color: transparent;
}

.btn .el-button {
  padding: 0;
}

/* 智能分析按钮样式 */
.ai-analysis {
  margin-top: 32px;

  .el-button {
    width: 100%;
    background: linear-gradient(135deg, #ffa726, #fb8c00);
    border: none;
    color: white;
    font-weight: bold;
    transition: all 0.3s;

    &:hover {
      background: linear-gradient(135deg, #fb8c00, #f57c00);
      transform: translateY(-2px);
      box-shadow: 0 4px 8px rgba(251, 140, 0, 0.3);
    }

    &:active {
      transform: translateY(0);
    }
  }
}

/* 建议类型选择器样式 */
.el-select .el-input__inner {
  font-weight: bold;
}

/* 详情页标签样式 */
.el-tag {
  margin-right: 5px;
}

/* 卡片样式 */
.box-card {
  border: 1px solid #ebeef5;
  background-color: #f8f9fa;

  ::v-deep .el-card__body {
    padding: 15px;
  }
}

/* 周转率显示 */
.turnover-info {
  font-size: 14px;
  color: #666;
  margin-top: 5px;

  .good {
    color: #28a745;
  }

  .warning {
    color: #ffa726;
  }

  .danger {
    color: #dc3545;
  }
}
</style>