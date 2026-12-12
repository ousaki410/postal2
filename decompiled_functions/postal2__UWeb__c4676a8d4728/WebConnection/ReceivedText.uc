Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebConnection.ReceivedText'
event ReceivedText()
{
	local string Text;

	ReceivedData = __NFUN_112__(ReceivedData, Text);
	// End:0x33
	if(__NFUN_151__(RawBytesExpecting, 0))
	{
		__NFUN_162__(RawBytesExpecting, __NFUN_125__(Text));
		CheckRawBytes();
		return;
	}
	// End:0x52
	if(__NFUN_122__(__NFUN_128__(ReceivedData, 1), __NFUN_236__(10)))
	{
		ReceivedData = __NFUN_127__(ReceivedData, 1);
	}
	i = __NFUN_126__(ReceivedData, __NFUN_236__(13));
	J0x63:

	// End:0xFE [Loop If]
	if(__NFUN_155__(i, -1))
	{
		S = __NFUN_128__(ReceivedData, i);
		__NFUN_165__(i);
		// End:0xA8
		if(__NFUN_122__(__NFUN_127__(ReceivedData, i, 1), __NFUN_236__(10)))
		{
			__NFUN_165__(i);
		}
		ReceivedData = __NFUN_127__(ReceivedData, i);
		ReceivedLine(S);
		// End:0xD7
		if(__NFUN_155__(int(LinkState), int(4)))
		{
			return;
		}
		// End:0xEA
		if(__NFUN_151__(RawBytesExpecting, 0))
		{
			CheckRawBytes();
			return;
		}
		i = __NFUN_126__(ReceivedData, __NFUN_236__(13));
		// [Loop Continue]
		goto J0x63;
	}
	return;
}
