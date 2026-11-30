package com.empresa.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.empresa.dto.GraficoItemDto;
import com.empresa.entity.AtencionMedica;

public interface AtencionMedicaRepository extends JpaRepository<AtencionMedica, Integer> {

    @Query("SELECT a FROM AtencionMedica a "
         + "WHERE (:diagnostico = '' OR LOWER(COALESCE(a.diagnostico, '')) LIKE LOWER(CONCAT('%', :diagnostico, '%'))) "
         + "AND (:idTipoDiagnostico = -1 OR a.tipoDiagnostico.idDataCatalogo = :idTipoDiagnostico)")
    List<AtencionMedica> consultaPorDosCampos(
            @Param("diagnostico") String diagnostico,
            @Param("idTipoDiagnostico") int idTipoDiagnostico);

    @Query("SELECT new com.empresa.dto.GraficoItemDto(a.tipoDiagnostico.descripcion, COUNT(a)) "
         + "FROM AtencionMedica a "
         + "GROUP BY a.tipoDiagnostico.descripcion")
    List<GraficoItemDto> cantidadPorTipoDiagnostico();

    @Query("SELECT new com.empresa.dto.GraficoItemDto("
         + "CASE WHEN a.estado = '1' THEN 'Activo' ELSE 'Inactivo' END, COUNT(a)) "
         + "FROM AtencionMedica a "
         + "GROUP BY a.estado")
    List<GraficoItemDto> cantidadPorEstado();

    @Query("SELECT new com.empresa.dto.GraficoItemDto("
         + "CONCAT(a.citaMedica.doctor.nombres, ' ', a.citaMedica.doctor.apellidos), COUNT(a)) "
         + "FROM AtencionMedica a "
         + "GROUP BY a.citaMedica.doctor.idUsuario, a.citaMedica.doctor.nombres, a.citaMedica.doctor.apellidos")
    List<GraficoItemDto> cantidadPorDoctor();
}
