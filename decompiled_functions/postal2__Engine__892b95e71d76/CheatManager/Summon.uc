Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.Summon'
exec function Summon()
{
	local string ClassName;

	__NFUN_231__(__NFUN_112__("Fabricate ", ClassName));
	NewClass = Class<Actor>(DynamicLoadObject(ClassName, Class'Core.Class'));
	// End:0xC8
	if(__NFUN_119__(NewClass, none))
	{
		// End:0x6F
		if(__NFUN_119__(Outer.Pawn, none))
		{
			SpawnLoc = Outer.Pawn.Location;			
		}
		else
		{
			SpawnLoc = Outer.Location;
		}
		Outer.__NFUN_278__(NewClass,,, __NFUN_215__(__NFUN_215__(SpawnLoc, __NFUN_213__(float(72), Vector(Outer.Rotation))), __NFUN_212__(vect(0.0000000, 0.0000000, 1.0000000), float(15))));
	}
	return;
}
