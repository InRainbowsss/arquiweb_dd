package com.empresa.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.empresa.entity.EspecialidadMedica;

public interface EspecialidadMedicaRepository extends JpaRepository<EspecialidadMedica, Integer> {
}