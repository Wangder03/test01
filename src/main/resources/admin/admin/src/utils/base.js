const base = {
    get() {
        return {
            url : "http://localhost:8080/springboots5264/",
            name: "springboots5264",
            // 退出到首页链接
            indexUrl: ''
        };
    },
    getProjectName(){
        return {
            projectName: "基于springboot的超市智慧管理系统"
        } 
    }
}
export default base
