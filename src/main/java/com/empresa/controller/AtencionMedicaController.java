package com.empresa.controller;

import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.empresa.dto.GraficoItemDto;
import com.empresa.entity.AtencionMedica;
import com.empresa.service.AtencionMedicaService;
import com.empresa.util.AppSettings;
import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/atencionMedica")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class AtencionMedicaController {

    private final AtencionMedicaService service;

    @GetMapping
    public ResponseEntity<List<AtencionMedica>> listar() {
        return ResponseEntity.ok(service.listarTodos());
    }

    @GetMapping("/{id}")
    public ResponseEntity<AtencionMedica> obtenerPorId(@PathVariable Integer id) {
        return service.obtenerPorId(id)
                .map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<AtencionMedica> registrar(@RequestBody AtencionMedica obj) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.registrar(obj));
    }

    @PutMapping
    public ResponseEntity<AtencionMedica> actualizar(@RequestBody AtencionMedica obj) {
        return ResponseEntity.ok(service.actualizar(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable Integer id) {
        service.eliminar(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/consulta")
    public ResponseEntity<List<AtencionMedica>> consulta(
            @RequestParam(defaultValue = "") String diagnostico,
            @RequestParam(defaultValue = "-1") int idTipoDiagnostico) {
        return ResponseEntity.ok(service.consultaPorDosCampos(diagnostico, idTipoDiagnostico));
    }

    @GetMapping("/grafico/tipoDiagnostico")
    public ResponseEntity<List<GraficoItemDto>> graficoPorTipoDiagnostico() {
        return ResponseEntity.ok(service.cantidadPorTipoDiagnostico());
    }

    @GetMapping("/grafico/estado")
    public ResponseEntity<List<GraficoItemDto>> graficoPorEstado() {
        return ResponseEntity.ok(service.cantidadPorEstado());
    }

    @GetMapping("/grafico/doctor")
    public ResponseEntity<List<GraficoItemDto>> graficoPorDoctor() {
        return ResponseEntity.ok(service.cantidadPorDoctor());
    }
}