package com.empresa.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.empresa.entity.HistoriaClinica;

public interface HistoriaClinicaRepository extends JpaRepository<HistoriaClinica, Integer> {
}