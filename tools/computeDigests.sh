#! bash
#
# computeDigests.sh
#
# script to compute the MD5 digests of Perl file for uppdating GCstar
#
#
rm list_file_digests.txt
find . -name "*.pm" | \
	while read f
    do
		echo "$f"
		#digest=`tr -d "\r" < "$f" | md5sum | sed 's/ .*//' `
		tr -d "\r" < "$f" | \
			md5sum | \
			sed "s/ .*//" | \
			sed "s,^,$f|," | \
			sed "s,^./,," >> list_file_digests.txt
		#echo "$f|$digest" >> list_file_digests.txt
	done


