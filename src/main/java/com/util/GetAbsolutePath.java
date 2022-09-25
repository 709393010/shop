package com.util;

import java.io.File;

/**
 * @Auther: 马俊青
 * @Date: 2021/12/4 16:37
 * @Description:获取文件上传的绝对路径
 */
public class GetAbsolutePath {

    public static String getAbsPath() {
        String absPath;
        String os = System.getProperty("os.name");
        if (os.toLowerCase().startsWith("win")) {  //如果是Windows系统
            absPath = "D:/campusshops/file/";
        } else {  //linux 和mac
            absPath = "/usr/workspace/springboot/images/";
        }
        //项目绝对路径
        //absPath = new File("").getAbsolutePath() + "\\src\\main\\resources\\static\\images\\image\\";
        return absPath ;
    }
}
