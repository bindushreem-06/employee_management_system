package com.example.ems.impl;

import com.example.ems.dao.ProjectDao;
import com.example.ems.entity.Project;
import com.example.ems.service.ProjectService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;


import java.util.List;

@Service

public class ProjectServiceImpl implements ProjectService {

    @Autowired
    private ProjectDao projectDao;

    @Override
    public void saveProject(Project project) {
        projectDao.save(project);
    }

    @Override
    public Project getProjectById(Integer id) {
        return projectDao.findById(id);
    }

    @Override
    public List<Project> getAllProjects() {
        return projectDao.findAll();
    }
}

