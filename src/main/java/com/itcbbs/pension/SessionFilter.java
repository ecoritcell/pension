package com.itcbbs.pension;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;


import org.springframework.stereotype.Component;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Component
public class SessionFilter implements Filter{

	private static final List<String> EXCLUDED_URLS = Arrays.asList(
            "/login", "/users/validateUser", "/css/", "/js/", "/images/"
    );

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)throws IOException, ServletException {

    	System.out.println("doFilter = ");
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        
        res.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
        res.setHeader("Pragma", "no-cache"); // HTTP 1.0
        res.setDateHeader("Expires", 0); // Proxies

        
    	System.out.println("doFilter getContextPath = "+req.getContextPath());

    	 String contextPath = req.getContextPath(); 
//        String path = req.getRequestURI();
    	 String path = req.getRequestURI().substring(contextPath.length()); 
    	System.out.println("doFilter path = "+path);


        boolean isExcluded = EXCLUDED_URLS.stream().anyMatch(path::startsWith);
        boolean isLoggedIn = (session != null && session.getAttribute("loggedInUser") != null);

    	System.out.println("isExcluded = "+isExcluded);
    	System.out.println("isLoggedIn = "+isLoggedIn);

        // ✅ Case 1: User is logged in but trying to go to /login or public pages
    	if (isLoggedIn && (path.equals("/login") || path.equals("/users/validateUser"))) {
            res.sendRedirect(req.getContextPath() + "/dashboard"); // redirect to home or dashboard
            return;
        }
    	
    	// ✅ Case 2: User not logged in and trying to access protected page
        if (!isLoggedIn && !isExcluded) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // ✅ Otherwise, allow request to continue
        chain.doFilter(request, response);
    }
}
