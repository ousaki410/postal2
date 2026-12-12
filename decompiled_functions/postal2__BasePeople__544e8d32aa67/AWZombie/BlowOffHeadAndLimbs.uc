Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.BlowOffHeadAndLimbs'
function BlowOffHeadAndLimbs()
{
	local @NULL instigatedBy;

	ExplodeHead(myHead.Location, Momentum);
	i = 0;
	J0x20:

	// End:0x5B [Loop If]
	if(__NFUN_150__(i, SeverBone.Length))
	{
		CutThisLimb(instigatedBy, i, Momentum, 0.5000000, 0.5000000);
		__NFUN_161__(i, 2);
		// [Loop Continue]
		goto J0x20;
	}
	Damage = Health;
	bSlomoDeath = true;
	return;
}
