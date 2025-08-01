package com.youtellv1.entity;

import lombok.Data;

import java.util.Date;

@Data
public class ChildPay {
    private Integer cpid;
    private Date cpstart;
    private Date cpend;
    private Integer cpway;
    private Float cmoney;
    private Integer cid;
}
