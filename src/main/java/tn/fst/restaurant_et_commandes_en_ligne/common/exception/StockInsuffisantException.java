package tn.fst.restaurant_et_commandes_en_ligne.common.exception;

public class StockInsuffisantException extends ConflictException {
    public StockInsuffisantException(String message) {
        super(message);
    }
}