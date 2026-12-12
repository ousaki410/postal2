Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.LawmanClothesInv.ChangeWorked'
function ChangeWorked()
{
	local @NULL p2p;

	// End:0xDA
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
	{
		__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.DressedAsCop);
		// End:0xCB
		if(__NFUN_153__(P2GameInfoSingle(Level.Game).TheGameState.DressedAsGimp, 1))
		{
			// End:0xCB
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				p2p.GetEntryLevel().EvaluateAchievement(p2p, 'Fabulous');
			}
		}
		p2p.BecomingCop();
	}
	return;
}
