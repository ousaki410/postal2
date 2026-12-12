Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.KillAll'
exec function KillAll()
{
	local Class aClass;

	// End:0x22
	if(__NFUN_258__(aClass, Class'Engine.Pawn'))
	{
		KillAllPawns(Class<Pawn>(aClass));
		return;
	}
	// End:0x61
	foreach Outer.__NFUN_313__(Class'Engine.Actor', A)
	{
		// End:0x60
		if(__NFUN_258__(A.Class, aClass))
		{
			A.__NFUN_279__();
		}		
	}	
	return;
}
