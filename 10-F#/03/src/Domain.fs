namespace MyApp

module Pricing =
    let addVat rate amount =
        amount * (1.0 + rate)

module Validation =
    let isPositive x = x > 0
