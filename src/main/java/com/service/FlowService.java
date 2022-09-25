package com.service;

import com.entity.Flow;
import com.mapper.FlowMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;


@Service
public class FlowService {
    @Autowired
    FlowMapper flowMapper;
    public int insert(Flow record){
        return flowMapper.insert(record);
    }
    public Flow selectByPrimaryKey(String id){
        return flowMapper.selectByPrimaryKey(id);
    }
}
