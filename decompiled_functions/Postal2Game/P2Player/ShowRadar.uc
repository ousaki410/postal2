Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.ShowRadar'
exec function ShowRadar()
{
	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return;
	}
	// End:0xA9
	if(__NFUN_119__(P2Pawn(Pawn), none))
	{
		// End:0x41
		if(__NFUN_155__(int(RadarState), int(0)))
		{
			RadarState = 0;			
		}
		else
		{
			RadarState = 3;
		}
		// End:0xA9
		if(__NFUN_155__(int(RadarState), int(0)))
		{
			// End:0x7E
			if(__NFUN_119__(myHUD, none))
			{
				RadarBackY = P2HUD(myHUD).GetRadarYOffset();
			}
			P2Pawn(Pawn).ReportPlayerLooksToOthers(RadarPawns, __NFUN_155__(int(RadarState), int(0)), RadarInDoors);
		}
	}
	return;
}
