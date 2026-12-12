Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.Bump'
event Bump()
{
	local @NULL Other;

	// End:0xFF
	if(__NFUN_132__(IsPerformingDash(), IsFallingDownFromFlashbang()))
	{
		// End:0x99
		if(__NFUN_119__(SlimBitchCake(Other), none))
		{
			bCakeHit = true;
			__NFUN_165__(CakesCrashedInto);
			// End:0x55
			if(__NFUN_179__(__NFUN_172__(float(CakesCrashedInto), float(CakesForTakedown)), 0.5000000))
			{
				bFinisherUnlocked = true;
			}
			SlimBitchCake(Other).BlowThisUp(0, Pawn.Location, __NFUN_212__(Pawn.Velocity, Pawn.Mass));			
		}
		else
		{
			bCakeHit = false;
		}
		// End:0xD6
		if(__NFUN_154__(CakesCrashedInto, CakesForTakedown))
		{
			Pawn.Died(self, Class'BaseFX.P2Damage', Pawn.Location);			
		}
		else
		{
			// End:0xFF
			if(__NFUN_132__(__NFUN_119__(StaticMeshActor(Other), none), __NFUN_119__(SlimBitchCake(Other), none)))
			{
				__NFUN_113__('DashSlashWallHit');
			}
		}
	}
	return;
}
