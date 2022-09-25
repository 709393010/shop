package com.service;

import com.entity.Product;
import com.mapper.ProductMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {
    @Autowired
    ProductMapper productMapper;
    public List<Product> selectAll(){
        return productMapper.selectAll();
    }
    public Product selectByPrimaryKey(String id){
        return productMapper.selectByPrimaryKey(id);
    }
}
