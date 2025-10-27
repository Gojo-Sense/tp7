package ma.ws.jaxrs.entities;

import jakarta.xml.bind.annotation.XmlEnum;
import jakarta.xml.bind.annotation.XmlEnumValue;
import jakarta.xml.bind.annotation.XmlType;

@XmlType(name = "typeCompte")
@XmlEnum
public enum TypeCompte {
    @XmlEnumValue("COURANT")
    COURANT,
    @XmlEnumValue("EPARGNE")
    EPARGNE
}
