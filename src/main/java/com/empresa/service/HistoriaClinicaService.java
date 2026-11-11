package com.empresa.service;

import java.util.List;
import java.util.Optional;
import com.empresa.entity.HistoriaClinica;

public interface HistoriaClinicaService {
    List<HistoriaClinica> listarTodos();
    Optional<HistoriaClinica> obtenerPorId(Integer id);
    HistoriaClinica registrar(HistoriaClinica obj);
    HistoriaClinica actualizar(HistoriaClinica obj);
    void eliminar(Integer id);
}