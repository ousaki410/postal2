Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.CheckForValidSafePoint'
function CheckForValidSafePoint()
{
	local bool bStartup;

	// End:0x118
	if(__NFUN_155__(int(SafePointStatus), 0))
	{
		// End:0x9C
		if(__NFUN_154__(int(SafePointStatus), 2))
		{
			mytop = SafePoint;
			mytop.Z = __NFUN_174__(SafePoint.Z, MyPawn.CrouchHeight);
			histop = Attacker.Location;
			histop.Z = __NFUN_174__(histop.Z, Attacker.CollisionHeight);
			// End:0x9C
			if(__NFUN_548__(mytop, histop))
			{
				bResetChecks = true;
			}
		}
		// End:0x115
		if(__NFUN_129__(bResetChecks))
		{
			// End:0x10D
			if(__NFUN_130__(__NFUN_132__(__NFUN_129__(bStartup), __NFUN_176__(__NFUN_225__(__NFUN_216__(MyPawn.Location, InterestVect2)), __NFUN_171__(float(2), CurrentDist))), IsBlockedSpot(Attacker.Location, SafePoint, MyPawn.CollisionRadius, false)))
			{
				return true;				
			}
			else
			{
				bResetChecks = true;
			}
		}		
	}
	else
	{
		bResetChecks = true;
	}
	// End:0x1DF
	if(bResetChecks)
	{
		SafePointStatus = 0;
		CurrentDist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
		// End:0x173
		if(__NFUN_176__(CurrentDist, float(256)))
		{
			CurrentDist = 256.0000000;
		}
		// End:0x1AB
		if(__NFUN_132__(__NFUN_129__(bStartup), __NFUN_177__(__NFUN_225__(__NFUN_216__(Attacker.Location, InterestVect)), float(100))))
		{
			StateCount = 10;			
		}
		else
		{
			// End:0x1CB
			if(__NFUN_130__(__NFUN_153__(StateCount, 0), __NFUN_152__(StateCount, 1)))
			{
				StateCount = 10;
			}
		}
		InterestVect = Attacker.Location;
	}
	return false;
	return;
}
