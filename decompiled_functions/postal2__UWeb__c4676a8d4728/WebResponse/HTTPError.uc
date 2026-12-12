Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebResponse.HTTPError'
function HTTPError()
{
	local int ErrorNum;

	switch(ErrorNum)
	{
		// End:0xDA
		case 400:
			HTTPResponse("HTTP/1.1 400 Bad Request");
			SendText("<TITLE>400 Bad Request</TITLE><H1>400 Bad Request</H1>If you got this error from a standard web browser, please mail jack@epicgames.com and submit a bug report.");
			// End:0x217
			break;
		// End:0x179
		case 401:
			HTTPResponse("HTTP/1.1 401 Unauthorized");
			HTTPHeader(__NFUN_112__(__NFUN_112__("WWW-authenticate: basic realm=\"", Data), "\""));
			SendText("<TITLE>401 Unauthorized</TITLE><H1>401 Unauthorized</H1>");
			// End:0x217
			break;
		// End:0x211
		case 404:
			HTTPResponse("HTTP/1.1 404 Object Not Found");
			SendText("<TITLE>404 File Not Found</TITLE><H1>404 File Not Found</H1>The URL you requested was not found.");
			// End:0x217
			break;
		// End:0xFFFF
		default:
			// End:0x217
			break;
			break;
	}
	return;
}
