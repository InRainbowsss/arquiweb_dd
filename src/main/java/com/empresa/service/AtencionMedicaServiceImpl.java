package com.empresa.service;

import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
import com.empresa.dto.GraficoItemDto;
import com.empresa.entity.AtencionMedica;
import com.empresa.repository.AtencionMedicaRepository;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class AtencionMedicaServiceImpl implements AtencionMedicaService {

    private final AtencionMedicaRepository repository;

    @Override
    public List<AtencionMedica> listarTodos() {
        return repository.findAll();
    }

    @Override
    public Optional<AtencionMedica> obtenerPorId(Integer id) {
        return repository.findById(id);
    }

    @Override
    public AtencionMedica registrar(AtencionMedica obj) {
        return repository.save(obj);
    }

    @Override
    public AtencionMedica actualizar(AtencionMedica obj) {
        return repository.save(obj);
    }

    @Override
    public void eliminar(Integer id) {
        repository.deleteById(id);
    }

    @Override
    public List<AtencionMedica> consultaPorDosCampos(String diagnostico, int idTipoDiagnostico) {
        return repository.consultaPorDosCampos(diagnostico == null ? "" : diagnostico.trim(), idTipoDiagnostico);
    }

    @Override
    public List<GraficoItemDto> cantidadPorTipoDiagnostico() {
        return repository.cantidadPorTipoDiagnostico();
    }

    @Override
    public List<GraficoItemDto> cantidadPorEstado() {
        return repository.cantidadPorEstado();
    }

    @Override
    public List<GraficoItemDto> cantidadPorDoctor() {
        return repository.cantidadPorDoctor();
    }
}