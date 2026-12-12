Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebResponse.SendStandardHeaders'
function SendStandardHeaders()
{
	local string ContentType;

	// End:0x1D
	if(__NFUN_122__(ContentType, ""))
	{
		ContentType = "text/html";
	}
	// End:0x3F
	if(__NFUN_129__(bSentResponse))
	{
		HTTPResponse("HTTP/1.1 200 OK");
	}
	HTTPHeader(__NFUN_112__("Server: UnrealEngine UWeb Web Server Build ", Connection.Level.EngineVersion));
	HTTPHeader(__NFUN_112__("Content-Type: ", ContentType));
	// End:0x11A
	if(bCache)
	{
		HTTPHeader(__NFUN_112__("Cache-Control: max-age=", string(Connection.WebServer.ExpirationSeconds)));
		HTTPHeader(__NFUN_168__("Expires:", GetHTTPExpiration(Connection.WebServer.ExpirationSeconds)));
	}
	HTTPHeader("Connection: Close");
	HTTPHeader("");
	return;
}
