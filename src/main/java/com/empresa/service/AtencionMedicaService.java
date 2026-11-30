package com.empresa.service;

import java.util.List;
import java.util.Optional;
import com.empresa.dto.GraficoItemDto;
import com.empresa.entity.AtencionMedica;

public interface AtencionMedicaService {
    List<AtencionMedica> listarTodos();
    Optional<AtencionMedica> obtenerPorId(Integer id);
    AtencionMedica registrar(AtencionMedica obj);
    AtencionMedica actualizar(AtencionMedica obj);
    void eliminar(Integer id);
    List<AtencionMedica> consultaPorDosCampos(String diagnostico, int idTipoDiagnostico);
    List<GraficoItemDto> cantidadPorTipoDiagnostico();
    List<GraficoItemDto> cantidadPorEstado();
    List<GraficoItemDto> cantidadPorDoctor();
}