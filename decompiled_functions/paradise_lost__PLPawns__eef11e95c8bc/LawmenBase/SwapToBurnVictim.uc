Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LawmenBase.SwapToBurnVictim'
simulated function SwapToBurnVictim()
{
	// End:0x3A
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		Skins[2] = BurnSkin;
		// End:0x3A
		if(__NFUN_119__(Skins[1], none))
		{
			Skins[1] = BurnSkin;
		}
	}
	super(AWPerson).SwapToBurnVictim();
	return;
}
