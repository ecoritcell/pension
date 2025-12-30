package com.itcbbs.pension.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itcbbs.pension.dao.User;
import com.itcbbs.pension.repository.UserRepository;

@Service
public class UserServiceImp implements UserService{

	@Autowired 
	private UserRepository ur;

	@Transactional
	public List<User> validateUser(User udao) {		
		List<User> userList = ur.fetchUsersByNameAndPassword(udao.getUsername(),udao.getUserpassword());
		System.out.println("findByUsernameAndUserpassword - " +userList);
		return userList;
	}

	@Transactional
	public List<User> getAllUser(){		
		List<User> userList = ur.getAllUsers();
		return userList;
	}
}
