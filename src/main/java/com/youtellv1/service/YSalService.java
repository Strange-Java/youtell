package com.youtellv1.service;

import com.youtellv1.dto.YSalDTO;
import com.youtellv1.entity.YSal;

import java.util.List;

public interface YSalService {
    int countById(Integer tid);

    YSal findById(Integer sid);

    List<YSalDTO> findByTidWithPage(Integer tid, int page, int size);

    void insert(YSalDTO ysaldto);

    void update(YSalDTO ysaldto);

    void delete(Integer sid);
}
