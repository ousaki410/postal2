Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.SwapToBurnVictim'
simulated function SwapToBurnVictim()
{
	local int i;

	// End:0x4F
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		i = 0;
		J0x19:

		// End:0x4F [Loop If]
		if(__NFUN_150__(i, Stumps.Length))
		{
			Stumps[i].Skins[0] = BurnSkin;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x19;
		}
	}
	super(P2MoCapPawn).SwapToBurnVictim();
	return;
}
