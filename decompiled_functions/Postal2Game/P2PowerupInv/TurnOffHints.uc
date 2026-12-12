Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupInv.TurnOffHints'
function TurnOffHints()
{
	// End:0xD3
	if(bAllowHints)
	{
		bAllowHints = false;
		// End:0x7A
		if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
		{
			P2GameInfoSingle(Level.Game).TheGameState.RegisterInventoryHint(GetRank());
		}
		// End:0xD3
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(P2Player(Instigator.Controller), none)), __NFUN_114__(self, Instigator.SelectedItem)))
		{
			P2Player(Instigator.Controller).UpdateHudInvHints();
		}
	}
	return;
}
