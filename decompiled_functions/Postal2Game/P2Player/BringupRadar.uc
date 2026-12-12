Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.BringupRadar'
simulated function BringupRadar()
{
	// End:0x48
	if(__NFUN_119__(P2HUD(myHUD), none))
	{
		Pawn.__NFUN_264__(RadarClickSound, 1, 1.0000000,, TransientSoundRadius);
		RadarBackY = P2HUD(myHUD).GetStartRadarY();
	}
	RadarState = 1;
	return;
}
