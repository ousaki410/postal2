Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.Summon'
exec function Summon()
{
	local string ClassName;

	NewClass = Class<Actor>(DynamicLoadObject(ClassName, Class'Core.Class'));
	// End:0x102
	if(__NFUN_130__(__NFUN_119__(NewClass, none), RecordCheater(__NFUN_168__("Summon", string(NewClass)))))
	{
		// End:0x76
		if(__NFUN_119__(Outer.Pawn, none))
		{
			SpawnLoc = Outer.Pawn.Location;			
		}
		else
		{
			SpawnLoc = Outer.Location;
		}
		SpawnedActor = Outer.__NFUN_278__(NewClass,,, __NFUN_215__(__NFUN_215__(SpawnLoc, __NFUN_213__(float(72), Vector(Outer.Rotation))), __NFUN_212__(vect(0.0000000, 0.0000000, 1.0000000), float(15))));
		// End:0x102
		if(__NFUN_130__(__NFUN_119__(SpawnedActor, none), __NFUN_119__(FPSPawn(SpawnedActor), none)))
		{
			AddController(FPSPawn(SpawnedActor));
		}
	}
	return;
}
