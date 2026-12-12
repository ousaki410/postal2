Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.BlowOffHeadAndLimbs'
function BlowOffHeadAndLimbs()
{
	local @NULL instigatedBy;

	UseMom = vect(0.0000000, 0.0000000, 30000.0000000);
	PopOffHead(Location, UseMom);
	__NFUN_264__(BladeCleaveNeckSound,,,,, GetRandPitch());
	// End:0xB8
	if(__NFUN_130__(__NFUN_130__(P2GameInfo(Level.Game).bEnableDismemberment, __NFUN_129__(bNoDismemberment)), Class'Postal2Game.P2Player'.static.BloodMode()))
	{
		i = 0;
		J0x7D:

		// End:0xB8 [Loop If]
		if(__NFUN_150__(i, SeverBone.Length))
		{
			CutThisLimb(instigatedBy, i, Momentum, 0.5000000, 0.5000000);
			__NFUN_161__(i, 2);
			// [Loop Continue]
			goto J0x7D;
		}
	}
	Damage = Health;
	bSlomoDeath = true;
	return;
}
