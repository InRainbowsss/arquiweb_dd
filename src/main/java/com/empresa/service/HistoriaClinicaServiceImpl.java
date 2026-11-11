package com.empresa.service;

import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
import com.empresa.entity.HistoriaClinica;
import com.empresa.repository.HistoriaClinicaRepository;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class HistoriaClinicaServiceImpl implements HistoriaClinicaService {

    private final HistoriaClinicaRepository repository;

    @Override
    public List<HistoriaClinica> listarTodos() {
        return repository.findAll();
    }

    @Override
    public Optional<HistoriaClinica> obtenerPorId(Integer id) {
        return repository.findById(id);
    }

    @Override
    public HistoriaClinica registrar(HistoriaClinica obj) {
        return repository.save(obj);
    }

    @Override
    public HistoriaClinica actualizar(HistoriaClinica obj) {
        return repository.save(obj);
    }

    @Override
    public void eliminar(Integer id) {
        repository.deleteById(id);
    }
}