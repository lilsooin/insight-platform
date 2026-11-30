package com.soo.linkvey;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class HelloController {

    @GetMapping("hello")
    public Model hello(Model model) {
        model.addAttribute("data", "hello!!!!!");
        return model; // 화면이름(hello.html)
    }

    
}
