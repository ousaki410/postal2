Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebResponse.Redirect'
function Redirect()
{
	local string URL;

	HTTPResponse("HTTP/1.1 302 Document Moved");
	HTTPHeader(__NFUN_112__("Location: ", URL));
	SendText("<head><title>Document Moved</title></head>");
	SendText(__NFUN_112__(__NFUN_112__("<body><h1>Object Moved</h1>This document may be found <a HREF=\"", URL), "\">here</a>."));
	return;
}
