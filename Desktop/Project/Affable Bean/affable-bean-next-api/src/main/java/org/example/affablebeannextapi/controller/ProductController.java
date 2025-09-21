package org.example.affablebeannextapi.controller;

import lombok.RequiredArgsConstructor;
import org.example.affablebeannextapi.dao.ProductDao;
import org.example.affablebeannextapi.dto.CategoryDto;
import org.example.affablebeannextapi.dto.ProductDto;
import org.example.affablebeannextapi.dto.RequestInfo;
import org.example.affablebeannextapi.service.ProductService;
import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
@CrossOrigin("*")
@RestController
@RequiredArgsConstructor
@RequestMapping("/api/affable-beans")
public class ProductController {
    private final ProductService productService;

    @PostMapping("/checkout")
    public ResponseEntity<String> checkoutOrder(@RequestBody RequestInfo requestInfo) {
        System.out.println("RequestInfo received: " + requestInfo);
        String responseString = productService.saveCheckoutItems(requestInfo);
        return new ResponseEntity<>(responseString, HttpStatus.OK);
    }
    @GetMapping("/all")
    public List<ProductDto> findAllProducts(){
        return productService.findAllProducts();
    }
    @GetMapping("/{categoryId}")
    public List<ProductDto>
    findProductsByCategory(@PathVariable int categoryId){
        return productService.findProductsByCategoryId(categoryId);
    }
    @GetMapping("/categories")
    public List<CategoryDto> findAllCategories(){
        return productService.getAllCategories();
    }
}
