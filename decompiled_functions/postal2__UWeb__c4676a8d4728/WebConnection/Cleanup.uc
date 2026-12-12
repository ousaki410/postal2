Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebConnection.Cleanup'
function Cleanup()
{
	// End:0x12
	if(__NFUN_119__(Request, none))
	{
		Request = none;
	}
	// End:0x34
	if(__NFUN_119__(Response, none))
	{
		Response.Connection = none;
		Response = none;
	}
	// End:0x46
	if(__NFUN_119__(Application, none))
	{
		Application = none;
	}
	Close();
	return;
}
