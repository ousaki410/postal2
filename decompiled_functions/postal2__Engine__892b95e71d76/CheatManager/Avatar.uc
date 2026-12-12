Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.Avatar'
exec function Avatar()
{
	local string ClassName;

	NewClass = Class<Actor>(DynamicLoadObject(ClassName, Class'Core.Class'));
	// End:0xD6
	if(__NFUN_119__(NewClass, none))
	{
		// End:0xD5
		foreach Outer.__NFUN_313__(Class'Engine.Pawn', P)
		{
			// End:0xD4
			if(__NFUN_130__(__NFUN_114__(P.Class, NewClass), __NFUN_119__(P, Outer.Pawn)))
			{
				// End:0xBD
				if(__NFUN_119__(Outer.Pawn.Controller, none))
				{
					Outer.Pawn.Controller.PawnDied(Outer.Pawn);
				}
				Outer.Possess(P);
				// End:0xD5
				break;
			}			
		}		
	}
	return;
}
