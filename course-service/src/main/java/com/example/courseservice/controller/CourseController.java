package com.example.courseservice.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.courseservice.common.ApiResponse;
import com.example.courseservice.dto.CourseDTO;
import com.example.courseservice.service.CourseService;
import com.example.courseservice.service.TeachingClassService;
import com.example.courseservice.vo.CourseHotVO;
import com.example.courseservice.vo.CourseVO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 课程控制器
 * 说明：提供课程的CRUD接口
 */
@RestController
@RequestMapping("/api/v1/courses")
@RequiredArgsConstructor
@Tag(name = "课程管理", description = "课程信息管理相关接口")
public class CourseController {

    private final CourseService courseService;
    private final TeachingClassService teachingClassService;

    /**
     * 分页查询课程列表
     * GET /api/v1/courses?pageNum=1&pageSize=10&keyword=数学
     */
    @Operation(summary = "分页查询课程列表", description = "支持分页、关键词搜索和课程类型筛选的课程列表查询")
    @io.swagger.v3.oas.annotations.responses.ApiResponse(responseCode = "200", description = "查询成功")
    @GetMapping
    public ApiResponse<Page<CourseVO>> listCourses(
            @Parameter(description = "页码，从1开始", example = "1") @RequestParam(defaultValue = "1") int pageNum,
            @Parameter(description = "每页大小", example = "10") @RequestParam(defaultValue = "10") int pageSize,
            @Parameter(description = "搜索关键词，可搜索课程名称或代码", example = "数学") @RequestParam(required = false) String keyword,
            @Parameter(description = "课程类型筛选，如：必修、选修", example = "必修") @RequestParam(required = false) String courseType) {
        try {
            Page<CourseVO> page = courseService.listCourses(pageNum, pageSize, keyword, courseType);
            return ApiResponse.success(page);
        } catch (Exception e) {
            return ApiResponse.error(e.getMessage());
        }
    }

    /**
     * 根据ID查询课程详情
     * GET /api/v1/courses/{id}
     */
    @GetMapping("/{id}")
    public ApiResponse<CourseVO> getCourseById(@PathVariable Long id) {
        try {
            CourseVO course = courseService.getCourseById(id);
            return ApiResponse.success(course);
        } catch (RuntimeException e) {
            return ApiResponse.notFound(e.getMessage());
        } catch (Exception e) {
            return ApiResponse.error(e.getMessage());
        }
    }

    /**
     * 创建课程
     * POST /api/v1/courses
     */
    @PostMapping
    public ApiResponse<CourseVO> createCourse(@Valid @RequestBody CourseDTO dto) {
        try {
            CourseVO course = courseService.createCourse(dto);
            return ApiResponse.success("课程创建成功", course);
        } catch (RuntimeException e) {
            return ApiResponse.badRequest(e.getMessage());
        } catch (Exception e) {
            return ApiResponse.error(e.getMessage());
        }
    }

    /**
     * 更新课程
     * PUT /api/v1/courses/{id}
     */
    @PutMapping("/{id}")
    public ApiResponse<CourseVO> updateCourse(@PathVariable Long id, @Valid @RequestBody CourseDTO dto) {
        try {
            CourseVO course = courseService.updateCourse(id, dto);
            return ApiResponse.success("课程更新成功", course);
        } catch (RuntimeException e) {
            return ApiResponse.badRequest(e.getMessage());
        } catch (Exception e) {
            return ApiResponse.error(e.getMessage());
        }
    }

    /**
     * 删除课程
     * DELETE /api/v1/courses/{id}
     */
    @DeleteMapping("/{id}")
    public ApiResponse<Void> deleteCourse(@PathVariable Long id) {
        try {
            courseService.deleteCourse(id);
            return ApiResponse.success("课程删除成功", null);
        } catch (RuntimeException e) {
            return ApiResponse.badRequest(e.getMessage());
        } catch (Exception e) {
            return ApiResponse.error(e.getMessage());
        }
    }

    /**
     * 查询热门课程（按选课人数排序）
     * GET /api/v1/courses/hot?limit=5
     */
    @GetMapping("/hot")
    public List<CourseHotVO> listHotCourses(@RequestParam(defaultValue = "10") int limit) {
        return teachingClassService.listHotCourses(limit);
    }
}
