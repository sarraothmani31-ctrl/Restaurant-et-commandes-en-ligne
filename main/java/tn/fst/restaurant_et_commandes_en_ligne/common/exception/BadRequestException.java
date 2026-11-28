package tn.fst.restaurant_et_commandes_en_ligne.common.exception;

public class BadRequestException extends RuntimeException {
    public BadRequestException(String message) {
        super(message);
    }
}
