Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SmokeCatnip'
function SmokeCatnip()
{
	// End:0x4F
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).InVeteranMode()))
	{
		SetupCatnipUseage(__NFUN_172__(60.0000000, float(3)));		
	}
	else
	{
		SetupCatnipUseage(60.0000000);
	}
	MyPawn.Say(MyPawn.myDialog.lDude_SmokedCatnip);
	// End:0xC0
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		P2GameInfoSingle(Level.Game).TheGameState.SmokedCrackPipe(true);
	}
	return;
}
