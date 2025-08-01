package com.youtellv1.mapper;

import java.util.List;

public interface BaseMapper<T> {
    //定义通用接口方法
    List<T> findAllAdmin();
    T findAll(T t);
    void save(T t);
    void update(T t);
    void delete(T t);
}
