namespace MyApp

module Services =
    let quote amount =
        if Validation.isPositive amount then
            Some (Pricing.addVat 0.20 (float amount))
        else None
