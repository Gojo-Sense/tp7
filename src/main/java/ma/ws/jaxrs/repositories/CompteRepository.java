package ma.ws.jaxrs.repositories;

import ma.ws.jaxrs.entities.Compte;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CompteRepository extends JpaRepository<Compte, Long> {
    // Les méthodes héritées de JpaRepository :
    // findAll() : List<Compte>
    // findById(Long id) : Optional<Compte>
    // save(Compte compte) : Compte
    // deleteById(Long id) : void
    // etc.
}
