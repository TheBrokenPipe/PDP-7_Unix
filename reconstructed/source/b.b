main $(
   extrn symbol, extdef, blkend, peeksym, array, cell;
   extrn symtab, symend, nkey;
   auto o;

   symend = symtab+nkey;
   cell = array(60);
   while ((o = symbol()) != 30)
      $( peeksym = o;
      extdef();
      blkend();
      $)
$)

symbol $(
   extrn peeksym, peekc, getcc, ctab, symbuf, lookup, csym;
   extrn cval, subseq, error;
   auto b, c, i;

   if (peeksym)
      $( c = peeksym;
      peeksym = 0;
      return(c);
      $)
loop:
   c = getcc();
   b = ctab[c];
   if (b==50) goto loop;
   if (b==51)
      $( symbuf[0] = '.';
      symbuf[1] = symbuf[2] = symbuf[3] = 0;
      i = 1;
      while (b==51 ^ b==52)
         $( if (i<8)
            $( symbuf[i/2] = symbuf[i/2]*512 + c;
            i = i+1;
            $)
         c = getcc();
         b = ctab[c];
         $)
      peekc = c;
      lookup();
      if (csym[4]!=4) return(28);
      cval = csym[5];
      return(29);
      $)
   if (b==52)
      $( cval = 0;
      b = 10;
      if (c=='0') b = 8;
      while (ctab[c]==52)
         $( cval = cval*b + c-'0';
         c = getcc();
         $)
      peekc = c;
      return(27);
      $)
   if (c=='=') return(subseq('=',1,4));
   if (c=='!') return(subseq('=',17,5));
   if (c=='<')
      $( if (subseq('<',0,1)) return(11);
      return(subseq('=',7,6));
      $)
   if (c=='>')
      $( if (subseq('>',0,1)) return(10);
      return(subseq('=',9,8));
      $)
   if (c=='$')
      $( if (subseq('(',0,1)) return(18);
      if (subseq(')',0,1)) return(19);
      $)
   if (c=='/')
      $( if (subseq('*',1,0)) return(16);
com:
      c = getcc();
com1:
      if (c==04)
         $( error('*/', 0);
         return(30);
         $)
      if (c!='*') goto com;
      c = getcc();
      if (c!='/') goto com1;
      goto loop;
      $)
   if (b==55)
      $( cval = 0;
      while ((c = getcc()) != 047)
         $( if (c==012 ^ c==04) goto bad;
         cval = cval*512 + c;
         $)
      return(27);
      $)
   if (b!=53) return(b);
bad:
   error('ch', 0);
   goto loop;
$)

subseq(c, a, b) $(
   extrn getcc, peekc;

   peekc = getcc();
   if (peekc != c) return(a);
   peekc = 0;
   return(b);
$)

getcc $(
   extrn read, peekc, line;
   auto c;

   if (c = peekc)
      $( peekc = 0;
      return(c);
      $)
   c = read()&0177;
   if (c==012) line = line+1;
   return(c);
$)

lookup $(
   extrn symbuf, symtab, symend, csym, error;
   auto i;

   csym = symtab;
   while (csym<symend)
      $( if (csym[0]==symbuf[0] & csym[1]==symbuf[1])
         if (csym[2]==symbuf[2] & csym[3]==symbuf[3]) return;
      csym = csym+6;
      $)
   if (symend == symtab+300)
      $( error('>s', 0);
      csym = csym-6;
      symend = csym;
      $)
   i = 0;
   while (i<4)
      $( csym[i] = symbuf[i];
      i = i+1;
      $)
   csym[4] = csym[5] = 0;
   symend = csym+6;
$)

extdef $(
   extrn symbol, csym, cval, fsym, pname, write, number;
   extrn function, self, error, errflush, statement;
   auto o, n;

   if ((o = symbol()) != 28) goto syntax;
   fsym = csym;
   csym[4] = 2;
   pname(csym);
   write(':');
   o = symbol();
   if (o==20 ^ o==18)
      $( function(o);
      return;
      $)
   n = 0;
   if (o==22)
      $( self();
      if ((o = symbol()) == 27)
         $( n = cval;
         o = symbol();
         $)
      if (o!=23) goto syntax;
      if ((o = symbol()) == 25) goto done;
      $)
   if (o==25)
      $( write('0');
      write(012);
      return;
      $)
loop:
   if (o==27) number(cval);
   if (o==28)
      $( csym[4] = 2;
      pname(csym);
      $)
   if (o!=27 & o!=28) goto syntax;
   write(012);
   n = n-1;
   o = symbol();
   if (o==24)
      $( o = symbol();
      goto loop;
      $)
   if (o!=25) goto syntax;
done:
   if (n>0)
      $( write('.='); write('.+');
      number(n);
      write(012);
      $)
   return;
syntax:
   error('xx', 0);
   errflush(o);
   statement();
$)

self $(
   extrn write;

   write('.+');
   write('1');
   write(012);
$)

function(o) $(
   extrn write, symbol, peeksym, nauto, ncell, cell, loc, declare;
   extrn self, error, errflush, statement, gen, fsym, ploc;
   auto i;

   self();
   loc = 1;
   nauto = 2;
   ncell = 0;
   if (o==20)
      $( o = symbol();
      if (o!=21)
         $( peeksym = o;
         o = declare(1);
         $)
      if (o!=21)
         $( error('()', 0);
         errflush(o);
         $)
      o = symbol();
      $)
   peeksym = o;
   gen(' s', nauto);
   statement();
   gen(' n', 7);
   if (ncell) write('1:');
   i = 0;
   while (i<ncell)
      $( ploc(cell[i]);
      i = i+1;
      $)
$)

blkend $(
   extrn symtab, symend, nkey, cell, error;
   auto s;

   s = symtab+nkey;
   while (s<symend)
      $( if (s[4]==0) error('un', s);
      if (s[4]==3)
         if (cell[s[5]]==0) error('un', s);
      s = s+6;
      $)
   symend = symtab+nkey;
$)

declare(k) $(
   extrn symbol, csym, cval, fsym, nauto, loc, error, gen;
   auto o;

loop:
   if ((o = symbol()) != 28) return(o);
   if (csym[4])
      if (k==1 ^ csym!=fsym) error('rd', csym);
   csym[4] = k;
   o = symbol();
   if (k==1)
      $( csym[5] = nauto;
      nauto = nauto+1;
      if (o==27 & loc>1)
         $( gen(' y', csym[5]);
         nauto = nauto+cval;
         o = symbol();
         $)
      $)
   if (o==24) goto loop;
   return(o);
$)

statement $(
   extrn symbol, peeksym, peekc, getcc, ctab, csym, cval, error;
   extrn errflush, declare, gen, nauto, pexpr, expr, cell, newcell;
   extrn goff, loc, write, ploc;
   auto o, l, m;

stmt:
   o = symbol();
   if (o==25 ^ o==19) return;
   if (o==30) goto eof;
   if (o==18)
      $( while ((o = symbol()) != 19)
         $( if (o==30) goto eof;
         peeksym = o;
         statement();
         $)
      return;
      $)
   if (o==28)
      $( while (ctab[peekc = getcc()]==50) peekc = 0;
      if (peekc==':')
         $( peekc = 0;
         if (csym[4]==0) newcell(csym);
         if (csym[4]!=3 ^ cell[csym[5]]!=0) error('rd', csym);
         cell[csym[5]] = loc;
         goto stmt;
         $)
      $)
   if (o!=29)
      $( peeksym = o;
      expr(1);
      gen(' s', nauto);
      goto semi;
      $)
   if (cval==1)
      $( if ((o = declare(1)) != 25) goto syntax;
      gen(' s', nauto);
      return;
      $)
   if (cval==2)
      $( if ((o = declare(2)) != 25) goto syntax;
      return;
      $)
   if (cval==3)
      $( pexpr();
      l = goff();
      statement();
      cell[l] = loc;
      return;
      $)
   if (cval==4)
      $( m = loc;
      pexpr();
      l = goff();
      statement();
      write(' t'); write(' ');
      ploc(m);
      loc = loc+1;
      cell[l] = loc;
      return;
      $)
   if (cval==5)
      $( expr(1);
      gen(' n', 6);
      goto semi;
      $)
   if (cval==6)
      $( if ((peeksym = symbol()) == 20) pexpr();
      gen(' n', 7);
      goto semi;
      $)
   goto syntax;
semi:
   if ((o = symbol()) == 25) return;
syntax:
   error('sx', 0);
   errflush(o);
   if (peeksym==25) peeksym = 0;
   return;
eof:
   error('$)', 0);
   peeksym = 30;
$)

pexpr $(
   extrn symbol, expr, error, errflush;
   auto o;

   if ((o = symbol()) == 20)
      $( expr(1);
      if ((o = symbol()) == 21) return;
      $)
   error('()', 0);
   errflush(o);
$)

expr(p) $(
   extrn symbol, peeksym, unary, prec, gen, error;
   auto o, l, q;

   l = unary();
loop:
   o = symbol();
   if (o<17)
      $( q = prec[o];
      if (q>=p)
         $( if (o==1)
            $( if (l==0) error('lv', 0);
            q = 0;
            $)
         expr(q+1);
         gen(' b', o);
         l = 0;
         goto loop;
         $)
      $)
   peeksym = o;
   return(l);
$)

unary $(
   extrn symbol, csym, cval, expr, gen, pname, write, newcell;
   extrn ref, error, peeksym, loc, number;
   auto o, l;

   l = 0;
   o = symbol();
   if (o==15)
      $( unary();
      gen(' u', 3);
      return(1);
      $)
   if (o==3)
      $( if (unary()==0) error('lv', 0);
      gen(' u', 1);
      return(0);
      $)
   if (o==13)
      $( unary();
      gen(' u', 2);
      return(0);
      $)
   if (o==17)
      $( unary();
      gen(' u', 4);
      return(0);
      $)
   if (o==20)
      $( l = expr(1);
      if (symbol()!=21) error('()', 0);
      goto post;
      $)
   if (o==27)
      $( if (cval&0760000)
         $( gen(' n', 5);
         write(' ');
         number(cval);
         write(012);
         loc = loc+1;
         goto post;
         $)
      gen(' c', cval);
      goto post;
      $)
   if (o!=28)
      $( error('ex', 0);
      peeksym = o;
      return(1);
      $)
   l = 1;
   if (csym[4]==1)
      $( gen(' a', csym[5]);
      goto post;
      $)
   write(' x');
   if (csym[4]==2)
      $( write(' ');
      pname(csym);
      write(012);
      loc = loc+1;
      goto post;
      $)
   if (csym[4]==0) newcell(csym);
   ref(csym[5]);
post:
   o = symbol();
   if (o==22)
      $( expr(1);
      if (symbol()!=23) error('[]', 0);
      gen(' n', 4);
      l = 1;
      goto post;
      $)
   if (o==20)
      $( l = 0;
      if ((o = symbol()) == 21)
         $( gen(' n', 1);
         goto post;
         $)
      peeksym = o;
      gen(' n', 2);
arg:
      expr(1);
      if ((o = symbol()) == 24) goto arg;
      if (o!=21) error('()', 0);
      gen(' n', 3);
      goto post;
      $)
   peeksym = o;
   return(l);
$)

newcell(s) $(
   extrn ncell, cell, error;

   if (ncell==60)
      $( error('>i', 0);
      ncell = 0;
      $)
   cell[ncell] = 0;
   if (s)
      $( s[4] = 3;
      s[5] = ncell;
      $)
   ncell = ncell+1;
   return(ncell-1);
$)

goff $(
   extrn newcell, write, ref;
   auto l;

   l = newcell(0);
   write(' f');
   ref(l);
   return(l);
$)

ref(l) $(
   extrn write, number, loc;

   write(' 1');
   write('f+');
   number(l);
   write(012);
   loc = loc+1;
$)

ploc(n) $(
   extrn fsym, pname, write, number;

   pname(fsym);
   write('+');
   number(n);
   write(012);
$)

gen(o, n) $(
   extrn write, number, loc;

   write(o);
   write(' ');
   number(n);
   write(012);
   loc = loc+1;
$)

pname(s) $(
   extrn write;

   write(s[0]);
   write(s[1]);
   write(s[2]);
   write(s[3]);
$)

number(n) $(
   extrn write;
   auto a;

   if (a = n/8) number(a);
   if (a==0) write('0');
   if (n) write(n%8 + '0');
$)

error(c, s) $(
   extrn write, flush, fout, pname, number, line;
   auto f;

   flush();
   f = fout;
   fout = 1;
   write(c);
   write(' ');
   if (s)
      $( pname(s);
      write(' ');
      $)
   number(line);
   write(012);
   flush();
   fout = f;
$)

errflush(o) $(
   extrn symbol, peeksym;

   while (o!=25 & o!=18 & o!=19 & o!=30) o = symbol();
   peeksym = o;
$)

peeksym;
peekc;
line 1;
csym;
cval;
fsym;
loc;
nauto;
ncell;
cell;
nkey 36;
prec[] 0,1,2,3,4,4,5,5,5,5,6,6,7,7,8,8,8;
symbuf[4];
ctab[]
   50,53,53,53,30,53,53,53,53,50,50,50,50,50,53,53,
   53,53,53,53,53,53,53,53,53,53,53,53,53,53,53,53,
   50,17,53,53,53,14, 3,55,20,21,15,12,24,13,53,16,
   52,52,52,52,52,52,52,52,52,52,26,25, 7, 1, 9,53,
   53,51,51,51,51,51,51,51,51,51,51,51,51,51,51,51,
   51,51,51,51,51,51,51,51,51,51,51,22,53,23, 2,53,
   53,51,51,51,51,51,51,51,51,51,51,51,51,51,51,51,
   51,51,51,51,51,51,51,51,51,51,51,53,53,53,53,50;
symend;
symtab[300]
   '.a','ut','o',0,4,1,
   '.e','xt','rn',0,4,2,
   '.i','f',0,0,4,3,
   '.w','hi','le',0,4,4,
   '.g','ot','o',0,4,5,
   '.r','et','ur','n',4,6;
