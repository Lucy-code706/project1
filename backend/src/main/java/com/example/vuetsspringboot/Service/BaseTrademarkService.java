package com.example.vuetsspringboot.Service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.vuetsspringboot.entity.BaseTrademark;

import java.util.List;

public interface BaseTrademarkService extends IService<BaseTrademark> {
    List<BaseTrademark> getTrademarkList();
}