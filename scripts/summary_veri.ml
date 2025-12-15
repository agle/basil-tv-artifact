
#use "topfind";;
#require "owl";;
#require "str";;
open Owl;;
module D = Dataframe;;

(***
python3 scripts/torow.py header | tee stats.csv
for i in out-*;
do
  queries=$(ls $i/*.smt2 | wc -l)
  cat $i/output | python3 scripts/torow.py $i $queries  | tee -a stats.csv
done
   *)

let read_file filename =
   let lines = ref [] in
   let chan = open_in filename in
   try
   while true; do
      lines := input_line chan :: !lines
   done; !lines
   with End_of_file ->
   close_in chan;
   List.rev !lines ;;

let pred ln =
   let rx = Str.regexp {|tv-eval-marker: \([a-z\-]+\)=\([0-9]+\)|} in
try
   let m = Str.search_forward rx ln 0 in
   let k = Str.matched_group 1 ln in
   let v = Str.matched_group 2 ln |> int_of_string in
   Some (k, v)
   with
      Not_found -> None


let reduc_stats folder =
   let fname = folder ^ "/" ^ "output" in
   let lns = read_file fname |> List.filter_map pred in
   let module SM = Map.Make(String) in
   let lns = SM.of_list lns in
   let stmts = SM.find "before-stmt-count" lns in
   let after = SM.find "after-stmt-count" lns in
   let stmt_reduction = ((stmts - after) * 100 / stmts)in
   let guards = SM.find "after-guard-total-count" lns in
   let after_guards = SM.find "after-guard-simple-count" lns in
   let guard_reduction = ((after_guards *  100 ) / guards) in
   let p u = D.pack_int_series [|u|] in
   D.make ~data:([|p stmts; p after ;p stmt_reduction; p guards; p guard_reduction|]) [|"stmts."; "stmts after"; "reduction%"; "guards"; "simp guards%"|];;


let summary (r: float array) =
   let m = Stats.mean r in
   let std = Stats.std r in
   let median = Stats.median r in
   let total = Stats.sum r in
   let hi = Stats.percentile r 95. in
   let lo = Stats.percentile r 5. in
   let p u = D.pack_float_series [|u|] in
   D.make ~data:([|p total; p m; p median; p std; p lo ; p  hi;|]) [|"total time (s)"; "mean"; "median"; "stddev"; "5th%"; "95th%"|];;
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
   let stats =  reduc_stats case in
   let rw = D.make ~data:[|D.pack_string_series [|case|]|] [|"case"|] in
   D.concat_horizontal rw (D.concat_horizontal stats @@ D.concat_horizontal outcomes times)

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
   Format.pp_set_margin (Format.std_formatter) 500;
   Owl_pretty.dataframe_to_string ~header:true ~max_col:12345 ~names:(D.get_heads summ) summ |> print_endline;
   D.to_csv ~sep:',' summ (folder ^ "/" ^ "summary.csv")

