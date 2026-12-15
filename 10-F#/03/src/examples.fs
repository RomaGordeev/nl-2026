module Examples

open System
open System.IO

// Slides 3-5: control flow, loops and lazy sequences.
let grade score =
    if score >= 90 then "A"
    elif score >= 75 then "B"
    elif score >= 60 then "C"
    else "F"

let squares =
    seq {
        for i in 1L .. 1_000_000L do
            yield i * i
    }

// Slide 6: exceptions.
let safeDivide (x: int) (y: int) =
    try Some (x / y)
    with
    | :? DivideByZeroException -> None

let requirePositive x =
    if x <= 0 then invalidArg "x" "Expected a positive number"
    x

// Slide 7: self-contained binary file example.
let demoFinally () =
    let dir = Path.Combine(Path.GetTempPath(),
                           Guid.NewGuid().ToString("N"))
    let path = Path.Combine(dir, "data.bin")
    Directory.CreateDirectory(dir) |> ignore
    try
        File.WriteAllBytes(path, [| 1uy; 2uy; 3uy |])
        let stream = File.OpenRead(path)
        try
            printfn "bytes = %d" stream.Length
        finally
            stream.Dispose()
    finally
        Directory.Delete(dir, true)

let discount percent price =
    assert (percent >= 0 && percent <= 100)
    price * (100.0 - float percent) / 100.0

// Slides 11-13: generics.
let identity x = x
let pair x y = (x, y)

type Box<'T>(value: 'T) =
    member _.Value = value

type Pair<'A, 'B> = {
    First: 'A
    Second: 'B
}

let exceptionMessage<'T when 'T :> System.Exception> (ex: 'T) =
    ex.Message

let robust x =
    try if x > 0 then Ok x else Error "x <= 0"
    with ex -> Error ex.Message

let run () =
    printfn "%s" (grade 82)
    for name in [ "Ada"; "Don"; "Grace" ] do
        printfn "%s" name
    let mutable n = 3
    while n > 0 do
        printfn "%d" n
        n <- n - 1
    for i = 1 to 3 do
        printfn "%d" i
    squares |> Seq.take 3 |> Seq.iter (printfn "%d")
    printfn "10 / 0 = %A" (safeDivide 10 0)
    demoFinally ()
    printfn "discount = %.2f" (discount 20 100.0)
    printfn "%A / %A / %A" (identity 42) (identity "F#") (pair 1 "one")
    let numbers = Box<int>(42)
    let text = Box<string>("F#")
    let p: Pair<int, string> = { First = 1; Second = "one" }
    printfn "%d / %s / %A" numbers.Value text.Value p
    printfn "%s" (exceptionMessage (ArgumentException "bad value"))
    printfn "%A" (robust 3)
