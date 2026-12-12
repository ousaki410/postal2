Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LimbChoppedOff'
function LimbChoppedOff()
{
	local @NULL Doer;

	// End:0x11D
	if(__NFUN_130__(__NFUN_154__(int(MyPawn.Physics), int(1)), __NFUN_151__(MyPawn.Health, 0)))
	{
		// End:0x59
		if(__NFUN_119__(Doer, none))
		{
			SetAttacker(Doer);
			DangerPos = Doer.Location;
		}
		MyPawn.DropBoltons(MyPawn.Velocity);
		ThrowWeapon();
		MyPawn.bIgnoresSenses = true;
		MyPawn.bIgnoresHearing = true;
		// End:0x116
		if(__NFUN_130__(__NFUN_129__(MyPawn.bMissingLegParts), __NFUN_176__(__NFUN_195__(), MyPawn.PainThreshold)))
		{
			UseSafeRangeMin = __NFUN_174__(MyPawn.SafeRangeMin, __NFUN_171__(MyPawn.Cowardice, MyPawn.SafeRangeMin));
			// End:0x113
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
