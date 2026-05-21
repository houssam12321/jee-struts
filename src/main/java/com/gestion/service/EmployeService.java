package com.gestion.service;

import com.gestion.model.Employe;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;

public class EmployeService {

    private static List<Employe> employes = new ArrayList<>();
    private static AtomicLong counter = new AtomicLong(1);

    static {
        // Données initiales
        employes.add(new Employe(counter.getAndIncrement(), "Dupont", "Jean", "jean@email.com", "IT", 35000.0));
        employes.add(new Employe(counter.getAndIncrement(), "Martin", "Sophie", "sophie@email.com", "RH", 42000.0));
        employes.add(new Employe(counter.getAndIncrement(), "Bernard", "Lucas", "lucas@email.com", "Marketing", 28000.0));
    }

    public List<Employe> findAll() {
        return new ArrayList<>(employes);
    }

    public void save(Employe employe) {
        employe.setId(counter.getAndIncrement());
        employes.add(employe);
    }
    public Employe findById(Long id){
        for (Employe e : employes) {
            if (e.getId().equals(id)) {
                return e;
            }
        }
        return null;
    }
    public boolean deleteById(Long id) {
        Employe employe = findById(id);
        if (employe != null) {
            employes.remove(employe);
            return true;
        }
        return false;
    }

}
