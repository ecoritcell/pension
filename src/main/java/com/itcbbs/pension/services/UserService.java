package com.itcbbs.pension.services;

import java.util.List;

import com.itcbbs.pension.dao.User;

public interface UserService {

	public List<User> validateUser(User udao);
	public List<User> getAllUser();
}
