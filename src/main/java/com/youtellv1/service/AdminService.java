package com.youtellv1.service;

import com.youtellv1.entity.Admin;

import java.util.List;

public interface AdminService {
    List<Admin> findAllService();

    Admin findAllService(Admin admin);

    void saveService(Admin admin);

    void updateService(Admin admin);

    void deleteService(Admin admin);

    Admin findByAccountAndPassword(Admin admin);

    Admin findByAccount(Admin admin);

    Admin findByPassword(Admin admin);

}
