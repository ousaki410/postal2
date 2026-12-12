Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.HtmlEncode'
function HtmlEncode()
{
	local string src;

	Encoded = "";
	P = __NFUN_126__(src, "<");
	J0x18:

	// End:0x69 [Loop If]
	if(__NFUN_155__(P, -1))
	{
		Encoded = __NFUN_112__(__NFUN_128__(src, P), "&lt;");
		src = __NFUN_127__(src, __NFUN_146__(P, 1));
		P = __NFUN_126__(src, "<");
		// [Loop Continue]
		goto J0x18;
	}
	src = __NFUN_112__(Encoded, src);
	Encoded = "";
	P = __NFUN_126__(src, ">");
	J0x93:

	// End:0xE4 [Loop If]
	if(__NFUN_155__(P, -1))
	{
		Encoded = __NFUN_112__(__NFUN_128__(src, P), "&gt;");
		src = __NFUN_127__(src, __NFUN_146__(P, 1));
		P = __NFUN_126__(src, ">");
		// [Loop Continue]
		goto J0x93;
	}
	src = __NFUN_112__(Encoded, src);
	return src;
	return;
}
