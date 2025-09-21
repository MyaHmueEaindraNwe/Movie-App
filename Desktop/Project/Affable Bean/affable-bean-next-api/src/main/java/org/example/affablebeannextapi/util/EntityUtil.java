package org.example.affablebeannextapi.util;

import org.example.affablebeannextapi.dto.CategoryDto;
import org.example.affablebeannextapi.dto.ProductDto;
import org.example.affablebeannextapi.entity.Category;
import org.example.affablebeannextapi.entity.Product;
import org.springframework.beans.BeanUtils;

public class EntityUtil {
    public static CategoryDto categoryDto(Category category) {
        CategoryDto categoryDto = new CategoryDto();
        BeanUtils.copyProperties(category, categoryDto);
        return categoryDto;

    }

    public static ProductDto productDto(Product product) {
        ProductDto productDto = new ProductDto();
        BeanUtils.copyProperties(product, productDto);
        return productDto;
    }

}
