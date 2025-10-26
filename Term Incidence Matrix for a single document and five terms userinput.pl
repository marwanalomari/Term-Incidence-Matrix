# create a perl list/array of strings
@text = qw(Washington cheese pepperoni veggie sausage spinach garlic welcomes you everyday from 10 am to 5 pm);
# use the perl grep function to search the @text list for the string "pepper"
print"enter five terms you would like to search for in a doc: "."\n";
print"first term: "."\n";$term1=<>;
print"second term: "."\n";$term2=<>;
print"third term: "."\n";$term3=<>;
print"fourth term: "."\n";$term4=<>;
print"fifth term: "."\n";$term5=<>;
chomp($term1);chomp($term2);chomp($term3);chomp($term4);chomp($term5);
@term1;@term2;@term3;@term4;@term5;
@terms = ($term1,$term2,$term3,$term4,$term5);
if (@results = grep /$terms[0]\b/ig, @text){
push (@term1,1);
}else{
push (@term1,0);
}if (@results = grep /$terms[1]\b/ig, @text){
push (@term2,1);
}else{
push (@term2,0);
}if (@results = grep /$terms[2]\b/ig, @text){
push (@term3,1);
}else{
push (@term3,0);
}if (@results = grep /$terms[3]\b/ig, @text){
push (@term4,1);
}else{
push (@term4,0);
}if (@results = grep /$terms[4]\b/ig, @text){
push (@term5,1);
}else{
push (@term5,0);
}
print"results of the term incidence in text: "."\n";
foreach $term1(@term1){
	chomp ($term1);
	print "".$term1;
}
foreach $term2(@term2){
	chomp ($term2);
	print "".$term2;
}
foreach $term3(@term3){
	chomp ($term3);
	print "".$term3;
}
foreach $term4(@term4){
	chomp ($term4);
	print "".$term4;
}
foreach $term5(@term5){
	chomp ($term5);
	print "".$term5;
}
