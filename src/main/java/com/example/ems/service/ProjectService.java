package com.example.ems.service;

import com.example.ems.entity.Project;
import java.util.List;

public interface ProjectService {

    void saveProject(Project project);

    Project getProjectById(Integer id);

    List<Project> getAllProjects();
}
