package ma.ws.jaxrs.entities;

import jakarta.persistence.*;
import jakarta.xml.bind.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@XmlRootElement(name = "compte")
@XmlAccessorType(XmlAccessType.FIELD)
public class Compte {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @XmlElement(name = "id")
    private Long id;

    @XmlElement(name = "solde", required = true)
    private double solde;

    @Temporal(TemporalType.DATE)
    @XmlElement(name = "dateCreation")
    @XmlSchemaType(name = "date")
    private Date dateCreation;

    @Enumerated(EnumType.ORDINAL)
    @XmlElement(name = "type")
    private TypeCompte type;
}
