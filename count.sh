for i in out-basilbenchcntlm-nodukcntlm-nodukgts/Guard*.il;  do
    gs="$(cat $i | grep guard | wc -l)";
    cp="$(cat $(echo "$i" | sed  -E 's/GuardCleanup/CopyProp/g') | grep guard | wc -l)";
    [[ $gs != $cp ]] && echo "$cp != $gs ; $i"
done

