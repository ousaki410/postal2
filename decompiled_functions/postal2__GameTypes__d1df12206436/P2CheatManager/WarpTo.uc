Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.WarpTo'
exec function WarpTo()
{
	local string Target;

	// End:0x1D
	if(__NFUN_129__(RecordCheater(__NFUN_168__("WarpTo", Target), false)))
	{
		return;
	}
	ActorClass = Class<Actor>(DynamicLoadObject(Target, Class'Core.Class'));
	// End:0x69
	foreach Outer.__NFUN_313__(ActorClass, TestActor)
	{
		HitLocation = TestActor.Location;
		// End:0x69
		break;		
	}	
	__NFUN_184__(HitLocation.Z, float(100));
	Outer.ViewTarget.__NFUN_267__(HitLocation);
	return;
}
