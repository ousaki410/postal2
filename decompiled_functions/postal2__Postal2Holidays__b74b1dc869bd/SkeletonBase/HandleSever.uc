Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonBase.HandleSever'
function HandleSever()
{
	local @NULL instigatedBy;

	// End:0x50
	if(__NFUN_132__(__NFUN_132__(__NFUN_129__(P2GameInfo(Level.Game).bEnableDismemberment), bNoDismemberment), __NFUN_129__(Class'Postal2Game.P2Player'.static.BloodMode())))
	{
		ConvertToCuttingDamage(DamageType);
		return false;
	}
	// End:0x75
	if(__NFUN_154__(cutindex, -2))
	{
		cutindex = DecideSeverBone(HitLocation, DamageType);
	}
	// End:0x94
	if(__NFUN_155__(cutindex, -1))
	{
		ConvertToCuttingDamage(DamageType);
		return false;		
	}
	else
	{
		// End:0x11B
		if(__NFUN_130__(bHeadCanComeOff, __NFUN_119__(myHead, none)))
		{
			Momentum = __NFUN_213__(HeadMomMag, __NFUN_215__(vect(0.0000000, 0.0000000, 1.0000000), __NFUN_213__(0.0500000, __NFUN_252__())));
			PopOffHead(HitLocation, Momentum);
			__NFUN_264__(BladeCleaveNeckSound,,,,, GetRandPitch());
			// End:0x116
			if(__NFUN_119__(AWDude(instigatedBy), none))
			{
				AWDude(instigatedBy).CutOffHead(self);
			}
			return true;			
		}
		else
		{
			ConvertToCuttingDamage(DamageType);
			return true;
		}
	}
	return false;
	return;
}
