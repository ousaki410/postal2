Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebRequest.DecodeFormData'
function DecodeFormData()
{
	local string Data;

	t = 0;
	i = 0;
	J0x0E:

	// End:0x163 [Loop If]
	if(__NFUN_150__(i, __NFUN_125__(Data)))
	{
		Ch = __NFUN_127__(Data, i, 1);
		switch(Ch)
		{
			// End:0x5E
			case "+":
				Token[t] = __NFUN_112__(Token[t], " ");
				// End:0x159
				break;
			// End:0x64
			case "&":
			// End:0xAA
			case "?":
				// End:0x8C
				if(__NFUN_123__(Token[0], ""))
				{
					AddVariable(Token[0], Token[1]);
				}
				Token[0] = "";
				Token[1] = "";
				t = 0;
				// End:0x159
				break;
			// End:0xE4
			case "=":
				// End:0xC5
				if(__NFUN_154__(t, 0))
				{
					t = 1;					
				}
				else
				{
					Token[t] = __NFUN_112__(Token[t], "=");
				}
				// End:0x159
				break;
			// End:0x138
			case "%":
				Token[t] = __NFUN_112__(Token[t], __NFUN_236__(__NFUN_146__(__NFUN_144__(16, GetHexDigit(__NFUN_127__(Data, __NFUN_163__(i), 1))), GetHexDigit(__NFUN_127__(Data, __NFUN_163__(i), 1)))));
				// End:0x159
				break;
			// End:0xFFFF
			default:
				Token[t] = __NFUN_112__(Token[t], Ch);
				break;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0E;
	}
	// End:0x185
	if(__NFUN_123__(Token[0], ""))
	{
		AddVariable(Token[0], Token[1]);
	}
	return;
}
