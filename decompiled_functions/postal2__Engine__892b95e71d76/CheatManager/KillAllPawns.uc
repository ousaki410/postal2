Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.KillAllPawns'
function KillAllPawns()
{
	local Class aClass;

	// End:0x7E
	foreach Outer.__NFUN_313__(Class'Engine.Pawn', P)
	{
		// End:0x7D
		if(__NFUN_130__(__NFUN_258__(P.Class, aClass), __NFUN_129__(P.IsHumanControlled())))
		{
			// End:0x71
			if(__NFUN_119__(P.Controller, none))
			{
				P.Controller.__NFUN_279__();
			}
			P.__NFUN_279__();
		}		
	}	
	return;
}
