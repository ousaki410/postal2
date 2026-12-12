Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.TestInfo.TestSwitch'
function TestSwitch()
{
	local string S;

	S = "Tim";
	i = 2;
	switch(i)
	{
		// End:0x25
		case 0:
			assert(false);
			// End:0x3F
			break;
		// End:0x35
		case 2:
			B = true;
			// End:0x3F
			break;
		// End:0xFFFF
		default:
			assert(false);
			// End:0x3F
			break;
			break;
	}
	assert(B);
	switch(S)
	{
		// End:0x5B
		case "":
			assert(false);
			// End:0x7A
			break;
		// End:0x6C
		case "xyzzy":
			assert(false);
			// End:0x7A
			break;
		// End:0xFFFF
		default:
			B = false;
			// End:0x7A
			break;
			break;
	}
	assert(__NFUN_129__(B));
	__NFUN_231__("testswitch succeeded");
	return;
}
