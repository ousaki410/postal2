Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebServer.Destroyed'
event Destroyed()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x7C [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0x72
		if(__NFUN_119__(ApplicationObjects[i], none))
		{
			ApplicationObjects[i].Cleanup();
			ApplicationObjects[i].Level = none;
			ApplicationObjects[i].WebServer = none;
			ApplicationObjects[i] = none;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	super(Actor).Destroyed();
	return;
}
