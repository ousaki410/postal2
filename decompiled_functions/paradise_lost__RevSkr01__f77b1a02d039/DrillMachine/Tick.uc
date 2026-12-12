Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:229 Names Offset:64 Exports Count:111 Exports Offset:21970 Imports Count:92 Imports Offset:21161
GUID:D0390EC149925878BD90B2ADAE8E6858
Generations Count:1
Performing command: 'obj decompile RevSkr01.DrillMachine.Tick'
function Tick()
{
	local float DeltaTime;

	super.Tick(DeltaTime);
	// End:0x73
	if(__NFUN_130__(__NFUN_130__(Drilling, __NFUN_176__(Drate, DMaxRate)), __NFUN_177__(Level.TimeSeconds, __NFUN_174__(DlastTime, 0.1000000))))
	{
		__NFUN_184__(Drate, 0.0500000);
		__NFUN_260__('Drilling', Drate);
		DlastTime = Level.TimeSeconds;
	}
	// End:0xE6
	if(Drilling)
	{
		// End:0xE5
		foreach __NFUN_310__(Class'Engine.Actor', A, CollisionRadius)
		{
			// End:0xE4
			if(__NFUN_130__(__NFUN_119__(A, none), __NFUN_119__(Pawn(A), none)))
			{
				A.TakeDamage(10, Instigator, A.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.Crushed');
			}			
		}		
	}
	return;
}
