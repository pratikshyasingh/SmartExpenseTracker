package com.dao;

import com.Entity.User;
import com.HibernateUtil.HibernateUtil;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

public class UsersDao {
public void saveUser(User user) {
	EntityManager em = HibernateUtil.getEntityManager();
	EntityTransaction et = em.getTransaction();
	et.begin();
	em.persist(user);
	et.commit();
	
}
}
