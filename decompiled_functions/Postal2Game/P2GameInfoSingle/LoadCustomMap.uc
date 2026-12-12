Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.LoadCustomMap'
function LoadCustomMap()
{
	local string URL;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " LoadCustomMap(): URL="), URL));
	P2RootWindow(GetPlayer().Player.InteractionMaster.BaseMenu).StartingGame();
	GetPlayer().myHUD.bHideHUD = true;
	p2p = GetPlayer();
	// End:0xAE
	if(__NFUN_119__(p2p.Pawn, none))
	{
		P2Pawn(p2p.Pawn).DestroyAllInventory();
	}
	SendPlayerTo(p2p, URL, true);
	return;
}
