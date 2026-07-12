package com.example.courseservice.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.courseservice.entity.TeachingClass;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
 * 教学班级Mapper
 */
@Mapper
public interface TeachingClassMapper extends BaseMapper<TeachingClass> {
	/**
	 * 查询选课人数最多的课程列表。
	 */
	@Select("""
			SELECT c.id AS courseId,
				   c.course_name AS courseName,
				   COALESCE(SUM(tc.enrolled), 0) AS enrollmentCount
			FROM teaching_class tc
			JOIN course c ON tc.course_id = c.id
			GROUP BY c.id, c.course_name
			ORDER BY enrollmentCount DESC
			LIMIT #{limit}
			""")
	List<CourseHotStats> selectHotCourses(@Param("limit") int limit);
}
