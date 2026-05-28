package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.entity.BaseTrademark;
import com.example.vuetsspringboot.mapper.BaseTrademarkMapper;
import com.example.vuetsspringboot.Service.BaseTrademarkService;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class BaseTrademarkServiceImpl extends ServiceImpl<BaseTrademarkMapper, BaseTrademark> implements BaseTrademarkService {

    @Override
    public List<BaseTrademark> getTrademarkList() {
        return this.list();
    }
}