Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebServer.GainedChild'
event GainedChild()
{
	local @NULL C;

	super(Actor).GainedChild(C);
	__NFUN_165__(ConnectionCount);
	// End:0x80
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(MaxConnections, 0), __NFUN_151__(ConnectionCount, MaxConnections)), __NFUN_154__(int(LinkState), int(2))))
	{
		__NFUN_231__("WebServer: Too many connections - closing down Listen.");
		Close();
	}
	return;
}
