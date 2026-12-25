start: [ignore = &blanks]
loop: comment\loop
  lab\loop tstat\loop cstat\loop nstat\loop pstat\loop
  eof\fin parsedo(error)\loop
fin: parsedo(pool)
  [equ = -2]
dump: [(equ=+2)<equwrite]/done
  parsedo(ldef)\dump
  done\dump;

comment: </*>
co1: <*/>\done
  mark char(any) done\co1;

error: mark char(nsemi)\error
  <;>\er1 eof
er1: = { *<??> };

pool: = { *<.s=.-1> * };
ldef: val symoct;

lab: [cf=equwrite] [ol=lp] parsedo(label) pe1;

label: ident <:> = { * 1 <:> };

tstat: <{> parsedo(tbody) ps1;

cstat: ccl <;> [ci=0]
cs1: parsedo(ccw) [(ci=+1)<8]\cs1;

nstat: parsedo(num) <;>;
num: number = { * 1 };

pstat: pel\pstat
ps1: <;> parsedo(xb);
pel: lab\done parsedo(elem)
pe1: [lp==ol]/done [equwrite>cf]/done
  [symwrite=*(equbot+(equwrite=cf))];

elem: prim br/done = cat;

br: </>/br1 ident = { *<ra > 1 };
br1: <\> ident = { *<rb > 1 };

prim: <=>/pr1 tref;
pr1: <[>/pr2 aexp <]>;
pr2: <<>/pr3 lit = { *<rx > 1 };
pr3: bltin\done call\done ident = { *<rc > 1 };

tref: <{>/tr1 tbody = { *<rt .+1 x> 1 };
tr1: ident = { *<rt > 1 };

tbody: <}>/tb1 = { * };
tb1: telem <}>\done tb1 = cat;

telem: <*>/te1 = { *<gx nl> };
te1: <<>/te2 lit = { *<gx > 1 };
te2: <$>/te3 number = { *<gq > 1 };
te3: number/te4 targs/te5 = { *<gp > 2 1 };
te4: ident = { *<gc > 1 };
te5: = { *<gp > 1 };

targs: <(> ta1;
ta1: targ <)>\done <,> ta1 = cat;
targ: ident = { * 1 };

/*value of a literal is its place in .s*/

lit: [ignore = &none] mark char(any)
lt1: <>>\lt2 char(any)\lt1
lt2: find/lt4
lt3: val\lt5 prev\lt3
lt4: table [*(equbot+equ+1)=v=lp]
  [lp=+symwrite-*(equbot+equ)]
lt5: octal(v) = { <.s+> 1 };
val: [(v=*(equbot+equ+1))];

number: mark [ignore = &none] char(digit) string(digit) id1;

ident: mark [ignore = &none] char(letter) string(alnum)
id1: find\id2 table
id2: getname;

bltin: [v=j] ident [ci=j] [j=v] kwd [j==ci] = { *<rf > 1 };
kwd: <mark>\done <table>\done <find>\done <prev>\done
  <getname>\done <symoct>\done <bundle>\done <eof>;

call: ident <(> ident <)> = { *<rf > 2 * 1 };

aexp: asgnx\ae1 binx = { 1 *<pl fi> };
ae1: = { 1 < fi> };

expr: asgnx\done
binx: eprim
bx1: bundle infix/done eprim = bop\bx1;

asgnx: lv asgn expr = bop;

eprim: <&>/ep1 lv = { 1 *<addr> };
ep1: <->/ep2 eprim = { 1 *<mi> };
ep2: <~>/ep3 eprim = { 1 *<cm> };
ep3: lv\done paren\done number = { *<rv > 1 };
paren: <(> expr <)>;

lv: <*>/lv1 eprim = { 1 *<indir> };
lv1: ident = { *<rm > 1 };

asgn: <=> [ignore = &none] infix/as1 = { 1 < st> };
as1: = { <as st> };

infix: <==>/in1 = { <eq> };
in1: <!=>/in2 = { <ne> };
in2: <<=>/in3 = { <le> };
in3: <>=>/in4 = { <ge> };
in4: <<<>/in5 = { <sl> };
in5: shr/in6 = { <sr> };
in6: <<>/in7 = { <lt> };
in7: <>>/in8 = { <gt> };
in8: <+>/in9 = { <ad> };
in9: <->/in10 = { <sb> };
in10: <&>/in11 = { <an> };
in11: <|>/in12 = { <or> };
in12: <^> = { <xo> };
shr: <>> <>>;

ccl: [ci=8] [cf=0]
cl0: [*(&cw+(ci=-1))=0] [ci]\cl0
  <!>/cl1 [cf = -4] [cw=o400000]
cl1: ccp cl1/done;
ccp: <<<> [ignore = &none]
cp1: shr\done ccch\cp1;
ccch: mark char(any) [v=*sbbot>>9]
  [*(&cw+(v>>4)) =| o400000>>(v&017)];
ccw: [v=*(&cw+ci)^cf] octal(v) = { * 1 };

done: ;
xb: = { < x> };
cat: { 2 1 };
bop: { 1 3 * 2 };

blanks: 0400600;0;0400000;0;0;0;0;0;   /*null, tab, newline, blank*/
digit: <<0123456789>>;
letter: <<abcdefghijklmnopqrstuvwxyz>>
  <<ABCDEFGHIJKLMNOPQRSTUVWXYZ>>;
alnum: <<0123456789>>
  <<abcdefghijklmnopqrstuvwxyz>>
  <<ABCDEFGHIJKLMNOPQRSTUVWXYZ>>;
any: !<<>>;
nsemi: !<<;>>;
none: <<>>;

v: 0;   /*value to be put out*/
lp: 1;   /*next place in literal pool*/
ol: 0;   /*lp at beginning of element*/
cf: 0;   /*complement of class; saved equwrite*/
ci: 0;   /*index of class word; saved j*/
cw: 0;0;0;0;0;0;0;0;   /*class under construction*/
