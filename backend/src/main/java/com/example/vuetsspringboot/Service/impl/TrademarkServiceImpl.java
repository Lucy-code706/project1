package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.entity.product.Trademark;
import com.example.vuetsspringboot.mapper.TrademarkMapper;
import com.example.vuetsspringboot.Service.TrademarkService;
import org.springframework.stereotype.Service;

/**
 * 品牌业务层实现类
 */
@Service
public class TrademarkServiceImpl extends ServiceImpl<TrademarkMapper, Trademark>
        implements TrademarkService {
}