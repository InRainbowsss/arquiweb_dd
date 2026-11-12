package com.empresa.controller;

import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.empresa.entity.EspecialidadMedica;
import com.empresa.service.EspecialidadMedicaService;
import com.empresa.util.AppSettings;
import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/especialidadMedica")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class EspecialidadMedicaController {

    private final EspecialidadMedicaService service;

    @GetMapping
    public ResponseEntity<List<EspecialidadMedica>> listar() {
        return ResponseEntity.ok(service.listarTodos());
    }

    @GetMapping("/{id}")
    public ResponseEntity<EspecialidadMedica> obtenerPorId(@PathVariable Integer id) {
        return service.obtenerPorId(id)
                .map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<EspecialidadMedica> registrar(@RequestBody EspecialidadMedica obj) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.registrar(obj));
    }

    @PutMapping
    public ResponseEntity<EspecialidadMedica> actualizar(@RequestBody EspecialidadMedica obj) {
        return ResponseEntity.ok(service.actualizar(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable Integer id) {
        service.eliminar(id);
        return ResponseEntity.noContent().build();
    }
}