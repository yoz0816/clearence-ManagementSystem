package edu.dbu.clearance.repository;

import edu.dbu.clearance.entity.AcademicDepartment;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface AcademicDepartmentRepository extends JpaRepository<AcademicDepartment, Long> {
    List<AcademicDepartment> findByCollegeIdOrderByNameAsc(Long collegeId);
    Optional<AcademicDepartment> findByCollegeIdAndNameIgnoreCase(Long collegeId, String name);
}
