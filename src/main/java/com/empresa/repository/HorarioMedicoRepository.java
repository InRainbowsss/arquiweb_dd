package com.empresa.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.empresa.entity.HorarioMedico;

public interface HorarioMedicoRepository extends JpaRepository<HorarioMedico, Integer> {
}