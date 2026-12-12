Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.PrintActionMessage'
function PrintActionMessage()
{
	local @NULL C;

	// End:0x1C
	if(__NFUN_151__(__NFUN_125__(BigMessage), 10))
	{
		UseLargeFont(C);		
	}
	else
	{
		UseHugeFont(C);
	}
	C.bCenter = false;
	C.__NFUN_464__(BigMessage, XL, YL);
	C.SetPos(__NFUN_174__(__NFUN_171__(0.5000000, __NFUN_175__(C.ClipX, XL)), float(1)), __NFUN_174__(__NFUN_175__(__NFUN_171__(0.6600000, C.ClipY), __NFUN_171__(YL, 0.5000000)), float(1)));
	C.SetDrawColor(0, 0, 0);
	C.__NFUN_465__(BigMessage, false);
	C.SetPos(__NFUN_171__(0.5000000, __NFUN_175__(C.ClipX, XL)), __NFUN_175__(__NFUN_171__(0.6600000, C.ClipY), __NFUN_171__(YL, 0.5000000)));
	C.SetDrawColor(0, 0, 255);
	C.__NFUN_465__(BigMessage, false);
	return;
}
