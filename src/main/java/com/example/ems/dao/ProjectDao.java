package com.example.ems.dao;

import com.example.ems.entity.Project;
import java.util.List;

public interface ProjectDao {

    void save(Project project);

    Project findById(Integer id);

    List<Project> findAll();
}
