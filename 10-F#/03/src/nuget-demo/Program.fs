module Program

open Newtonsoft.Json

[<EntryPoint>]
let main _ =
    printfn "%s" (JsonConvert.SerializeObject([1; 2; 3]))
    0
