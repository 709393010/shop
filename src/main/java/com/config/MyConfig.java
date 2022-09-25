package com.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurerAdapter;

@Configuration
public class MyConfig extends WebMvcConfigurerAdapter {
    @Autowired
    private LoginHandlerInterceptor loginHandlerInterceptor;

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/static/**").addResourceLocations("classpath:/static/");
    }
    @Bean
    public WebMvcConfigurerAdapter WebMvcConfigurerAdapter() {
        WebMvcConfigurerAdapter adapter = new WebMvcConfigurerAdapter() {
            /**添加拦截器*/
            @Override
            public void addInterceptors(InterceptorRegistry registry) {
                registry.addInterceptor(loginHandlerInterceptor).addPathPatterns("/admin/**")
                        .addPathPatterns("/user/center")
                        .excludePathPatterns("/admin").
                        excludePathPatterns("/admin/login", "/alipay/alipayNotifyNotice");
            }

            /**静态资源处理*/
            @Override
            public void addResourceHandlers(ResourceHandlerRegistry registry) {
                //前端浏览器访问路径带有/pic/**,就转到对应磁盘D:/campusshops/file/下读取图片,
                //registry.addResourceHandler("/pic/**").addResourceLocations("file:D:/campusshops/file/");
                // 项目根路径下的目录  -- SpringBoot static 目录相当于是根路径下（SpringBoot 默认）
                //registry.addResourceHandler("/pic/**").addResourceLocations("classpath:/static/images/image/");
                String os = System.getProperty("os.name");
                if (os.toLowerCase().startsWith("win")) {  //如果是Windows系统
                    registry.addResourceHandler("/pic/**").addResourceLocations("file:D:/campusshops/file/");
                } else {  //linux 和mac
                    registry.addResourceHandler("/pic/**").addResourceLocations("file:/usr/workspace/springboot/images/");
                }
                super.addResourceHandlers(registry);
            }
        };
        return adapter;
    }
}