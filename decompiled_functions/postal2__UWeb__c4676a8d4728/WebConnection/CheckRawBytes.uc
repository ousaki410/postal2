Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebConnection.CheckRawBytes'
function CheckRawBytes()
{
	// End:0x10D
	if(__NFUN_152__(RawBytesExpecting, 0))
	{
		// End:0x9D
		if(__NFUN_129__(__NFUN_124__(Request.ContentType, "application/x-www-form-urlencoded")))
		{
			__NFUN_231__(__NFUN_112__("WebConnection: Unknown form data content-type: ", Request.ContentType));
			Response.HTTPError(400);			
		}
		else
		{
			Request.DecodeFormData(ReceivedData);
			// End:0xFF
			if(Application.PreQuery(Request, Response))
			{
				Application.Query(Request, Response);
				Application.PostQuery(Request, Response);
			}
			ReceivedData = "";
		}
		Cleanup();
	}
	return;
}
