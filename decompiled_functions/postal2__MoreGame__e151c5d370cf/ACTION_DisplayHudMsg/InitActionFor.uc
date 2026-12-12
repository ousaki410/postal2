Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_DisplayHudMsg.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x77
	if(__NFUN_151__(HudMsgs.Length, 0))
	{
		// End:0x29
		foreach C.__NFUN_304__(Class'Postal2Game.P2Player', p2p)
		{
			// End:0x29
			break;			
		}		
		// End:0x77
		if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(P2HUD(p2p.myHUD), none)))
		{
			P2HUD(p2p.myHUD).AddHudMsgs(HudMsgs, Lifetime);
		}
	}
	return false;
	return;
}
