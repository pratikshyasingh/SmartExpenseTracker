package com.HibernateUtil;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class HibernateUtil {
private static EntityManagerFactory emf;
static {
	emf=Persistence.createEntityManagerFactory("pratu");
}

public static EntityManager getEntityManager() {
	return emf.createEntityManager();
}
}
