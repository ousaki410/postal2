Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GimpClothesInv.ChangeWorked'
function ChangeWorked()
{
	local @NULL p2p;

	// End:0xCB
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
	{
		__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.DressedAsGimp);
		// End:0xCB
		if(__NFUN_153__(P2GameInfoSingle(Level.Game).TheGameState.DressedAsCop, 1))
		{
			// End:0xCB
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				p2p.GetEntryLevel().EvaluateAchievement(p2p, 'Fabulous');
			}
		}
	}
	return;
}
