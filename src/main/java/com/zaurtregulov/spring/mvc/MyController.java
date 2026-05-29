package com.zaurtregulov.spring.mvc;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.validation.Valid;



@Controller
@RequestMapping("/employee")
public class MyController {
    @RequestMapping("/")
    public String MyController() {
      return "ferst-view";
    }
    @RequestMapping("/askDetails")
    public String askEmloyeeDetails(Model model){
        model.addAttribute("employee", new Employee());
        return "ask-emp-details-view";
    }

    @RequestMapping(value = "/showDetails", method = RequestMethod.POST)
public String showEmployeeDetails(@Valid @ModelAttribute("employee") Employee emp,
                                  BindingResult bindingResult){
        if(bindingResult.hasErrors()){
            return "ask-emp-details-view";
        }
        else {
            return "show-employee-details-view";
        }



}
}

