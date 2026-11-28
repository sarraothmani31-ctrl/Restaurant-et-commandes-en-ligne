package tn.fst.restaurant_et_commandes_en_ligne.common.exception;

public class StockInsuffisantException extends RuntimeException {
    public StockInsuffisantException(String message) {
        super(message);
    }
}
