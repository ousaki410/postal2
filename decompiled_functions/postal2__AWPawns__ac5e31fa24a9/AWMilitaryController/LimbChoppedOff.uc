Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.LimbChoppedOff'
function LimbChoppedOff()
{
	local @NULL Doer;

	// End:0xF5
	if(__NFUN_130__(__NFUN_154__(int(MyPawn.Physics), int(1)), __NFUN_151__(MyPawn.Health, 0)))
	{
		SetAttacker(Doer);
		DangerPos = Doer.Location;
		MyPawn.DropBoltons(MyPawn.Velocity);
		ThrowWeapon();
		// End:0xEE
		if(__NFUN_130__(__NFUN_129__(AWPerson(MyPawn).bMissingLegParts), __NFUN_176__(__NFUN_195__(), MyPawn.PainThreshold)))
		{
			UseSafeRangeMin = __NFUN_174__(MyPawn.SafeRangeMin, __NFUN_171__(MyPawn.Cowardice, MyPawn.SafeRangeMin));
			// End:0xEB
			if(__NFUN_119__(Attacker, none))
			{
				GotoStateSave('FleeFromAttacker');
			}			
		}
		else
		{
			DoDeathCrawlAway(true);
		}
	}
	return;
}
