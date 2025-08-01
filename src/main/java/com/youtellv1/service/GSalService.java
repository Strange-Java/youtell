package com.youtellv1.service;

import com.youtellv1.dto.GSalDTO;
import com.youtellv1.entity.GSal;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface GSalService {

    int countByTid(Integer tid);
    List<GSalDTO> findByTidWithPage(Integer tid, int page, int size);

    void insert(GSalDTO gsaldto);

    void updateService(GSalDTO gSalDTO);

    void deleteService(Integer sid);

    GSal findById(Integer sid);
}
