package ma.ws.jaxrs.controllers;

import ma.ws.jaxrs.entities.Compte;
import ma.ws.jaxrs.repositories.CompteRepository;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
@Path("/banque")
public class CompteRestJaxRSAPI {

    @Autowired
    private CompteRepository compteRepository;

    // READ: Récupérer tous les comptes
    @Path("/comptes")
    @GET
    @Produces({MediaType.APPLICATION_JSON, MediaType.APPLICATION_XML})
    public List<Compte> getComptes() {
        return compteRepository.findAll();
    }

    // READ: Récupérer un compte par son identifiant
    @Path("/comptes/{id}")
    @GET
    @Produces({MediaType.APPLICATION_JSON, MediaType.APPLICATION_XML})
    public Response getCompte(@PathParam("id") Long id) {
        Compte compte = compteRepository.findById(id).orElse(null);
        if (compte == null) {
            return Response.status(Response.Status.NOT_FOUND)
                         .entity("Compte non trouvé avec l'ID : " + id)
                         .build();
        }
        return Response.ok(compte).build();
    }

    // CREATE: Ajouter un nouveau compte
    @Path("/comptes")
    @POST
    @Consumes({MediaType.APPLICATION_JSON, MediaType.APPLICATION_XML})
    @Produces({MediaType.APPLICATION_JSON, MediaType.APPLICATION_XML})
    public Response addCompte(Compte compte) {
        try {
            Compte savedCompte = compteRepository.save(compte);
            return Response.status(Response.Status.CREATED)
                         .entity(savedCompte)
                         .build();
        } catch (Exception e) {
            return Response.status(Response.Status.BAD_REQUEST)
                         .entity("Erreur lors de la création du compte : " + e.getMessage())
                         .build();
        }
    }

    // UPDATE: Mettre à jour un compte existant
    @Path("/comptes/{id}")
    @PUT
    @Consumes({MediaType.APPLICATION_JSON, MediaType.APPLICATION_XML})
    @Produces({MediaType.APPLICATION_JSON, MediaType.APPLICATION_XML})
    public Response updateCompte(@PathParam("id") Long id, Compte compte) {
        Compte existingCompte = compteRepository.findById(id).orElse(null);
        if (existingCompte == null) {
            return Response.status(Response.Status.NOT_FOUND)
                         .entity("Compte non trouvé avec l'ID : " + id)
                         .build();
        }

        try {
            existingCompte.setSolde(compte.getSolde());
            existingCompte.setDateCreation(compte.getDateCreation());
            existingCompte.setType(compte.getType());
            Compte updatedCompte = compteRepository.save(existingCompte);
            return Response.ok(updatedCompte).build();
        } catch (Exception e) {
            return Response.status(Response.Status.BAD_REQUEST)
                         .entity("Erreur lors de la mise à jour du compte : " + e.getMessage())
                         .build();
        }
    }

    // DELETE: Supprimer un compte
    @Path("/comptes/{id}")
    @DELETE
    @Produces({MediaType.APPLICATION_JSON, MediaType.APPLICATION_XML})
    public Response deleteCompte(@PathParam("id") Long id) {
        try {
            if (!compteRepository.existsById(id)) {
                return Response.status(Response.Status.NOT_FOUND)
                             .entity("Compte non trouvé avec l'ID : " + id)
                             .build();
            }
            compteRepository.deleteById(id);
            return Response.status(Response.Status.NO_CONTENT).build();
        } catch (Exception e) {
            return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
                         .entity("Erreur lors de la suppression du compte : " + e.getMessage())
                         .build();
        }
    }
}
