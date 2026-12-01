options obs=100; /* cap input rows for the captured run */

/* mock stand-in for the ps23 survey extract: same variable names, 96 rows */
libname p '.';
data p.ps23;
  length ASTHMA_NOW $3 SMOKDAY2 $20 AGEGROUP $8 SEX $6 ADDEPEV3 $3 DECIDE $3;
  do i = 1 to 96;
    r1 = mod(i*37, 11);
    r2 = mod(i*53, 7);
    r3 = mod(i*29, 5);
    SMOKDAY2 = scan('Not at all|Some days|Every day', 1 + mod(i, 3), '|');
    AGEGROUP = scan('18-34|35-54|55+', 1 + mod(i*5, 3), '|');
    SEX = ifc(mod(i, 2)=0, 'Male', 'Female');
    ADDEPEV3 = ifc(r2 < 3, 'YES', 'NO');
    DECIDE = ifc(r3 < 2, 'YES', 'NO');
    MENTHLTH = mod(i*7, 31) + (ADDEPEV3='YES')*3;
    ASTHMA_NOW = ifc((r1 < 3) or (SMOKDAY2='Every day' and r1 < 5) or (ADDEPEV3='YES' and r1 < 4), 'YES', 'NO');
    output;
  end;
  drop i r1 r2 r3;
run;
