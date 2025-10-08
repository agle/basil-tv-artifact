#require "owl";;
open Owl;;
module D = Dataframe;;

let summary (r: float array) = 
   let m = Stats.mean r in
   let std = Stats.std r in
   let median = Stats.median r in
   let hi = Stats.percentile r 95. in
   let lo = Stats.percentile r 5. in 
   let p u = D.pack_float_series [|u|] in 
   D.make ~data:([|p m; p median; p std; p lo ; p  hi;|]) [|"mean"; "median"; "stddev"; "5th%"; "95th%"|];;
(* val summary : float array -> D.t = <fun> *)


let count x = 
   let x = Array.to_list x in
   let unsat = List.filter (fun i -> i = "unsat") x in
   let sat = List.filter (fun i -> i = "sat") x in
   let unknown = List.filter (fun i -> i <> "sat" && i <> "unsat") x in
   let p u = D.pack_int_series [|List.length u|] in 
   let total = List.length x in
   D.make ~data:([| D.pack_int_series [|total|]; p unsat; p sat; p unknown|]) [|"queries"; "unsat"; "sat"; "unknown";|];;

let tbl case d = 
   let times = D.get_col_by_name d "time" |> function D.Float_Series arr -> summary arr | _ -> (assert false) in
   let outcomes = D.get_col_by_name d "outcome" |> function D.String_Series arr -> count arr | _ -> (assert false)in
   let rw = D.make ~data:[|D.pack_string_series [|case|]|] [|"case"|] in
   D.concat_horizontal rw @@ D.concat_horizontal outcomes times

(* - : D.t =

  +-------------+-----------+-------------+------------+-------------
            mean      median        stddev          5th          95th 
  +-------------+-----------+-------------+------------+-------------
R0 75.2988856906 0.285696931 261.684726699 0.0347810105 526.584864146 *)


let () = 
   let folder = Sys.argv.(1) in
   let file = "tv_veri_result.csv" in
   let fname = folder ^ "/" ^ file in
   assert (Sys.file_exists fname) ;
   let d = D.of_csv ~head:[|"case"; "size"; "outcome"; "time"|] fname in
      let summ = (tbl folder d)  in
   Owl_pretty.pp_dataframe Format.std_formatter summ;
   D.to_csv ~sep:',' summ (folder ^ "/" ^ "summary.csv")

