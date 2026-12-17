package fr.ece.autoloc.domain;

import jakarta.persistence.*;
import java.util.Set;
import java.util.HashSet;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "equipment")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Equipment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long equipmentId;

    private String label;

    @ManyToMany(mappedBy = "equipment", fetch = FetchType.LAZY)
    private Set<Vehicle> vehicles = new HashSet<>();
}
