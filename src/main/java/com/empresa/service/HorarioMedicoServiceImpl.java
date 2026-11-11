package com.empresa.service;

import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
import com.empresa.entity.HorarioMedico;
import com.empresa.repository.HorarioMedicoRepository;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class HorarioMedicoServiceImpl implements HorarioMedicoService {

    private final HorarioMedicoRepository repository;

    @Override
    public List<HorarioMedico> listarTodos() {
        return repository.findAll();
    }

    @Override
    public Optional<HorarioMedico> obtenerPorId(Integer id) {
        return repository.findById(id);
    }

    @Override
    public HorarioMedico registrar(HorarioMedico obj) {
        return repository.save(obj);
    }

    @Override
    public HorarioMedico actualizar(HorarioMedico obj) {
        return repository.save(obj);
    }

    @Override
    public void eliminar(Integer id) {
        repository.deleteById(id);
    }
}