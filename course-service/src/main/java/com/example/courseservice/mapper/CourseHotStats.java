package com.example.courseservice.mapper;

import lombok.Data;

/**
 * 聚合查询结果：课程选课人数统计。
 */
@Data
public class CourseHotStats {
    private Long courseId;
    private String courseName;
    private Long enrollmentCount;
}
