package com.example.vuetsspringboot.controller.admin.product;


import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.vuetsspringboot.Service.BaseTrademarkService;
import com.example.vuetsspringboot.entity.BaseTrademark;
import com.example.vuetsspringboot.common.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MaxUploadSizeExceededException;

import java.util.List;

@RestController
@RequestMapping("/admin/product/baseTrademark")
public class BaseTrademarkController {
    @Autowired
    private BaseTrademarkService trademarkService;
//    图片的限制
    @ExceptionHandler(MaxUploadSizeExceededException.class)
    public Result<String> handleFileTooBig(){
        return Result.fail("照片太大！请上传2MB以内的图片");
    }

    //    列表接口
    @GetMapping("/list")
    public  Result<IPage<BaseTrademark>> getTrademarkList(
            @RequestParam("pageNo")Integer pageNo,
            @RequestParam("limit")Integer limit
    ){
        if (pageNo == null || pageNo < 1){
            pageNo = 1;
        }
        if (limit == null || limit < 1){
            limit = 3;
        }
        Page<BaseTrademark> page = new Page<>(pageNo,limit);
        IPage<BaseTrademark> pageInfo = trademarkService.page(page);
        return Result.ok(pageInfo);
    }

    @GetMapping("/getTrademarkList")
    public Result<List<BaseTrademark>> getAllTrademark(){
        try{
            List<BaseTrademark> List = trademarkService.list();
            return Result.success(List);
        }catch (Exception e){
            return Result.fail("获取品牌列表失败:"+e.getMessage());
        }
    }

}