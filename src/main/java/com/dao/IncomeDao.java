package com.dao;

import com.Entity.Income;
import com.HibernateUtil.HibernateUtil;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

public class IncomeDao {
  public void saveIncome(Income income) {
	  EntityManager em = HibernateUtil.getEntityManager();
	  EntityTransaction et = em.getTransaction();
	  et.begin();
	  em.persist(income);
	  et.commit();
	  
  }
  public double getTotalIncomeByUser(int userId) {
	  EntityManager em = HibernateUtil.getEntityManager();
	  
	  Double total = (Double) em.createQuery(
		        "select sum(i.amount) from Income i where i.user.id = :uid")
		        .setParameter("uid", userId)
		        .getSingleResult();

		    return total == null ? 0 : total;
  }
}
