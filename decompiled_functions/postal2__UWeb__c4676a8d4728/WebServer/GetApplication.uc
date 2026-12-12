Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebServer.GetApplication'
function GetApplication()
{
	local string URI;

	SubURI = "";
	i = 0;
	J0x0F:

	// End:0xAE [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0xA4
		if(__NFUN_123__(ApplicationPaths[i], ""))
		{
			L = __NFUN_125__(ApplicationPaths[i]);
			// End:0xA4
			if(__NFUN_130__(__NFUN_122__(__NFUN_128__(URI, L), ApplicationPaths[i]), __NFUN_132__(__NFUN_154__(__NFUN_125__(URI), L), __NFUN_122__(__NFUN_127__(URI, L, 1), "/"))))
			{
				SubURI = __NFUN_127__(URI, L);
				return ApplicationObjects[i];
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	return none;
	return;
}
