Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SetupCatnipUseage'
function SetupCatnipUseage()
{
	local float StartTime;

	// End:0x71
	if(__NFUN_177__(StartTime, float(0)))
	{
		CatnipUseTime = StartTime;
		// End:0x5A
		if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
		{
			P2GameInfoSingle(Level.Game).SetGameSpeedNoSave(__NFUN_172__(1.0000000, 5.0000000));
		}
		P2HUD(myHUD).DoCatnipEffects();		
	}
	else
	{
		CatnipUseTime = 0.0000000;
		// End:0xB7
		if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
		{
			P2GameInfoSingle(Level.Game).SetGameSpeedNoSave(1.0000000);
		}
		P2HUD(myHUD).StopCatnipEffects(CatnipUseTime);
	}
	return;
}
