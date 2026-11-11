package com.empresa.service;

import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
import com.empresa.entity.CitaMedica;
import com.empresa.repository.CitaMedicaRepository;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class CitaMedicaServiceImpl implements CitaMedicaService {

    private final CitaMedicaRepository repository;

    @Override
    public List<CitaMedica> listarTodos() {
        return repository.findAll();
    }

    @Override
    public Optional<CitaMedica> obtenerPorId(Integer id) {
        return repository.findById(id);
    }

    @Override
    public CitaMedica registrar(CitaMedica obj) {
        return repository.save(obj);
    }

    @Override
    public CitaMedica actualizar(CitaMedica obj) {
        return repository.save(obj);
    }

    @Override
    public void eliminar(Integer id) {
        repository.deleteById(id);
    }
}