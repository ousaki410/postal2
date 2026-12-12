Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebConnection.EndOfHeaders'
function EndOfHeaders()
{
	// End:0x2D
	if(__NFUN_114__(Response, none))
	{
		CreateResponseObject();
		Response.HTTPError(400);
		Cleanup();
		return;
	}
	// End:0x54
	if(__NFUN_114__(Application, none))
	{
		Response.HTTPError(404);
		Cleanup();
		return;
	}
	// End:0xAE
	if(__NFUN_130__(__NFUN_155__(Request.ContentLength, 0), __NFUN_154__(int(Request.RequestType), int(1))))
	{
		RawBytesExpecting = Request.ContentLength;
		__NFUN_162__(RawBytesExpecting, __NFUN_125__(ReceivedData));
		CheckRawBytes();		
	}
	else
	{
		// End:0xFC
		if(Application.PreQuery(Request, Response))
		{
			Application.Query(Request, Response);
			Application.PostQuery(Request, Response);
		}
		Cleanup();
	}
	return;
}
