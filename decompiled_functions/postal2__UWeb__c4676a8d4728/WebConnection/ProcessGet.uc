Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebConnection.ProcessGet'
function ProcessGet()
{
	local string S;

	// End:0x11
	if(__NFUN_114__(Request, none))
	{
		CreateResponseObject();
	}
	Request.RequestType = 0;
	S = __NFUN_127__(S, 4);
	J0x31:

	// End:0x52 [Loop If]
	if(__NFUN_122__(__NFUN_128__(S, 1), " "))
	{
		S = __NFUN_127__(S, 1);
		// [Loop Continue]
		goto J0x31;
	}
	i = __NFUN_126__(S, " ");
	// End:0x83
	if(__NFUN_155__(i, -1))
	{
		S = __NFUN_128__(S, i);
	}
	i = __NFUN_126__(S, "?");
	// End:0xD2
	if(__NFUN_155__(i, -1))
	{
		Request.DecodeFormData(__NFUN_127__(S, __NFUN_146__(i, 1)));
		S = __NFUN_128__(S, i);
	}
	Application = WebServer.GetApplication(S, Request.URI);
	// End:0x13E
	if(__NFUN_130__(__NFUN_119__(Application, none), __NFUN_122__(Request.URI, "")))
	{
		Response.Redirect(__NFUN_112__(S, "/"));
		Cleanup();		
	}
	else
	{
		// End:0x19A
		if(__NFUN_130__(__NFUN_114__(Application, none), __NFUN_155__(WebServer.DefaultApplication, -1)))
		{
			Response.Redirect(__NFUN_112__(WebServer.ApplicationPaths[WebServer.DefaultApplication], "/"));
			Cleanup();
		}
	}
	return;
}
