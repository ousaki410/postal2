Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.PostTeleportWithPlayer'
function PostTeleportWithPlayer()
{
	local @NULL Info;

	Pawn.Health = Info.Health;
	Pawn.Skins[0] = Info.CurrentSkin;
	Pawn.LinkMesh(Info.CurrentMesh, false);
	FPSPawn(Pawn).bPersistent = Info.bPersistent;
	FPSPawn(Pawn).OrigLevelName = Info.OrigLevelName;
	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " PostTeleportWithPlayer.. this was my original level "), FPSPawn(Pawn).OrigLevelName));
	__NFUN_231__(__NFUN_168__(string(Info.CurrentSkin), string(Info.CurrentMesh)));
	FPSPawn(Pawn).bTravelledWithPlayer = true;
	P2Pawn(Pawn).DialogClass = Class<P2Dialog>(Info.DialogClass);
	return;
}
