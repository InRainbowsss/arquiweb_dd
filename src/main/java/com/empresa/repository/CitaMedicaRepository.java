package com.empresa.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.empresa.entity.CitaMedica;

public interface CitaMedicaRepository extends JpaRepository<CitaMedica, Integer> {
}