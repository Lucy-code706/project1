package com.example.vuetsspringboot.handler;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.apache.ibatis.type.BaseTypeHandler;
import org.apache.ibatis.type.JdbcType;
import org.apache.ibatis.type.MappedJdbcTypes;
import org.apache.ibatis.type.MappedTypes;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * 自定义SPU图片列表处理器，兼容字符串数组和对象数组两种格式
 */
@MappedTypes({List.class})
@MappedJdbcTypes({JdbcType.VARCHAR, JdbcType.BLOB, JdbcType.LONGVARCHAR})
public class SpuImageListTypeHandler extends BaseTypeHandler<List<String>> {

    private static final ObjectMapper OBJECT_MAPPER = new ObjectMapper();
    private static final TypeReference<List<String>> STRING_LIST_TYPE = new TypeReference<List<String>>() {};
    private static final TypeReference<List<Map<String, Object>>> MAP_LIST_TYPE = new TypeReference<List<Map<String, Object>>>() {};

//    兼容字符串数组/对象数组
    private List<String> parse(String json) {
        if (json == null || json.trim().isEmpty() || "null".equals(json)) {
            return new ArrayList<>();
        }
        try {
            // 尝试解析为纯字符串数组（旧数据格式）
            return OBJECT_MAPPER.readValue(json, STRING_LIST_TYPE);
        } catch (Exception e) {
            try {
                // 解析失败，按对象数组处理，提取imgUrl字段
                List<Map<String, Object>> objList = OBJECT_MAPPER.readValue(json, MAP_LIST_TYPE);
                List<String> urlList = new ArrayList<>();
                for (Map<String, Object> obj : objList) {
                    Object imgUrl = obj.get("imgUrl");
                    if (imgUrl != null) {
                        urlList.add(imgUrl.toString());
                    }
                }
                return urlList;
            } catch (Exception ex) {
                // 所有解析失败都返回空列表，避免阻断业务
                return new ArrayList<>();
            }
        }
    }

    /**
     * 序列化：把List<String>转成JSON字符串
     */
    private String toJson(List<String> obj) {
        if (obj == null || obj.isEmpty()) {
            return "[]";
        }
        try {
            return OBJECT_MAPPER.writeValueAsString(obj);
        } catch (Exception e) {
            return "[]";
        }
    }

    //BaseTypeHandler 方法
    @Override
    public void setNonNullParameter(PreparedStatement ps, int i, List<String> parameter, JdbcType jdbcType) throws SQLException {
        ps.setString(i, toJson(parameter));
    }

    @Override
    public List<String> getNullableResult(ResultSet rs, String columnName) throws SQLException {
        String json = null;
        Blob blob = rs.getBlob(columnName);
        if (blob != null) {
            json = new String(blob.getBytes(1, (int) blob.length()));
        } else {
            json = rs.getString(columnName);
        }
        return parse(json);
    }

    @Override
    public List<String> getNullableResult(ResultSet rs, int columnIndex) throws SQLException {
        String json = null;
        Blob blob = rs.getBlob(columnIndex);
        if (blob != null) {
            json = new String(blob.getBytes(1, (int) blob.length()));
        } else {
            json = rs.getString(columnIndex);
        }
        return parse(json);
    }

    @Override
    public List<String> getNullableResult(CallableStatement cs, int columnIndex) throws SQLException {
        String json = cs.getString(columnIndex);
        return parse(json);
    }
}