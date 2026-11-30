package com.empresa.security;

import java.util.Arrays;
import java.util.List;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;

import lombok.RequiredArgsConstructor;
@Configuration
@RequiredArgsConstructor
public class SecurityConfig   {

	private final UserDetailsService userDetailsService;
    private final JwtEntryPoint jwtEntryPoint;
    private final JwtProvider jwtProvider;

    @Value("${app.cors.allowed-origins:http://localhost:4200}")
    private String allowedOrigins;
    
    @Bean
    JwtTokenFilter jwtTokenFilter(){
    	return new JwtTokenFilter(jwtProvider, userDetailsService);
    }

    @Bean
    PasswordEncoder passwordEncoder() {
      return new BCryptPasswordEncoder();
    }
    
    @Bean
    DaoAuthenticationProvider authenticationProvider() {
        DaoAuthenticationProvider authProvider = new DaoAuthenticationProvider(userDetailsService);
        authProvider.setPasswordEncoder(passwordEncoder());
     
        return authProvider;
    }

    @Bean
    AuthenticationManager authenticationManager(AuthenticationConfiguration authConfiguration) throws Exception {
      return authConfiguration.getAuthenticationManager();
    }

    @Bean
    CorsConfigurationSource corsConfigurationSource() {
        CorsConfiguration config = new CorsConfiguration();
        List<String> origins = Arrays.stream(allowedOrigins.split(","))
                .map(String::trim)
                .filter(s -> !s.isEmpty())
                .toList();
        config.setAllowedOriginPatterns(origins);
        config.setAllowedMethods(Arrays.asList("GET", "POST", "PUT", "DELETE", "OPTIONS", "PATCH"));
        config.setAllowedHeaders(List.of("*"));
        config.setAllowCredentials(true);
        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", config);
        return source;
    }
    
    @Bean
    SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
    	 
    	http.cors(cors -> cors.configurationSource(corsConfigurationSource()))
    	.csrf(csrf -> csrf.disable())
    	.exceptionHandling(exp -> exp.authenticationEntryPoint(jwtEntryPoint))
        .sessionManagement(session -> session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
        .authorizeHttpRequests(
        		auth -> auth.requestMatchers("/actuator/health", "/").permitAll()
        					.requestMatchers("/api/auth/**").permitAll()
        					.requestMatchers("/api/atencionMedica/**").permitAll()
        					.requestMatchers("/api/citaMedica/**").permitAll()
        					.requestMatchers("/api/dataCatalogo/**").permitAll()
        					.requestMatchers("/api/especialidadMedica/**").permitAll()
        					.requestMatchers("/api/historiaClinica/**").permitAll()
        					.requestMatchers("/api/horarioMedico/**").permitAll()
        					.requestMatchers("/api/usuario/**").permitAll()
        					.requestMatchers("/api/util/**").permitAll()
        .anyRequest()
        .authenticated());
        
    	http.authenticationProvider(authenticationProvider());
    	
    	http.addFilterBefore(jwtTokenFilter(), UsernamePasswordAuthenticationFilter.class);
    	 
        return http.build();
    }
}
