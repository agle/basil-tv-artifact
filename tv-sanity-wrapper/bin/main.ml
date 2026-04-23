

open Containers


let args = String.concat " " @@ List.map (fun s -> "'" ^ s ^ "'")@@ List.tl @@ Array.to_list Sys.argv




let () = 
  let stdout, stderr, errcode = CCUnix.call "tv-sanity --scope %s" (args)  in
  match String.trim stdout with 
    | "sat" -> 
        let stdout, stderr, errcode = CCUnix.call "tv-sanity-scoped %s" (args) in
        Printf.eprintf "%s" stderr ; Printf.printf "%s" stdout ; exit errcode
    | _ -> Printf.eprintf "%s" stderr ; Printf.printf "%s" stdout ; exit errcode

