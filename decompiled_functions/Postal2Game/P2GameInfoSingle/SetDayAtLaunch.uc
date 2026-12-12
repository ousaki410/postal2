Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SetDayAtLaunch'
function SetDayAtLaunch()
{
	local @NULL p2p;

	p2p = GetPlayer();
	Days[TheGameState.CurrentDay].TakeInventoryFromPlayer(p2p.MyPawn);
	i = 0;
	J0x3F:

	// End:0xD6 [Loop If]
	if(__NFUN_150__(i, TheGameState.NextDay))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " intermediate day "), string(i)));
		Days[i].AddInStartingInventory(p2p.MyPawn);
		Days[i].TakeInventoryFromPlayer(p2p.MyPawn);
		SetThisDaysErrandsComplete(i);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3F;
	}
	return;
}
