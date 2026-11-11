package com.empresa.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.empresa.entity.AtencionMedica;

public interface AtencionMedicaRepository extends JpaRepository<AtencionMedica, Integer> {
}