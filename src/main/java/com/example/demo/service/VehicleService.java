package com.example.demo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.entity.Vehicle;
import com.example.demo.repository.VehicleRepository;

@Service
public class VehicleService {

    @Autowired
    private VehicleRepository repository;

    // Add Vehicle
    public Vehicle addVehicle(Vehicle vehicle) {
        return repository.save(vehicle);
    }

    // Display All Vehicles
    public List<Vehicle> getAllVehicles() {
        return repository.findAll();
    }

    // Search Vehicle
    public Vehicle getVehicleById(int id) {
        return repository.findById(id).orElse(null);
    }

    // Update Vehicle
    public Vehicle updateVehicle(int id, Vehicle vehicle) {
        if (repository.existsById(id)) {
            vehicle.setVehicleId(id);
            return repository.save(vehicle);
        }
        return null;
    }

    // Delete Vehicle
    public String deleteVehicle(int id) {
        if (repository.existsById(id)) {
            repository.deleteById(id);
            return "Vehicle Deleted Successfully";
        }
        return "Vehicle Not Found";
    }
}