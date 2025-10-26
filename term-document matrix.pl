# StopWords.pl
# This program eliminates stop words and computes the term-document matrix
# a key part is to tabulate the indicator/count of every term - usually a word
# it may then be used to find groupings of words that create content
# This would be done in a separate program
# Usage: termdata.pl <datafile> <outputfile>

$TheFile = "Top2Iss.txt";
$Outp1 = "OutInd1.txt";
open(MYDATA, $TheFile ) or die("Error: cannot open file");
open(OUTP1, ">OutInd1.txt") or die("Cannot open file for writing\n");
open(OUTP2, ">OutTerms.txt") or die("Cannot open file for writing\n");
# read in the file each line and create hash of words
# create grand dictionary of all words
# initialize line counter
$i=0;
while (<MYDATA> ){
chomp($_);
s/[-.?!"()'{}&;]//g;
s/^ //g;
s/,//g;
s/\d/ /g;
s/(\sof\s)/ /g;
s/(\sto\s)/ /g;
s/(\sthe\s)/ /g;
s/(\sand\s)/ /g;
s/(\sin\s)/ /g;
s/(The\s)/ /g;
s/(\sfor\s)/ /g;
s/(\as\s)/ /g;
s/(A\s)/ /g;
s/(\sin\s)/ /g;
s/(\swith\s)/ /g;
s/(\san\s)/ /g;
s/(\swith\s)/ /g;
s/(\sare\s)/ /g;
s/(\sthey\s)/ /g;
s/(\sthan\s)/ /g;
s/(\sas\s)/ /g;
s/(\sby\s)/ /g;
s/\s+/ /g;
if (not /^$/) { #ignore empty lines
@words = split(/ /);
foreach $word (@words) {
++$response[$i]{lc($word)};
++$granddict{lc($word)};
}
++$i;
}
}
$nlines = $i-1;
for $i (0..$nlines) {
foreach $word (keys %granddict) {
if (exists($response[$i]{$word}))
{
++$ indicator[$i]{$word}; }
else
{
$indicator[$i]{$word}=0;
}
print OUTP1 "$indicator[$i]{$word},";
}
print OUTP1 "\n";
}
foreach $word (keys %granddict) {
print OUTP2 "$word,$granddict{$word}\n";
}
# close the files
close MYDATA;
close OUTP1;
close OUTP2