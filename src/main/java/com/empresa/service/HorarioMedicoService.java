package com.empresa.service;

import java.util.List;
import java.util.Optional;
import com.empresa.entity.HorarioMedico;

public interface HorarioMedicoService {
    List<HorarioMedico> listarTodos();
    Optional<HorarioMedico> obtenerPorId(Integer id);
    HorarioMedico registrar(HorarioMedico obj);
    HorarioMedico actualizar(HorarioMedico obj);
    void eliminar(Integer id);
}