Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.RemovePersistanceForNewDay'
function RemovePersistanceForNewDay()
{
	local @NULL PlayerPawn;

	GottenPickups.Remove(0, GottenPickups.Length);
	PawnsArr.Remove(0, PawnsArr.Length);
	DoorsArr.Remove(0, DoorsArr.Length);
	WindowsArr.Remove(0, WindowsArr.Length);
	ResetCopRadioTime();
	CatnipUseTime = 0.0000000;
	DualWieldUseTime = 0.0000000;
	PlayerPawn.CrackAddictionTime = 0.0000000;
	// End:0x9A
	if(__NFUN_119__(P2Player(PlayerPawn.Controller), none))
	{
		P2Player(PlayerPawn.Controller).ResetHeart();
	}
	return;
}
