Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebRequest.ProcessHeaderString'
function ProcessHeaderString()
{
	local string S;

	// End:0x83
	if(__NFUN_124__(__NFUN_128__(S, 21), "Authorization: Basic "))
	{
		S = DecodeBase64(__NFUN_127__(S, 21));
		i = __NFUN_126__(S, ":");
		// End:0x80
		if(__NFUN_155__(i, -1))
		{
			Username = __NFUN_128__(S, i);
			Password = __NFUN_127__(S, __NFUN_146__(i, 1));
		}		
	}
	else
	{
		// End:0xB7
		if(__NFUN_124__(__NFUN_128__(S, 16), "Content-Length: "))
		{
			ContentLength = int(__NFUN_127__(S, 16));			
		}
		else
		{
			// End:0xE4
			if(__NFUN_124__(__NFUN_128__(S, 14), "Content-Type: "))
			{
				ContentType = __NFUN_127__(S, 14);
			}
		}
	}
	return;
}
