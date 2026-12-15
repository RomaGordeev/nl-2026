module MathTools

let private normalize x = abs x

let clamp x =
    min 100 (normalize x)
