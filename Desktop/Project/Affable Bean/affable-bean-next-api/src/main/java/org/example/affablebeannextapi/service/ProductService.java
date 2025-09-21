package org.example.affablebeannextapi.service;

import lombok.RequiredArgsConstructor;
import org.example.affablebeannextapi.dao.*;
import org.example.affablebeannextapi.dto.*;
import org.example.affablebeannextapi.entity.Customer;
import org.example.affablebeannextapi.entity.CustomerOrder;
import org.example.affablebeannextapi.entity.OrderItem;
import org.example.affablebeannextapi.util.EntityUtil;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.security.SecureRandom;
import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ProductService {
    private final ProductDao productDao;
    private final CategoryDao categoryDao;
    private final CustomerDao customerDao;
    private final OrderItemDao orderItemDao;
    private final CustomerOrderDao customerOrderDao;

    private Customer toCustomer(CustomerInfo customerInfo) {
        Customer customer = new Customer();
        BeanUtils.copyProperties(customerInfo, customer);
        return customer;
    }
    private OrderItem toOrderItem(OrderItemDto orderItemDto) {
        OrderItem orderItem1 = new OrderItem();
        BeanUtils.copyProperties(orderItemDto, orderItem1);
        return orderItem1;
    }

    private String randomOrderId(){
        SecureRandom random = new SecureRandom();
        // 100000 + 1, 99999
        int rum=random.nextInt(1,100000) + 100000 ;
        return String.valueOf(rum);
    }

    @Transactional
    public String saveCheckoutItems(RequestInfo requestInfo) {
        Customer customer=toCustomer(requestInfo.getCustomer());
        String randomOrderId=randomOrderId();
        LocalDate currentDate=LocalDate.now();
        for(OrderItemDto item:requestInfo.getPurchaseItems()){
            CustomerOrder customerOrder=new CustomerOrder();
            customerOrder.setOrderCode(randomOrderId);
            customerOrder.setOrderDate(currentDate);
            OrderItem orderItem=toOrderItem(item);
            customerOrder.setOrderItem(orderItem);
            customerOrder.setCustomer(customer);
            customerDao.save(customer);
            orderItemDao.save(orderItem);
            customerOrderDao.save(customerOrder);
        }
        return randomOrderId;
    }

    public List<CategoryDto> getAllCategories() {
        return categoryDao.findAll()
                .stream()
                .map(EntityUtil::categoryDto)
                .collect(Collectors.toList());
    }

    public List<ProductDto> findAllProducts(){
        return productDao.findAll()
                .stream()
                .map(EntityUtil::productDto)
                .collect(Collectors.toList());
    }
    public List<ProductDto> findProductsByCategoryId(int categoryId){
        return productDao.findProductByCategoryId(categoryId)
                .stream()
                .map(EntityUtil::productDto)
                .collect(Collectors.toList());
    }

}
