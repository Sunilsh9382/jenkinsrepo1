use strict;
use warnings;

my $customer = "Caterpillar Inc";  # Example customer name

# Improved pattern to exclude matches when the name is enclosed in <>, {}, or ()
# This pattern ensures that the customer name is not preceded or followed by any angle brackets or spaces
my $pattern = qr/(?<![\w<\{\[\(])\b\Q$customer\E\b(?![\w>\}\]\)])/i;

my $text = "Following legal requests, Robert Bosch implemented the PS Codex [Caterpillar Inc] Reporting Tool to report codex cases. ABTüR Ashok Leylandü In the case that a user selects the Workitem Type Code-Case, the field Internal Comment shall be filled with the following text:
<Ashok TEC> This tool is used to anonymous { Caterpillar Inc } Ashok Leyland to the Compliance organization and the tag are
having inside the parentesis Function check available and data check for this FC version was already conducted. Labels in EGTCond_HtgCond and EGTCond_HtgStCalc are identical with
<TYPEofCHECK> Caterpillar Inc </TYPEofCHECK>
<MODAnalyzer>https://inside-share-hosted-apps.bosch.com/DMS/GetDocumentService/Document.svc/GetDocumentURL?documentID=P15S174188-253288160-2782 </MODAnalyzer>";

# Check for matches and replace if found
if ($text =~ /$pattern/) {
    $text =~ s/(?<![<\{\[\(])\s\Q$customer\E(?!\s*[>\}\]\)])/ #Testcustomer# /g;  # Replace matched customer name with the tag
    print "Text after replacement: $text\n";
} else {
    print "No match.\n";
}