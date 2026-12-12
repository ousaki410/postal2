Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDudePlayer.DoGaryPowers'
function DoGaryPowers()
{
	local bool bTravelRevive;

	// End:0x3A
	if(bTravelRevive)
	{
		HeadsToMake = AWDude(Pawn).GaryHeads;
		AWDude(Pawn).GaryHeads = 0;		
	}
	else
	{
		HeadsToMake = NewHeadsToGive;
	}
	CheckNum = __NFUN_147__(GaryHeadMax, AWDude(Pawn).GaryHeads);
	// End:0x7F
	if(__NFUN_150__(CheckNum, HeadsToMake))
	{
		HeadsToMake = CheckNum;
	}
	// End:0x1A9
	if(__NFUN_151__(HeadsToMake, 0))
	{
		// End:0xE9
		if(__NFUN_129__(bTravelRevive))
		{
			UseLoc = Pawn.Location;
			__NFUN_185__(UseLoc.Z, Pawn.CollisionHeight);
			hsb = __NFUN_278__(headblastclass, self,, UseLoc);
			hsb.__NFUN_298__(Pawn);
		}
		Pawn.__NFUN_264__(GaryHeadLine, 1, 1.0000000,, TransientSoundRadius);
		P2Pawn(Pawn).CreateInventoryByClass(GWeapClass);
		SwitchToThisWeapon(int(GWeapClass.default.InventoryGroup), int(GWeapClass.default.GroupOffset));
		i = 0;
		J0x14D:

		// End:0x1A4 [Loop If]
		if(__NFUN_150__(i, HeadsToMake))
		{
			ghead = __NFUN_278__(GaryHeadSpawnClass, Pawn,, Pawn.Location);
			ghead.PrepVelocity(__NFUN_213__(float(200), Vector(Rotation)));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x14D;
		}
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
