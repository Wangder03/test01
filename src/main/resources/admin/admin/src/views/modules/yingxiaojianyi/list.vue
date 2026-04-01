<template>
  <div class="main-content">
    <!-- 列表页 -->
    <div v-if="showFlag">
      <el-form :inline="true" :model="searchForm" class="form-content">
        <el-row :gutter="20" class="slt" :style="{justifyContent:contents.searchBoxPosition=='1'?'flex-start':contents.searchBoxPosition=='2'?'center':'flex-end'}">
          <!-- 搜索条件 -->
          <el-form-item :label="contents.inputTitle == 1 ? '商品名称' : ''">
            <el-input v-if="contents.inputIcon == 1 && contents.inputIconPosition == 1" prefix-icon="el-icon-search" v-model="searchForm.shangpinmingcheng" placeholder="商品名称" clearable></el-input>
            <el-input v-if="contents.inputIcon == 1 && contents.inputIconPosition == 2" suffix-icon="el-icon-search" v-model="searchForm.shangpinmingcheng" placeholder="商品名称" clearable></el-input>
            <el-input v-if="contents.inputIcon == 0" v-model="searchForm.shangpinmingcheng" placeholder="商品名称" clearable></el-input>
          </el-form-item>

          <!-- 建议类型筛选 -->
          <el-form-item :label="contents.inputTitle == 1 ? '建议类型' : ''">
            <el-select v-model="searchForm.jianyiLeixing" placeholder="请选择建议类型" clearable style="width: 120px;">
              <el-option label="多进" value="多进"></el-option>
              <el-option label="少进" value="少进"></el-option>
              <el-option label="持平" value="持平"></el-option>
            </el-select>
          </el-form-item>

          <el-form-item>
            <el-button v-if="contents.searchBtnIcon == 1 && contents.searchBtnIconPosition == 1" icon="el-icon-search" type="success" @click="search()">{{ contents.searchBtnFont == 1?'查询':'' }}</el-button>
            <el-button v-if="contents.searchBtnIcon == 1 && contents.searchBtnIconPosition == 2" type="success" @click="search()">{{ contents.searchBtnFont == 1?'查询':'' }}<i class="el-icon-search el-icon--right"/></el-button>
            <el-button v-if="contents.searchBtnIcon == 0" type="success" @click="search()">{{ contents.searchBtnFont == 1?'查询':'' }}</el-button>
          </el-form-item>
        </el-row>

        <!-- 智能分析卡片 -->
        <el-row :gutter="20" style="margin-bottom: 20px;">
          <el-col :span="6">
            <el-card shadow="hover" class="stats-card" style="background: linear-gradient(135deg, #28a745, #20c997); border: none;">
              <div style="color: white; text-align: center;">
                <div style="font-size: 24px;font-weight: bold; margin-bottom: 5px;">
                  <i class="el-icon-top"></i> {{stats.moreCount || 0}}
                </div>
                <div>建议多进</div>
              </div>
            </el-card>
          </el-col>
          <el-col :span="6">
            <el-card shadow="hover" class="stats-card" style="background: linear-gradient(135deg, #dc3545, #e83e8c); border: none;">
              <div style="color: white; text-align: center;">
                <div style="font-size: 24px;font-weight: bold; margin-bottom: 5px;">
                  <i class="el-icon-bottom"></i> {{stats.lessCount || 0}}
                </div>
                <div>建议少进</div>
              </div>
            </el-card>
          </el-col>
          <el-col :span="6">
            <el-card shadow="hover" class="stats-card" style="background: linear-gradient(135deg, #6c757d, #adb5bd); border: none;">
              <div style="color: white; text-align: center;">
                <div style="font-size: 24px;font-weight: bold; margin-bottom: 5px;">
                  <i class="el-icon-sort"></i> {{stats.equalCount || 0}}
                </div>
                <div>建议持平</div>
              </div>
            </el-card>
          </el-col>
          <el-col :span="6">
            <el-card shadow="hover" class="stats-card" style="background: linear-gradient(135deg, #007bff, #6f42c1); border: none;">
              <div style="color: white; text-align: center;">
                <div style="font-size: 24px;font-weight: bold; margin-bottom: 5px;">
                  <i class="el-icon-data-analysis"></i> {{stats.totalCount || 0}}
                </div>
                <div>总分析数</div>
              </div>
            </el-card>
          </el-col>
        </el-row>

        <!-- 操作按钮 -->
        <el-row class="ad" :style="{justifyContent:contents.btnAdAllBoxPosition=='1'?'flex-start':contents.btnAdAllBoxPosition=='2'?'center':'flex-end'}">
          <el-form-item>
            <!-- 智能分析按钮 -->
            <el-button
                v-if="isAuth('yingxiaojianyi','智能分析') && contents.btnAdAllIcon == 1 && contents.btnAdAllIconPosition == 1"
                type="warning"
                icon="el-icon-cpu"
                @click="triggerAIAnaysis()"
                :loading="analyzing"
            >{{ contents.btnAdAllFont == 1?'智能分析':'' }}</el-button>
            <el-button
                v-if="isAuth('yingxiaojianyi','智能分析') && contents.btnAdAllIcon == 1 && contents.btnAdAllIconPosition == 2"
                type="warning"
                @click="triggerAIAnaysis()"
                :loading="analyzing"
            >{{ contents.btnAdAllFont == 1?'智能分析':'' }}<i class="el-icon-cpu el-icon--right" /></el-button>
            <el-button
                v-if="isAuth('yingxiaojianyi','智能分析') && contents.btnAdAllIcon == 0"
                type="warning"
                @click="triggerAIAnaysis()"
                :loading="analyzing"
            >{{ contents.btnAdAllFont == 1?'智能分析':'' }}</el-button>

            <!-- 新增按钮 -->
            <el-button
                v-if="isAuth('yingxiaojianyi','新增') && contents.btnAdAllIcon == 1 && contents.btnAdAllIconPosition == 1"
                type="success"
                icon="el-icon-plus"
                @click="addOrUpdateHandler()"
            >{{ contents.btnAdAllFont == 1?'新增':'' }}</el-button>
            <el-button
                v-if="isAuth('yingxiaojianyi','新增') && contents.btnAdAllIcon == 1 && contents.btnAdAllIconPosition == 2"
                type="success"
                @click="addOrUpdateHandler()"
            >{{ contents.btnAdAllFont == 1?'新增':'' }}<i class="el-icon-plus el-icon--right" /></el-button>
            <el-button
                v-if="isAuth('yingxiaojianyi','新增') && contents.btnAdAllIcon == 0"
                type="success"
                @click="addOrUpdateHandler()"
            >{{ contents.btnAdAllFont == 1?'新增':'' }}</el-button>

            <!-- 删除按钮 -->
            <el-button
                v-if="isAuth('yingxiaojianyi','删除') && contents.btnAdAllIcon == 1 && contents.btnAdAllIconPosition == 1 && contents.tableSelection"
                :disabled="dataListSelections.length <= 0"
                type="danger"
                icon="el-icon-delete"
                @click="deleteHandler()"
            >{{ contents.btnAdAllFont == 1?'删除':'' }}</el-button>
            <el-button
                v-if="isAuth('yingxiaojianyi','删除') && contents.btnAdAllIcon == 1 && contents.btnAdAllIconPosition == 2 && contents.tableSelection"
                :disabled="dataListSelections.length <= 0"
                type="danger"
                @click="deleteHandler()"
            >{{ contents.btnAdAllFont == 1?'删除':'' }}<i class="el-icon-delete el-icon--right" /></el-button>
            <el-button
                v-if="isAuth('yingxiaojianyi','删除') && contents.btnAdAllIcon == 0 && contents.tableSelection"
                :disabled="dataListSelections.length <= 0"
                type="danger"
                @click="deleteHandler()"
            >{{ contents.btnAdAllFont == 1?'删除':'' }}</el-button>
          </el-form-item>
        </el-row>
      </el-form>

      <!-- 数据表格 -->
      <div class="table-content">
        <!-- 空数据提示 -->
        <div v-if="dataList.length === 0 && !dataListLoading" style="text-align: center; padding: 50px;">
          <i class="el-icon-cpu" style="font-size: 60px; color: #909399;"></i>
          <p style="color: #909399; margin-top: 20px;">暂无智能分析数据，点击"智能分析"按钮开始分析</p>
          <el-button v-if="isAuth('yingxiaojianyi','智能分析')" type="primary" @click="triggerAIAnaysis()" style="margin-top: 20px;">
            <i class="el-icon-cpu"></i> 开始智能分析
          </el-button>
        </div>

        <el-table v-else class="tables" :size="contents.tableSize" :show-header="contents.tableShowHeader"
                  :header-row-style="headerRowStyle" :header-cell-style="headerCellStyle"
                  :border="contents.tableBorder"
                  :fit="contents.tableFit"
                  :stripe="contents.tableStripe"
                  :style="{width: '100%',fontSize:contents.tableContentFontSize,color:contents.tableContentFontColor}"
                  v-if="isAuth('yingxiaojianyi','查看')"
                  :data="dataList"
                  v-loading="dataListLoading"
                  @selection-change="selectionChangeHandler">
          <el-table-column v-if="contents.tableSelection"
                           type="selection"
                           :header-align="contents.tableAlign"
                           align="center"
                           width="50">
          </el-table-column>
          <el-table-column label="索引" :align="contents.tableAlign" v-if="contents.tableIndex" type="index" width="50" />

          <el-table-column :sortable="contents.tableSortable" :align="contents.tableAlign"
                           prop="shangpinbianhao"
                           :header-align="contents.tableAlign"
                           label="商品编号">
            <template slot-scope="scope">
              <span>{{scope.row.shangpinbianhao || '-'}}</span>
            </template>
          </el-table-column>

          <el-table-column :sortable="contents.tableSortable" :align="contents.tableAlign"
                           prop="shangpinmingcheng"
                           :header-align="contents.tableAlign"
                           label="商品名称">
            <template slot-scope="scope">
              <span>{{scope.row.shangpinmingcheng}}</span>
            </template>
          </el-table-column>

          <el-table-column :sortable="contents.tableSortable" :align="contents.tableAlign"
                           prop="xiaoliang"
                           :header-align="contents.tableAlign"
                           label="30天销量">
            <template slot-scope="scope">
              <el-tag :type="scope.row.xiaoliang > 100 ? 'success' : 'info'" size="small">
                {{scope.row.xiaoliang || 0}}件
              </el-tag>
            </template>
          </el-table-column>

          <el-table-column :sortable="contents.tableSortable" :align="contents.tableAlign"
                           prop="dangqianKucun"
                           :header-align="contents.tableAlign"
                           label="当前库存">
            <template slot-scope="scope">
              <el-tag :type="scope.row.dangqianKucun < 10 ? 'danger' : scope.row.dangqianKucun > 100 ? 'warning' : 'success'" size="small">
                {{scope.row.dangqianKucun || 0}}件
              </el-tag>
            </template>
          </el-table-column>

          <el-table-column :sortable="contents.tableSortable" :align="contents.tableAlign"
                           prop="jianyiLeixing"
                           :header-align="contents.tableAlign"
                           label="建议">
            <template slot-scope="scope">
              <el-tag
                  :type="scope.row.jianyiLeixing === '多进' ? 'success' : scope.row.jianyiLeixing === '少进' ? 'danger' : 'info'"
                  size="medium"
                  effect="dark">
                <i v-if="scope.row.jianyiLeixing === '多进'" class="el-icon-top"></i>
                <i v-else-if="scope.row.jianyiLeixing === '少进'" class="el-icon-bottom"></i>
                <i v-else class="el-icon-sort"></i>
                {{scope.row.jianyiLeixing || '持平'}}
              </el-tag>
            </template>
          </el-table-column>

          <el-table-column :sortable="contents.tableSortable" :align="contents.tableAlign"
                           prop="jianyi"
                           :header-align="contents.tableAlign"
                           label="建议理由">
            <template slot-scope="scope">
              <span>{{scope.row.jianyi || '暂无详细建议'}}</span>
            </template>
          </el-table-column>


          <el-table-column width="150" :align="contents.tableAlign"
                           :header-align="contents.tableAlign"
                           label="操作">
            <template slot-scope="scope">
              <!-- 重新分析 -->
              <el-button v-if="isAuth('yingxiaojianyi','重新分析') && contents.tableBtnIcon == 1 && contents.tableBtnIconPosition == 1" type="warning" icon="el-icon-refresh" size="mini" @click="reAnalyze(scope.row)">{{ contents.tableBtnFont == 1?'重新分析':'' }}</el-button>
              <el-button v-if="isAuth('yingxiaojianyi','重新分析') && contents.tableBtnIcon == 1 && contents.tableBtnIconPosition == 2" type="warning" size="mini" @click="reAnalyze(scope.row)">{{ contents.tableBtnFont == 1?'重新分析':'' }}<i class="el-icon-refresh el-icon--right" /></el-button>
              <el-button v-if="isAuth('yingxiaojianyi','重新分析') && contents.tableBtnIcon == 0" type="warning" size="mini" @click="reAnalyze(scope.row)">{{ contents.tableBtnFont == 1?'重新分析':'' }}</el-button>

              <!-- 删除按钮 -->
              <el-button v-if="isAuth('yingxiaojianyi','删除') && contents.tableBtnIcon == 1 && contents.tableBtnIconPosition == 1" type="danger" icon="el-icon-delete" size="mini" @click="deleteHandler(scope.row.id)">{{ contents.tableBtnFont == 1?'删除':'' }}</el-button>
              <el-button v-if="isAuth('yingxiaojianyi','删除') && contents.tableBtnIcon == 1 && contents.tableBtnIconPosition == 2" type="danger" size="mini" @click="deleteHandler(scope.row.id)">{{ contents.tableBtnFont == 1?'删除':'' }}<i class="el-icon-delete el-icon--right" /></el-button>
              <el-button v-if="isAuth('yingxiaojianyi','删除') && contents.tableBtnIcon == 0" type="danger" size="mini" @click="deleteHandler(scope.row.id)">{{ contents.tableBtnFont == 1?'删除':'' }}</el-button>
            </template>
          </el-table-column>
        </el-table>

        <!-- 分页 -->
        <el-pagination
            clsss="pages"
            :layout="layouts"
            @size-change="sizeChangeHandle"
            @current-change="currentChangeHandle"
            :current-page="pageIndex"
            :page-sizes="[10, 20, 50, 100]"
            :page-size="Number(contents.pageEachNum)"
            :total="totalPage"
            :small="contents.pageStyle"
            class="pagination-content"
            :background="contents.pageBtnBG"
            :style="{textAlign:contents.pagePosition==1?'left':contents.pagePosition==2?'center':'right'}"
            v-if="dataList.length > 0"
        ></el-pagination>
      </div>
    </div>

    <!-- 添加/修改页面 -->
    <add-or-update v-if="addOrUpdateFlag" :parent="this" ref="addOrUpdate"></add-or-update>

  </div>
</template>

<script>
import axios from 'axios'
import AddOrUpdate from "./add-or-update";
import caigouxinxiCrossAddOrUpdate from "../caigouxinxi/add-or-update";
import rukuxinxiCrossAddOrUpdate from "../rukuxinxi/add-or-update";
import chukuxinxiCrossAddOrUpdate from "../chukuxinxi/add-or-update";

export default {
  data() {
    return {
      shangpinleibieOptions: [],
      searchForm: {
        key: "",
        shangpinmingcheng: "",
        jianyiLeixing: ""
      },
      form:{},
      dataList: [],
      pageIndex: 1,
      pageSize: 10,
      totalPage: 0,
      dataListLoading: false,
      dataListSelections: [],
      showFlag: true,
      sfshVisiable: false,
      shForm: {},
      chartVisiable: false,
      addOrUpdateFlag:false,
      caigouxinxiCrossAddOrUpdateFlag: false,
      rukuxinxiCrossAddOrUpdateFlag: false,
      chukuxinxiCrossAddOrUpdateFlag: false,
      stats: {
        moreCount: 0,
        lessCount: 0,
        equalCount: 0,
        totalCount: 0
      },
      analyzing: false,
      contents:{
        "searchBtnFontColor":"rgba(0, 0, 0, 1)",
        "pagePosition":"1",
        "inputFontSize":"14px",
        "inputBorderRadius":"0",
        "tableBtnDelFontColor":"rgba(0, 0, 0, 1)",
        "tableBtnIconPosition":"1",
        "searchBtnHeight":"40px",
        "tableBgColor":"rgba(255, 255, 255, 1)",
        "inputIconColor":"#C0C4CC",
        "searchBtnBorderRadius":"0",
        "tableStripe":true,
        "btnAdAllWarnFontColor":"rgba(0, 0, 0, 1)",
        "tableBtnDelBgColor":"rgba(219, 244, 255, 1)",
        "searchBtnIcon":"1",
        "tableSize":"medium",
        "searchBtnBorderStyle":"solid",
        "text":{
          "padding":"0",
          "boxShadow":"0 0 0px rgba(0,0,0,.1)",
          "margin":"15% auto 0",
          "borderColor":"rgba(0,0,0,.3)",
          "backgroundColor":"rgba(247, 247, 247, 0)",
          "color":"#333",
          "borderRadius":"6px",
          "borderWidth":"0",
          "width":"100%",
          "lineHeight":"64px",
          "fontSize":"60px",
          "borderStyle":"solid"
        },
        "tableSelection":true,
        "searchBtnBorderWidth":"0 5px 5px",
        "tableContentFontSize":"16px",
        "searchBtnBgColor":"rgba(219, 244, 255, 1)",
        "inputTitleSize":"14px",
        "btnAdAllBorderColor":"rgba(109, 109, 148, 1)",
        "pageJumper":true,
        "btnAdAllIconPosition":"1",
        "searchBoxPosition":"1",
        "tableBtnDetailFontColor":"rgba(0, 0, 0, 1)",
        "tableBtnHeight":"40px",
        "pagePager":true,
        "searchBtnBorderColor":"rgba(109, 109, 148, 1)",
        "tableHeaderFontColor":"rgba(0, 0, 0, 1)",
        "inputTitle":"0",
        "tableBtnBorderRadius":"0",
        "btnAdAllFont":"1",
        "btnAdAllDelFontColor":"rgba(0, 0, 0, 1)",
        "tableBtnIcon":"1",
        "btnAdAllHeight":"40px",
        "btnAdAllWarnBgColor":"rgba(219, 244, 255, 1)",
        "btnAdAllBorderWidth":"0 5px 5px",
        "tableStripeFontColor":"rgba(0, 0, 0, 1)",
        "tableBtnBorderStyle":"solid",
        "inputHeight":"40px",
        "btnAdAllBorderRadius":"0",
        "btnAdAllDelBgColor":"rgba(219, 244, 255, 1)",
        "pagePrevNext":true,
        "btnAdAllAddBgColor":"rgba(219, 244, 255, 1)",
        "searchBtnFont":"1",
        "tableIndex":true,
        "btnAdAllIcon":"1",
        "tableSortable":true,
        "pageSizes":true,
        "tableFit":true,
        "pageBtnBG":true,
        "searchBtnFontSize":"14px",
        "tableBtnEditBgColor":"rgba(219, 244, 255, 1)",
        "box":{
          "padding":"10px 20px",
          "boxShadow":"0 0 6px rgba(0,0,0,0)",
          "flag":"1",
          "backgroundImage":"http://codegen.caihongy.cn/20220122/f85a42d8e1c7446fb278f088d62f7940.png",
          "background":"#fff"
        },
        "inputBorderWidth":"1px",
        "inputFontPosition":"1",
        "inputFontColor":"#333",
        "pageEachNum":10,
        "tableHeaderBgColor":"rgba(219, 244, 255, 1)",
        "inputTitleColor":"#333",
        "btnAdAllBoxPosition":"1",
        "tableBtnDetailBgColor":"rgba(219, 244, 255, 1)",
        "inputIcon":"0",
        "searchBtnIconPosition":"1",
        "btnAdAllFontSize":"14px",
        "inputBorderStyle":"solid",
        "tableHoverFontColor":"#333",
        "inputBgColor":"#fff",
        "pageStyle":false,
        "pageTotal":true,
        "btnAdAllAddFontColor":"rgba(0, 0, 0, 1)",
        "tableBtnFont":"1",
        "tableContentFontColor":"rgba(0, 0, 0, 1)",
        "inputBorderColor":"rgba(112, 112, 112, 1)",
        "tableShowHeader":true,
        "tableHoverBgColor":"#f5f5f5",
        "tableBtnFontSize":"14px",
        "tableBtnBorderColor":"rgba(109, 109, 148, 1)",
        "inputIconPosition":"1",
        "tableBorder":true,
        "btnAdAllBorderStyle":"solid",
        "tableBtnBorderWidth":"0 5px 5px",
        "tableStripeBgColor":"rgba(219, 244, 255, 1)",
        "tableBtnEditFontColor":"rgba(0, 0, 0, 1)",
        "tableAlign":"center"
      },
      layouts: '',
    };
  },
  created() {
    this.init();
    this.getDataList();
    this.getStats();
    this.contentStyleChange()
  },
  mounted() {

  },
  filters: {
    htmlfilter: function (val) {
      return val.replace(/<[^>]*>/g).replace(/undefined/g,'');
    }
  },
  components: {
    AddOrUpdate,
    caigouxinxiCrossAddOrUpdate,
    rukuxinxiCrossAddOrUpdate,
    chukuxinxiCrossAddOrUpdate,
  },
  methods: {
    // 初始化
    init() {
      this.$http({
        url: `option/shangpinleibie/shangpinleibie`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.shangpinleibieOptions = data.data;
        } else {
          this.$message.error(data.msg);
        }
      });
    },

    // 获取统计信息
    getStats() {
      this.$http({
        url: "yingxiaojianyi/stats",
        method: "get"
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.stats = data.stats;
        }
      }).catch(() => {
        // 如果失败，使用默认值
      });
    },

    // 触发智能分析
    triggerAIAnaysis() {
      this.$confirm('确定要执行智能分析吗？这将调用DeepSeek API分析所有商品的销售数据，可能需要几分钟时间。', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        this.analyzing = true;

        this.$http({
          url: "yingxiaojianyi/analyze",
          method: "post"
        }).then(({ data }) => {
          this.analyzing = false;

          if (data && data.code === 0) {
            this.$message({
              type: 'success',
              message: data.msg,
              duration: 3000
            });
            // 刷新数据
            this.getDataList();
            this.getStats();
          } else {
            this.$message.error(data.msg);
          }
        }).catch(() => {
          this.analyzing = false;
          this.$message.error('分析失败，请检查网络连接或API配置');
        });
      });
    },

    // 重新分析单个商品
    reAnalyze(row) {
      this.$confirm(`确定要重新分析商品"${row.shangpinmingcheng}"吗？`, '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        this.$http({
          url: "yingxiaojianyi/reAnalyze/" + row.id,
          method: "post"
        }).then(({ data }) => {
          if (data && data.code === 0) {
            this.$message({
              type: 'success',
              message: '重新分析成功',
              duration: 1500,
              onClose: () => {
                this.getDataList();
                this.getStats();
              }
            });
          } else {
            this.$message.error(data.msg);
          }
        });
      });
    },

    // 查看商品详情
    viewProductDetail(productCode) {
      if (productCode) {
        this.$router.push(`/modules/shangpinxinxi/list?bianhao=${productCode}`);
      } else {
        this.$message.warning('该商品暂无详细信息');
      }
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
      return `${year}-${month}-${day} ${hours}:${minutes}`;
    },

    // 原有的方法（保持原样）
    contentStyleChange() {
      this.contentSearchStyleChange()
      this.contentBtnAdAllStyleChange()
      this.contentSearchBtnStyleChange()
      this.contentTableBtnStyleChange()
      this.contentPageStyleChange()
    },
    contentSearchStyleChange() {
      this.$nextTick(()=>{
        document.querySelectorAll('.form-content .slt .el-input__inner').forEach(el=>{
          let textAlign = 'left'
          if(this.contents.inputFontPosition == 2) textAlign = 'center'
          if(this.contents.inputFontPosition == 3) textAlign = 'right'
          el.style.textAlign = textAlign
          el.style.height = this.contents.inputHeight
          el.style.lineHeight = this.contents.inputHeight
          el.style.color = this.contents.inputFontColor
          el.style.fontSize = this.contents.inputFontSize
          el.style.borderWidth = this.contents.inputBorderWidth
          el.style.borderStyle = this.contents.inputBorderStyle
          el.style.borderColor = this.contents.inputBorderColor
          el.style.borderRadius = this.contents.inputBorderRadius
          el.style.backgroundColor = this.contents.inputBgColor
        })
        if(this.contents.inputTitle) {
          document.querySelectorAll('.form-content .slt .el-form-item__label').forEach(el=>{
            el.style.color = this.contents.inputTitleColor
            el.style.fontSize = this.contents.inputTitleSize
            el.style.lineHeight = this.contents.inputHeight
          })
        }
        setTimeout(()=>{
          document.querySelectorAll('.form-content .slt .el-input__prefix').forEach(el=>{
            el.style.color = this.contents.inputIconColor
            el.style.lineHeight = this.contents.inputHeight
          })
          document.querySelectorAll('.form-content .slt .el-input__suffix').forEach(el=>{
            el.style.color = this.contents.inputIconColor
            el.style.lineHeight = this.contents.inputHeight
          })
          document.querySelectorAll('.form-content .slt .el-input__icon').forEach(el=>{
            el.style.lineHeight = this.contents.inputHeight
          })
        },10)

      })
    },

    // 搜索按钮样式
    contentSearchBtnStyleChange() {
      this.$nextTick(()=>{
        document.querySelectorAll('.form-content .slt .el-button--success').forEach(el=>{
          el.style.height = this.contents.searchBtnHeight
          el.style.color = this.contents.searchBtnFontColor
          el.style.fontSize = this.contents.searchBtnFontSize
          el.style.borderWidth = this.contents.searchBtnBorderWidth
          el.style.borderStyle = this.contents.searchBtnBorderStyle
          el.style.borderColor = this.contents.searchBtnBorderColor
          el.style.borderRadius = this.contents.searchBtnBorderRadius
          el.style.backgroundColor = this.contents.searchBtnBgColor
        })
      })
    },

    // 新增、批量删除按钮样式
    contentBtnAdAllStyleChange() {
      this.$nextTick(()=>{
        document.querySelectorAll('.form-content .ad .el-button--warning').forEach(el=>{
          el.style.height = this.contents.btnAdAllHeight
          el.style.color = this.contents.btnAdAllWarnFontColor
          el.style.fontSize = this.contents.btnAdAllFontSize
          el.style.borderWidth = this.contents.btnAdAllBorderWidth
          el.style.borderStyle = this.contents.btnAdAllBorderStyle
          el.style.borderColor = this.contents.btnAdAllBorderColor
          el.style.borderRadius = this.contents.btnAdAllBorderRadius
          el.style.backgroundColor = this.contents.btnAdAllWarnBgColor
        })
        document.querySelectorAll('.form-content .ad .el-button--success').forEach(el=>{
          el.style.height = this.contents.btnAdAllHeight
          el.style.color = this.contents.btnAdAllAddFontColor
          el.style.fontSize = this.contents.btnAdAllFontSize
          el.style.borderWidth = this.contents.btnAdAllBorderWidth
          el.style.borderStyle = this.contents.btnAdAllBorderStyle
          el.style.borderColor = this.contents.btnAdAllBorderColor
          el.style.borderRadius = this.contents.btnAdAllBorderRadius
          el.style.backgroundColor = this.contents.btnAdAllAddBgColor
        })
        document.querySelectorAll('.form-content .ad .el-button--danger').forEach(el=>{
          el.style.height = this.contents.btnAdAllHeight
          el.style.color = this.contents.btnAdAllDelFontColor
          el.style.fontSize = this.contents.btnAdAllFontSize
          el.style.borderWidth = this.contents.btnAdAllBorderWidth
          el.style.borderStyle = this.contents.btnAdAllBorderStyle
          el.style.borderColor = this.contents.btnAdAllBorderColor
          el.style.borderRadius = this.contents.btnAdAllBorderRadius
          el.style.backgroundColor = this.contents.btnAdAllDelBgColor
        })
      })
    },

    // 表格样式
    headerRowStyle({ row, rowIndex}){
      return {color: this.contents.tableHeaderFontColor}
    },
    headerCellStyle({ row, rowIndex}){
      return {backgroundColor: this.contents.tableHeaderBgColor}
    },

    // 分页样式
    contentPageStyleChange(){
      let arr = []
      if(this.contents.pageTotal) arr.push('total')
      if(this.contents.pageSizes) arr.push('sizes')
      if(this.contents.pagePrevNext){
        arr.push('prev')
        if(this.contents.pagePager) arr.push('pager')
        arr.push('next')
      }
      if(this.contents.pageJumper) arr.push('jumper')
      this.layouts = arr.join()
      this.contents.pageEachNum = 10
    },

    // 交叉页面方法
    caigouxinxiCrossAddOrUpdateHandler(row,type,crossOptAudit,statusColumnName,tips,statusColumnValue){
      this.showFlag = false;
      this.addOrUpdateFlag = false;
      this.caigouxinxiCrossAddOrUpdateFlag = true;
      this.$storage.set('crossObj',row);
      this.$storage.set('crossTable','yingxiaojianyi');
      this.$storage.set('statusColumnName',statusColumnName);
      this.$storage.set('statusColumnValue',statusColumnValue);
      this.$storage.set('tips',tips);
      if(statusColumnName!=''&&!statusColumnName.startsWith("[")) {
        var obj = this.$storage.getObj('crossObj');
        for (var o in obj){
          if(o==statusColumnName && obj[o]==statusColumnValue){
            this.$message({
              message: tips,
              type: "success",
              duration: 1500,
              onClose: () => {
                this.getDataList();
              }
            });
            this.showFlag = true;
            this.caigouxinxiCrossAddOrUpdateFlag = false;
            return;
          }
        }
      }
      this.$nextTick(() => {
        this.$refs.caigouxinxiCrossaddOrUpdate.init(row.id,type);
      });
    },

    rukuxinxiCrossAddOrUpdateHandler(row,type,crossOptAudit,statusColumnName,tips,statusColumnValue){
      this.showFlag = false;
      this.addOrUpdateFlag = false;
      this.rukuxinxiCrossAddOrUpdateFlag = true;
      this.$storage.set('crossObj',row);
      this.$storage.set('crossTable','yingxiaojianyi');
      this.$storage.set('statusColumnName',statusColumnName);
      this.$storage.set('statusColumnValue',statusColumnValue);
      this.$storage.set('tips',tips);
      if(statusColumnName!=''&&!statusColumnName.startsWith("[")) {
        var obj = this.$storage.getObj('crossObj');
        for (var o in obj){
          if(o==statusColumnName && obj[o]==statusColumnValue){
            this.$message({
              message: tips,
              type: "success",
              duration: 1500,
              onClose: () => {
                this.getDataList();
              }
            });
            this.showFlag = true;
            this.rukuxinxiCrossAddOrUpdateFlag = false;
            return;
          }
        }
      }
      this.$nextTick(() => {
        this.$refs.rukuxinxiCrossaddOrUpdate.init(row.id,type);
      });
    },

    chukuxinxiCrossAddOrUpdateHandler(row,type,crossOptAudit,statusColumnName,tips,statusColumnValue){
      this.showFlag = false;
      this.addOrUpdateFlag = false;
      this.chukuxinxiCrossAddOrUpdateFlag = true;
      this.$storage.set('crossObj',row);
      this.$storage.set('crossTable','yingxiaojianyi');
      this.$storage.set('statusColumnName',statusColumnName);
      this.$storage.set('statusColumnValue',statusColumnValue);
      this.$storage.set('tips',tips);
      if(statusColumnName!=''&&!statusColumnName.startsWith("[")) {
        var obj = this.$storage.getObj('crossObj');
        for (var o in obj){
          if(o==statusColumnName && obj[o]==statusColumnValue){
            this.$message({
              message: tips,
              type: "success",
              duration: 1500,
              onClose: () => {
                this.getDataList();
              }
            });
            this.showFlag = true;
            this.chukuxinxiCrossAddOrUpdateFlag = false;
            return;
          }
        }
      }
      this.$nextTick(() => {
        this.$refs.chukuxinxiCrossaddOrUpdate.init(row.id,type);
      });
    },

    // 搜索
    search() {
      this.pageIndex = 1;
      this.getDataList();
    },

    // 获取数据列表
    getDataList() {
      this.dataListLoading = true;
      let params = {
        page: this.pageIndex,
        limit: this.pageSize,
        sort: 'id',
      }
      if(this.searchForm.shangpinmingcheng!='' && this.searchForm.shangpinmingcheng!=undefined){
        params['shangpinmingcheng'] = '%' + this.searchForm.shangpinmingcheng + '%'
      }
      if(this.searchForm.jianyiLeixing!='' && this.searchForm.jianyiLeixing!=undefined){
        params['jianyiLeixing'] = this.searchForm.jianyiLeixing
      }

      this.$http({
        url: "yingxiaojianyi/page",
        method: "get",
        params: params
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.dataList = data.data.list;
          this.totalPage = data.data.total;
        } else {
          this.dataList = [];
          this.totalPage = 0;
        }
        this.dataListLoading = false;
      });
    },

    // 每页数
    sizeChangeHandle(val) {
      this.pageSize = val;
      this.pageIndex = 1;
      this.getDataList();
    },

    // 当前页
    currentChangeHandle(val) {
      this.pageIndex = val;
      this.getDataList();
    },

    // 多选
    selectionChangeHandler(val) {
      this.dataListSelections = val;
    },

    // 添加/修改
    addOrUpdateHandler(id,type) {
      this.showFlag = false;
      this.addOrUpdateFlag = true;
      this.crossAddOrUpdateFlag = false;
      if(type!='info'){
        type = 'else';
      }
      this.$nextTick(() => {
        this.$refs.addOrUpdate.init(id,type);
      });
    },

    // 下载
    download(file){
      window.open(`${file}`)
    },

    // 删除
    deleteHandler(id) {
      var ids = id
          ? [Number(id)]
          : this.dataListSelections.map(item => {
            return Number(item.id);
          });
      this.$confirm(`确定进行[${id ? "删除" : "批量删除"}]操作?`, "提示", {
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        type: "warning"
      }).then(() => {
        this.$http({
          url: "yingxiaojianyi/delete",
          method: "post",
          data: ids
        }).then(({ data }) => {
          if (data && data.code === 0) {
            this.$message({
              message: "操作成功",
              type: "success",
              duration: 1500,
              onClose: () => {
                this.search();
                this.getStats();
              }
            });
          } else {
            this.$message.error(data.msg);
          }
        });
      });
    },
  }
};
</script>

<style lang="scss" scoped>
.slt {
  margin: 0 !important;
  display: flex;
}

.ad {
  margin: 0 !important;
  display: flex;
}

.pages {
  & /deep/ el-pagination__sizes{
    & /deep/ el-input__inner {
      height: 22px;
      line-height: 22px;
    }
  }
}

.el-button+.el-button {
  margin:0;
}

.tables {
  & /deep/ .el-button--success {
    height: 40px;
    color: rgba(0, 0, 0, 1);
    font-size: 14px;
    border-width: 0 5px 5px;
    border-style: solid;
    border-color: rgba(109, 109, 148, 1);
    border-radius: 0;
    background-color: rgba(219, 244, 255, 1);
  }

  & /deep/ .el-button--primary {
    height: 40px;
    color: rgba(0, 0, 0, 1);
    font-size: 14px;
    border-width: 0 5px 5px;
    border-style: solid;
    border-color: rgba(109, 109, 148, 1);
    border-radius: 0;
    background-color: rgba(219, 244, 255, 1);
  }

  & /deep/ .el-button--danger {
    height: 40px;
    color: rgba(0, 0, 0, 1);
    font-size: 14px;
    border-width: 0 5px 5px;
    border-style: solid;
    border-color: rgba(109, 109, 148, 1);
    border-radius: 0;
    background-color: rgba(219, 244, 255, 1);
  }

  & /deep/ .el-button--warning {
    height: 40px;
    color: rgba(0, 0, 0, 1);
    font-size: 14px;
    border-width: 0 5px 5px;
    border-style: solid;
    border-color: rgba(109, 109, 148, 1);
    border-radius: 0;
    background-color: rgba(219, 244, 255, 1);
  }

  & /deep/ .el-button {
    margin: 4px;
  }
}

.form-content {
  background: transparent;
}

.table-content {
  background: transparent;
}

.tables /deep/ .el-table__body tr {
  background-color: rgba(255, 255, 255, 1) !important;
  color: rgba(0, 0, 0, 1) !important;
}

.tables /deep/ .el-table__body tr.el-table__row--striped td {
  background: transparent;
}

.tables /deep/ .el-table__body tr.el-table__row--striped {
  background-color: rgba(219, 244, 255, 1) !important;
  color: rgba(0, 0, 0, 1) !important;
}

.tables /deep/ .el-table__body tr:hover>td {
  background-color: #f5f5f5 !important;
  color: #333 !important;
}

/* 统计卡片样式 */
.stats-card {
  cursor: pointer;
  transition: transform 0.3s, box-shadow 0.3s;
  border: none !important;
}

.stats-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}
</style>