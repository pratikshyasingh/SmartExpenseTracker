package com.dao;

import com.Entity.User;
import com.HibernateUtil.HibernateUtil;

import jakarta.persistence.EntityManager;

public class LoginUser {

	public User loginUser(String email, String password) {
		EntityManager em = HibernateUtil.getEntityManager();
		
		try {
			String sql = "select * from userss where email=? and password=?";
			User user = (User) em.createNativeQuery(sql,User.class)
					    .setParameter(1, email)
					    .setParameter(2, password)
					    .getSingleResult();
			return user;
					
		}catch (Exception e) {
			return null;
		}
	}
}
