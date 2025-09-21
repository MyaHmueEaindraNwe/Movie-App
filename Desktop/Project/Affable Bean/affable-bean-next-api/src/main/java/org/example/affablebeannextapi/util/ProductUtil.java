package org.example.affablebeannextapi.util;

import org.example.affablebeannextapi.dto.ProductDto;
import org.example.affablebeannextapi.entity.Product;
import org.springframework.beans.BeanUtils;

public class ProductUtil {
    public static ProductDto productDto(Product product) {
        ProductDto productDto = new ProductDto();
        BeanUtils.copyProperties(product, productDto);
        return productDto;
    }

}
