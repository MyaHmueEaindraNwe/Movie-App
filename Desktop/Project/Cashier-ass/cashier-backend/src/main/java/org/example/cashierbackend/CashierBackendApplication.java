package org.example.cashierbackend;

import org.example.cashierbackend.Entity.Invoice;
import org.example.cashierbackend.Entity.Item;
import org.example.cashierbackend.Repository.InvoiceRepository;
import org.example.cashierbackend.Repository.ItemRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Profile;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@SpringBootApplication
public class CashierBackendApplication {

    @Autowired
    private InvoiceRepository invoiceRepository;

    @Autowired
    private ItemRepository itemRepository;

    @Bean @Transactional @Profile("dev")
    public ApplicationRunner runner() {
        return args -> {

            Invoice invoice = new Invoice();
            invoice.setInvoiceDate(LocalDate.of(2025, 1, 11));
            invoice.setCustomerName("Mary Jane");
            invoice.setBranch("Mid Branch");
            invoice.setCounter("Counter 3");
            invoice.setPhone("1234567890");
            invoice.setRemark("No remarks");

            Item item1 = new Item();
            item1.setName("Apple");
            item1.setQty(10);
            item1.setPrice(100.0);
            item1.setAmount(item1.getQty() * item1.getPrice());
            item1.setInvoice(invoice);

            Item item2 = new Item();
            item2.setName("Orange");
            item2.setQty(5);
            item2.setPrice(200.0);
            item2.setAmount(item2.getQty() * item2.getPrice());
            item2.setInvoice(invoice);

            invoice.setItems(List.of(item1, item2));

            invoiceRepository.save(invoice);
            itemRepository.saveAll(List.of(item1, item2));

            System.out.println("Invoice and Items inserted successfully.");
        };
    }

    public static void main(String[] args) {
        SpringApplication.run(CashierBackendApplication.class, args);
    }
}
