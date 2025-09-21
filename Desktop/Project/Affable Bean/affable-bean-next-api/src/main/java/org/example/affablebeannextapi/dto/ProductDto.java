package org.example.affablebeannextapi.dto;

import jakarta.persistence.Column;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.example.affablebeannextapi.entity.Category;

import java.time.LocalDateTime;

@Setter @Getter @NoArgsConstructor
public class ProductDto {
    private Integer id;
    private String description;
    private LocalDateTime lastUpdate;
    private String name;
    private double price;

}
