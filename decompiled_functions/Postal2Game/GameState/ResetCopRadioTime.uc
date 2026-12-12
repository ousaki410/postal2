Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.ResetCopRadioTime'
function ResetCopRadioTime()
{
	local @NULL p2p;

	CopRadioTime = 0.0000000;
	CopsAfterPlayer.Remove(0, CopsAfterPlayer.Length);
	p2p = P2GameInfoSingle(Level.Game).GetPlayer();
	// End:0x57
	if(__NFUN_119__(p2p, none))
	{
		p2p.bShowWeaponHints = false;
	}
	// End:0xE3
	if(bWantedLevelMaxed)
	{
		bWantedLevelMaxed = false;
		bCopsRemaining = false;
		// End:0x9D
		foreach __NFUN_313__(Class'Postal2Game.P2Pawn', checkpawn)
		{
			// End:0x9C
			if(checkpawn.__NFUN_303__('Police'))
			{
				bCopsRemaining = true;
			}			
		}		
		// End:0xE3
		if(bCopsRemaining)
		{
			// End:0xE3
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				p2p.GetEntryLevel().EvaluateAchievement(p2p, 'WantedLevel');
			}
		}
	}
	return;
}
