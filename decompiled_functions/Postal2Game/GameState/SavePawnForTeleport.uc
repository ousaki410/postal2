Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.SavePawnForTeleport'
function SavePawnForTeleport()
{
	local @NULL ThePawn;

	i = TeleportedPawns.Length;
	TeleportedPawns.Insert(i, 1);
	cont = LambController(ThePawn.Controller);
	// End:0x5B
	if(__NFUN_119__(cont, none))
	{
		cont.PreTeleportWithPlayer(TeleportedPawns[i], PlayerPawn);
	}
	return;
}
