package com.example.gradeservice.mapper;

import lombok.Data;

/**
 * 聚合结果：教学班级的平均总评成绩。
 */
@Data
public class CourseAverageStats {
    private Long teachingClassId;
    private Double averageScore;
}
