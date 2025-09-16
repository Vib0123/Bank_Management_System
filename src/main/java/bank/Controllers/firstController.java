package bank.Controllers;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class firstController {
@RequestMapping("/")
public String firstpage() {
	
	return "index";
	
}
@RequestMapping("/index")
public String page() {
	
	return "index";
	
}


@RequestMapping("/Services")
public String service() {
	
	return "service";
}
@RequestMapping("/Contact")
public String Contact() {
	
	return "Contact";
}
@RequestMapping("/Login")
public String login() {
	
	return "login";

}
@RequestMapping("/User")
public String LoginUser() {
	
	return "LoginUser";
}


@RequestMapping("/transfer")
public String transfer() {
	
	return "transfer";
}
@RequestMapping("/checkbalance")
public String checkbalance() {
	
	return "checkbalance";
}




@RequestMapping("/withdrow")
public String withdrow() {
	
	return "withdrow";
}

@RequestMapping("/deposite")
public String deposite() {
	
	return "deposite";
}
@RequestMapping("/delete")
public String deleteUser() {
	
	return "deleteUser";
}





}
