package com.dao;

import java.util.List;

import com.Entity.Expense;
import com.HibernateUtil.HibernateUtil;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

public class ExpenseDao {
	public void saveExpense(Expense expense) {

	    EntityManager em = HibernateUtil.getEntityManager();
	    EntityTransaction et = em.getTransaction();

	    et.begin();
	    em.persist(expense);
	    et.commit();
	    em.close();
	}

	public double getTotalExpenseByUser(int userId) {

	    EntityManager em = HibernateUtil.getEntityManager();

	    Double total = (Double) em.createQuery(
	        "select sum(e.amount) from Expense e where e.user.id = :uid")
	        .setParameter("uid", userId)
	        .getSingleResult();

	    return total == null ? 0 : total;
	}
	
	public List<Expense> getExpensesByUser(int userId){
		EntityManager em = HibernateUtil.getEntityManager();
		List<Expense> list= em.createQuery(
	            "select e from Expense e where e.user.id = :uid", Expense.class)
	            .setParameter("uid", userId)
	            .getResultList();
         
		em.close();
		return list;
	}
	 public List<Object[]> getExpenseByCategory(int userId) {

	        EntityManager em = HibernateUtil.getEntityManager();

	        List<Object[]> list = em.createQuery(
	        	    "select e.category, sum(e.amount) from Expense e where e.user.id = :uid group by e.category",
	        	    Object[].class)
	        	    .setParameter("uid", userId)
	        	    .getResultList();
	        em.close(); 

	        return list;
	    }
}
