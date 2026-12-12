Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MatchesWeapon.Notify_LightMatch'
function Notify_LightMatch()
{
	// End:0x71
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), bAltFiring), Pawn(Owner).Controller.bIsPlayer))
	{
		GenerateMatches();		
	}
	else
	{
		GenerateMatch();
	}
	return;
}
