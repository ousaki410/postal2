Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.PropBreaker'
exec function PropBreaker()
{
	local @NULL pb;

	// End:0x1B
	if(__NFUN_129__(RecordCheater("PropBreaker", false)))
	{
		return;
	}
	// End:0x46
	foreach Outer.__NFUN_313__(Class'FX.PropBreakable', pb)
	{
		pb.Trigger(none, none);		
	}	
	// End:0x72
	foreach Outer.__NFUN_313__(Class'FX.KActorExplodable', ka)
	{
		ka.Trigger(none, none);		
	}	
	// End:0xD8
	foreach Outer.__NFUN_313__(Class'Postal2Game.DoorMover', dm)
	{
		dm.TakeDamage(int(dm.Health), none, dm.Location, vect(0.0000000, 0.0000000, 0.0000000), dm.DamagedBy[0]);		
	}	
	return;
}
