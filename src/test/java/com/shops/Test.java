package com.shops;

import com.util.GetAbsolutePath;
import org.springframework.boot.test.context.SpringBootTest;

import java.io.File;

/**
 * @Auther: 马俊青
 * @Date: 2021/12/4 16:30
 * @Description:
 */
@SpringBootTest
public class Test {
    public static void main(String[] args) {
        //获取是项目的绝对路径
        System.out.println(System.getProperty("user.dir"));
        System.out.println(new File("").getAbsolutePath());
        System.out.println(GetAbsolutePath.getAbsPath());
    }
}
