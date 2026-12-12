Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebResponse.SendText'
event SendText()
{
	local string Text;

	// End:0x19
	if(__NFUN_129__(bSentText))
	{
		SendStandardHeaders();
		bSentText = true;
	}
	// End:0x39
	if(bNoCRLF)
	{
		Connection.SendText(Text);		
	}
	else
	{
		Connection.SendText(__NFUN_112__(__NFUN_112__(Text, __NFUN_236__(13)), __NFUN_236__(10)));
	}
	return;
}
