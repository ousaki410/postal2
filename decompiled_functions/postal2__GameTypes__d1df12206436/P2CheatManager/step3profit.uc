Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.step3profit'
exec function step3profit()
{
	local @NULL P;

	// End:0x9B
	foreach Outer.__NFUN_313__(Class'BasePeople.AWPerson', P)
	{
		// End:0x9A
		if(__NFUN_152__(P.Health, 0))
		{
			// End:0x86
			if(__NFUN_151__(P.Health, 0))
			{
				P.TakeDamage(9999, Outer.Pawn, P.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.Gibbed');
				// End:0x9A
				continue;
			}
			P.ChunkUp(9999);
		}		
	}	
	return;
}
