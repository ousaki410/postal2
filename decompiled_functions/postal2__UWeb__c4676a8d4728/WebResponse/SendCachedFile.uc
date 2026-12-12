Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebResponse.SendCachedFile'
function SendCachedFile()
{
	local string FileName;

	// End:0x1F
	if(__NFUN_129__(bSentText))
	{
		SendStandardHeaders(ContentType, true);
		bSentText = true;
	}
	IncludeUHTM(FileName);
	return;
}
