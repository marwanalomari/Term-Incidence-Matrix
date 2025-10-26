##### ATTEMPT TO SIMPLE BOOLEAN MATRIX FOR 3 TERMS IN 3 DOCS USING LIST ARRAY
##### BY MARWAN AL OMARI, LEBANESE UNIVERSITY
##### SUPERVISOR DR.MOUSTAFA AL HAJJ

print"enter the input docs you would like to search in for terms: "."\n";
print "Enter your 1st file name: ";
$filename = <>;
open(TEXT,$filename);
my $text = "";
while(<TEXT>){
		$doc1.=$_;
		chomp($doc1);
}close(TEXT);
print "Enter your 2nd file name: ";
$filename = <>;
open(TEXT,$filename);
my $text = "";
while(<TEXT>){
		$doc2.=$_;
		chomp($doc2);
}close(TEXT);
print "Enter your 3rd file name: ";
$filename = <>;
open(TEXT,$filename);
my $text = "";
while(<TEXT>){
		$doc3.=$_;
		chomp($doc3);
}close(TEXT);
####DOCUMENT TOKENIZATION, NOT NEEDED
#@docsplit = split (/\s+/, $doc);

#### QUERY TOKENIATION
print "enter a query of 3 terms: "."\n";
my $QUERY=<>;chomp($QUERY);
@querryplit = split (/\s+/, $QUERY);
@term1=();@term2=();@term3=();

##############################
#if($doc =~/$querryplit[0]/){
#push (@term1,1);
#}else{
#push (@term1,0);}
##############################
#foreach $dddd(@term1){print $dddd;}
sub TokenMatch{
	my($text,$char) = @_;
	if($text =~/$char/i){
	return 1;
	}
	return 0;	
}
#print TokenMatch($doc,"$querryplit[0]");

print "-----The Three Terms representation in 3 docs-----";
if(TokenMatch($doc1,"$querryplit[0]")==1){push (@term1,1);}else{push (@term1,0);}
if(TokenMatch($doc2,"$querryplit[0]")==1){push (@term1,1);}else{push (@term1,0);}
if(TokenMatch($doc3,"$querryplit[0]")==1){push (@term1,1);}else{push (@term1,0);}
print"\n";
print "$querryplit[0]: ";foreach $term1(@term1){print $term1};

if(TokenMatch($doc1,"$querryplit[1]")==1){push (@term2,1);}else{push (@term2,0);}
if(TokenMatch($doc2,"$querryplit[1]")==1){push (@term2,1);}else{push (@term2,0);}
if(TokenMatch($doc3,"$querryplit[1]")==1){push (@term2,1);}else{push (@term2,0);}
print"\n";
print "$querryplit[1]: ";foreach $term2(@term2){print $term2};

if(TokenMatch($doc1,"$querryplit[2]")==1){push (@term3,1);}else{push (@term3,0);}
if(TokenMatch($doc2,"$querryplit[2]")==1){push (@term3,1);}else{push (@term3,0);}
if(TokenMatch($doc3,"$querryplit[2]")==1){push (@term3,1);}else{push (@term3,0);}
print"\n";
print "$querryplit[2]: ";foreach $term3(@term3){print $term3};

