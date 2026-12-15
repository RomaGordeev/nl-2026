module Program

open MyApp
open MathTools

[<EntryPoint>]
let main _ =
    Examples.run ()
    printfn "VAT: %.2f" (Pricing.addVat 0.20 100.0)
    printfn "Positive: %b" (Validation.isPositive 5)
    printfn "clamp -150 = %d" (clamp -150)
    printfn "quote = %A" (Services.quote 100)
    0
