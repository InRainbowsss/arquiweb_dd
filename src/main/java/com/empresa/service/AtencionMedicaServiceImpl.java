package com.empresa.service;

import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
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
}