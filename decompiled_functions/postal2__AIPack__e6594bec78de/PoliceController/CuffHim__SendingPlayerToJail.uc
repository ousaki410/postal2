Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.CuffHim.SendingPlayerToJail'
function SendingPlayerToJail()
{
	local @NULL p2p;

	p2g = P2GameInfoSingle(Level.Game);
	UnhookDudeForBribe();
	// End:0xA2
	if(__NFUN_119__(p2g, none))
	{
		// End:0x6E
		if(Level.IsDemoBuild())
		{
			P2RootWindow(p2p.Player.InteractionMaster.BaseMenu).ArrestedDemo();			
		}
		else
		{
			p2p.GettingSentToJail();
			P2GameInfoSingle(Level.Game).SendPlayerToJail(p2p);
		}		
	}
	else
	{
		__NFUN_232__(__NFUN_112__("Can't send him to jail for some reason! player: ", string(p2p)));
	}
	return;
}
