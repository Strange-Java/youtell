package com.youtellv1.dto;

import lombok.Data;

import java.util.Date;

@Data
public class ChildPayDTO {
    private Integer cpid;
    private Date cpstart;
    private Date cpend;
    private Integer cpway;
    private Float cmoney;
    private Integer cid;

    private String cname;
    private String csex;
}
