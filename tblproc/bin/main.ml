open Owl
module D = Dataframe

let read_file filename =
  let lines = ref [] in
  let chan = open_in filename in
  try
    while true do
      lines := input_line chan :: !lines
    done;
    !lines
  with End_of_file ->
    close_in chan;
    List.rev !lines

let pred ln =
  let rx = Str.regexp {|tv-eval-marker: \([a-z\-]+\)=\([0-9]+\)|} in
  try
    let _ = Str.search_forward rx ln 0 in
    let k = Str.matched_group 1 ln in
    let v = Str.matched_group 2 ln |> int_of_string in
    Some (k, v)
  with Not_found -> None

let reduc_stats folder =
  let fname = folder ^ "/" ^ "output" in
  let lns = read_file fname |> List.filter_map pred in
  let module SM = Map.Make (String) in
  let lns = SM.of_seq (List.to_seq lns) in
  let stmts = SM.find "before-stmt-count" lns in
  let after = SM.find "after-stmt-count" lns in
  let stmt_reduction = (stmts - after) * 100 / stmts in
  let guards = SM.find "after-guard-total-count" lns in
  let after_guards = SM.find "after-guard-simple-count" lns in
  let guard_reduction = after_guards * 100 / guards in
  let p u = D.pack_int_series [| u |] in
  D.make
    ~data:[| p stmts; p after; p stmt_reduction; p guards; p guard_reduction |]
    [| "stmts."; "stmts after"; "reduction%"; "guards"; "simp guards%" |]

let summary (r : float array) =
  let m = Stats.mean r in
  let std = Stats.std r in
  let median = Stats.median r in
  let total = Stats.sum r /. 60. /. 60. in
  let hi = Stats.percentile r 95. in
  let lo = Stats.percentile r 5. in
  let p u = D.pack_float_series [| u |] in
  D.make
    ~data:[| p total; p m; p median; p std; p lo; p hi |]
    [|
      "total time (h)";
      "mean (s)";
      "median (s)";
      "stddev (s)";
      "5th% (s)";
      "95th% (s)";
    |]

(* val summary : float array -> D.t = <fun> *)

let count x =
  let x = Array.to_list x in
  let unsat = List.filter (fun i -> i = "unsat") x in
  let sat = List.filter (fun i -> i = "sat") x in
  let unknown = List.filter (fun i -> i <> "sat" && i <> "unsat") x in
  let p u = D.pack_int_series [| List.length u |] in
  let total = List.length x in
  D.make
    ~data:[| D.pack_int_series [| total |]; p unsat; p sat; p unknown |]
    [| "queries"; "unsat"; "sat"; "unknown" |]

let runscript n =
  let inp = Unix.open_process_in n in
  let r = In_channel.input_all inp in
  In_channel.close inp;
  r

let tbl case d =
  let failcount =
    let totfail =
      Printf.sprintf
        "cat %s/tv_veri_result.csv | grep 'smt2' | sed -E 's/\\.\\/(.*)/\\1/' \
         | grep -v 'unsat' | cut -d'/' -f 2 | sed -E 's/(.*)-split.*/\\1/' | \
         sed -E \
         's/(GuardCleanup|CopyProp|Parameters|DSA|AssumeCallPreserved|simplifyCFG)-(.*)/\\2/' \
         | sort | uniq | wc -l"
        case
    in
    let ton =
      Printf.sprintf
        "cat %s/tv_veri_result.csv | grep 'smt2' | sed -E 's/\\.\\/(.*)/\\1/' \
         | cut -d'/' -f 2 | sed -E 's/(.*)-split.*/\\1/' | sed -E \
         's/(GuardCleanup|CopyProp|Parameters|DSA|AssumeCallPreserved|simplifyCFG)-(.*)/\\2/' \
         | sort | uniq | wc -l"
        case
    in
    let totfail = runscript totfail |> String.trim in
    let ton = runscript ton |> String.trim in
    let n = Printf.sprintf "%s/%s" totfail ton in
    D.make ~data:[| D.pack_string_series [| n |] |] [| "T.O. proc/procs" |]
  in
  let times =
    D.get_col_by_name d "time" |> function
    | D.Float_Series arr -> summary arr
    | _ -> assert false
  in
  let outcomes =
    D.get_col_by_name d "outcome" |> function
    | D.String_Series arr -> count arr
    | _ -> assert false
  in
  let stats = reduc_stats case in
  let rw = D.make ~data:[| D.pack_string_series [| case |] |] [| "case" |] in
  D.concat_horizontal rw
    (D.concat_horizontal stats
    @@ D.concat_horizontal (D.concat_horizontal outcomes times) failcount)

(* - : D.t =

  +-------------+-----------+-------------+------------+-------------
            mean      median        stddev          5th          95th
  +-------------+-----------+-------------+------------+-------------
R0 75.2988856906 0.285696931 261.684726699 0.0347810105 526.584864146 *)

let input_files = ref []

let () =
  let spec = [] in
  let usage_msg = "tblproc [files]" in
  let anon_fun filename = input_files := filename :: !input_files in
  Arg.parse spec anon_fun usage_msg;
  Printexc.record_backtrace true;
  assert (not @@ (!input_files = [])) (* must provide input folders *);
  let xs =
    List.map
      (fun folder ->
        let file = "tv_veri_result.csv" in
        let fname = folder ^ "/" ^ file in
        assert (Sys.file_exists fname);
        let d = D.of_csv ~head:[| "case"; "size"; "outcome"; "time" |] fname in
        let summ = tbl folder d in
        Owl_pretty.dataframe_to_string ~header:true ~max_col:12345
          ~names:(D.get_heads summ) summ
        |> print_endline;
        D.to_csv ~sep:',' summ (folder ^ "/" ^ "summary.csv");
        summ)
      !input_files
  in
  let df =
    match xs with
    | h :: tl -> List.fold_left Dataframe.concat_vertical h tl
    | _ -> failwith "no"
  in
  Owl_pretty.dataframe_to_string ~header:true ~max_col:12345
    ~names:(D.get_heads df) df
  |> print_endline;
  D.to_csv ~sep:',' df "summary.csv";
  ()

(*  Format.pp_set_margin Format.std_formatter 500;

  Owl_pretty.dataframe_to_string ~header:true ~max_col:12345
    ~names:(D.get_heads summ) summ
  |> print_endline;
  D.to_csv ~sep:',' summ (folder ^ "/" ^ "summary.csv") *)
