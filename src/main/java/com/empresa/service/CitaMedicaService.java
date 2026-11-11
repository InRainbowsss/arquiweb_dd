package com.empresa.service;

import java.util.List;
import java.util.Optional;
import com.empresa.entity.CitaMedica;

public interface CitaMedicaService {
    List<CitaMedica> listarTodos();
    Optional<CitaMedica> obtenerPorId(Integer id);
    CitaMedica registrar(CitaMedica obj);
    CitaMedica actualizar(CitaMedica obj);
    void eliminar(Integer id);
}