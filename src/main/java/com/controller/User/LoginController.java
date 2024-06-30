package com.controller.User;


import com.entity.Login;
import com.entity.UserInfo;
import com.entity.UserRole;
import com.service.LoginService;
import com.service.UserInfoService;
import com.service.UserRoleService;
import com.util.*;
import com.vo.ResultVo;
import net.sf.json.JSONObject;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.authc.IncorrectCredentialsException;
import org.apache.shiro.authc.UnknownAccountException;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.crypto.hash.Md5Hash;
import org.apache.shiro.subject.Subject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Controller;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Random;


/**
 * <p>
 * 登录注册 控制器
 * </p>
 *
 * @author majq
 * @since 2019-12-21
 */
@Controller
public class LoginController {
    @Autowired
    private LoginService loginService;
    @Autowired
    private UserInfoService userInfoService;
    @Autowired
    private UserRoleService userRoleService;

    @Autowired
    private JavaMailSender mailSender;

    //application.properties中已配置的值
    @Value("${spring.mail.username}")
    private String from;


    /**
     * 图片验证码
     */
    @RequestMapping(value = "/images", method = {RequestMethod.GET, RequestMethod.POST})
    public void images(HttpServletResponse response, HttpSession session) throws IOException {
        response.setContentType("image/jpeg");
        //禁止图像缓存。
        response.setHeader("Pragma", "no-cache");
        response.setHeader("Cache-Control", "no-cache");
        response.setDateHeader("Expires", 0);
        ValidateCode vCode = new ValidateCode(820, 200, 4, 100);
        session.setAttribute(session.getId(), ValidateCode.getCode());
        vCode.write(response.getOutputStream());
    }


    /**
     * qq邮箱注册
     * 给前端输入的邮箱，发送验证码
     *
     * @param
     * @param session
     * @return
     */
    @ResponseBody
    @PostMapping("/user/sendregcode")
    public boolean sendMimeMail(HttpSession session, HttpServletRequest request) {
        try {
            JSONObject jsonObject = JsonReader.receivePost(request);
            String email = jsonObject.getString("email");

            SimpleMailMessage mailMessage = new SimpleMailMessage();
            mailMessage.setSubject("验证码邮件");//主题
            //生成随机数
            String code = randomCode();

            //将随机数放置到session中
            session.setAttribute("email", email);
            session.setAttribute("code", code);

            mailMessage.setText("欢迎注册校园二手电瓶车交易平台，您的注册验证码是：" + code + "请勿将验证码泄露给他人，验证码有效期为5分钟。");//内容
            //System.out.println("验证码是：" +code);
            mailMessage.setTo(email);//发给谁

            mailMessage.setFrom(from);//你自己的邮箱

            mailSender.send(mailMessage);//发送
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * 随机生成6位数的验证码
     *
     * @return String code
     */
    public String randomCode() {
        StringBuilder str = new StringBuilder();
        Random random = new Random();
        for (int i = 0; i < 6; i++) {
            str.append(random.nextInt(10));
        }
        return str.toString();
    }


    /**
     * 注册
     * 1.前端传入用户名（username）、密码（password）、邮箱（email）、验证码（vercode）
     * 2.查询账号是否已经注册
     * 3.查询用户名是否已存在
     * 4.判断验证码是否有效或正确
     * 5.注册
     */
    @ResponseBody
    @PostMapping("/user/register")
    public ResultVo userReg(@RequestBody UserInfo userInfo, HttpSession session) {

        //获取session中的验证信息
        String email = (String) session.getAttribute("email");
        String code = (String) session.getAttribute("code");

        String username = userInfo.getUsername();
        String password = userInfo.getPassword();
//        String mobilephone = userInfo.getMobilephone();
        String vercode = userInfo.getVercode();
        String useremail = userInfo.getEmail();
        Login login = new Login();

        login.setUsername(username);
        Login userNameIsExist = loginService.userLogin(login);
        if (!StringUtils.isEmpty(userNameIsExist)) {//用户名已经存在
            return new ResultVo(false, StatusCode.ERROR, "用户名已存在，请换一个吧");
        }

        System.out.println(code);
        if (code.equalsIgnoreCase(vercode)) {//验证码正确
            //盐加密
            String passwords = new Md5Hash(password, "Campus-shops").toString();
            String userid = KeyUtil.genUniqueKey();
            login.setId(KeyUtil.genUniqueKey()).setUsername(username).setUserid(userid).setPassword(passwords).setEmail(email);
            Integer integer = loginService.loginAdd(login);
            //新注册用户存入默认头像、存入默认签名
            userInfo.setUserid(userid).setUsername(username).setPassword(passwords).setUimage("/pic/default_tx.jpg").
                    setSign("路漫漫其修远兮，吾将上下而求索").setStatus("offline");
            Integer integer1 = userInfoService.userReg(userInfo);
            if (integer == 1 && integer1 == 1) {
                /**注册成功后存入session*/
                session.setAttribute("userid", userid);
                session.setAttribute("username", username);
                /**存入用户角色信息*/
                userRoleService.InsertUserRole(new UserRole().setUserid(userid).setRoleid(1).setIdentity("网站用户"));
                UsernamePasswordToken token = new UsernamePasswordToken(username, new Md5Hash(password, "Campus-shops").toString());
                Subject subject = SecurityUtils.getSubject();
                subject.login(token);
                return new ResultVo(true, StatusCode.OK, "注册成功");
            }
            return new ResultVo(false, StatusCode.ERROR, "注册失败");
        }
        return new ResultVo(false, StatusCode.ERROR, "验证码错误");
    }

    /**
     * 登录
     * 1.判断输入账号的类型
     * 2.登录
     */
    @ResponseBody
    @PostMapping("/user/login")
    public ResultVo userLogin(@RequestBody Login login, HttpSession session) {
        String account = login.getUsername();
        String password = login.getPassword();
        String vercode = login.getVercode();
        UsernamePasswordToken token;
        String code = (String) session.getAttribute(session.getId());
        if (!code.equalsIgnoreCase(vercode)) {
            return new ResultVo(false, StatusCode.ERROR, "请输入正确的验证码");
        }
        //输入的是用户名
        String username = account;
        //盐加密
        token = new UsernamePasswordToken(username, new Md5Hash(password, "Campus-shops").toString());
        Subject subject = SecurityUtils.getSubject();
        try {
            subject.login(token);
            //盐加密
            String passwords = new Md5Hash(password, "Campus-shops").toString();
            login.setPassword(passwords);
            Login login1 = loginService.userLogin(login);
            session.setAttribute("userid", login1.getUserid());
            session.setAttribute("username", login1.getUsername());
            return new ResultVo(true, StatusCode.OK, "登录成功");
        } catch (UnknownAccountException e) {
            return new ResultVo(true, StatusCode.LOGINERROR, "用户名不存在");
        } catch (IncorrectCredentialsException e) {
            return new ResultVo(true, StatusCode.LOGINERROR, "密码错误");
        }
    }

    /**
     * 重置密码
     * 1.判断手机号格式是否正确
     * 2.查询手机号是否存在
     * 3.判断验证码是否有效或正确
     * 4.重置密码
     */
    @ResponseBody
    @PostMapping("/user/resetpwd")
    public ResultVo resetpwd(@RequestBody Login login, HttpSession session) {

        //获取session中的验证信息
        String email = (String) session.getAttribute("email");
        String code = (String) session.getAttribute("code");

        String username = login.getUsername();
        String password = login.getPassword();
        String vercode = login.getVercode();

        Login login1 = new Login();
        UserInfo userInfo = new UserInfo();

        //查询用户是否存在
        login1.setUsername(username);
        Login userIsExist = loginService.userLogin(login1);
        if (StringUtils.isEmpty(userIsExist)) {//用户账号不存在
            return new ResultVo(false, StatusCode.LOGINERROR, "该用户不存在!");
        }

        if (!userIsExist.getEmail().equals(email)) {//用户邮箱不对
            return new ResultVo(false, StatusCode.LOGINERROR, "请输入正确的用户邮箱!");
        }

        if (code.equalsIgnoreCase(vercode)) {//验证码正确
            //盐加密
            String passwords = new Md5Hash(password, "Campus-shops").toString();
            login1.setPassword(passwords).setId(userIsExist.getId());
            userInfo.setPassword(passwords).setUserid(userIsExist.getUserid());
            Integer integer = loginService.updateLogin(login1);
            Integer integer1 = userInfoService.UpdateUserInfo(userInfo);
            if (integer == 1 && integer1 == 1) {
                return new ResultVo(true, StatusCode.OK, "重置密码成功");
            }
            return new ResultVo(false, StatusCode.ERROR, "重置密码失败");
        }
        return new ResultVo(false, StatusCode.ERROR, "验证码错误");
    }

    /**
     * 退出登陆
     */
    @GetMapping("/user/logout")
    public String logout(HttpServletRequest request, HttpSession session) {
        String userid = (String) session.getAttribute("userid");
        String username = (String) session.getAttribute("username");
        if (StringUtils.isEmpty(userid) && StringUtils.isEmpty(username)) {
            return "redirect:/";
        }
        request.getSession().removeAttribute("userid");
        request.getSession().removeAttribute("username");
        return "redirect:/";
    }

}