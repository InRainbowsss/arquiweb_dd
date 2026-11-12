package com.empresa.controller;

import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.empresa.entity.HorarioMedico;
import com.empresa.service.HorarioMedicoService;
import com.empresa.util.AppSettings;
import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/horarioMedico")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class HorarioMedicoController {

    private final HorarioMedicoService service;

    @GetMapping
    public ResponseEntity<List<HorarioMedico>> listar() {
        return ResponseEntity.ok(service.listarTodos());
    }

    @GetMapping("/{id}")
    public ResponseEntity<HorarioMedico> obtenerPorId(@PathVariable Integer id) {
        return service.obtenerPorId(id)
                .map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<HorarioMedico> registrar(@RequestBody HorarioMedico obj) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.registrar(obj));
    }

    @PutMapping
    public ResponseEntity<HorarioMedico> actualizar(@RequestBody HorarioMedico obj) {
        return ResponseEntity.ok(service.actualizar(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable Integer id) {
        service.eliminar(id);
        return ResponseEntity.noContent().build();
    }
}