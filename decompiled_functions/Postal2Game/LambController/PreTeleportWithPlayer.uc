Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.PreTeleportWithPlayer'
function PreTeleportWithPlayer()
{
	local @NULL Info;

	Info.ClassName = string(Pawn.Class);
	Info.Tag = Pawn.Tag;
	Info.offset = __NFUN_216__(Pawn.Location, PlayerPawn.Location);
	Info.Health = Pawn.Health;
	Info.CurrentSkin = Pawn.Skins[0];
	Info.CurrentMesh = Pawn.Mesh;
	Info.bPersistent = FPSPawn(Pawn).bPersistent;
	Info.DialogClass = P2Pawn(Pawn).DialogClass;
	// End:0x1A0
	if(__NFUN_130__(__NFUN_129__(FPSPawn(Pawn).bTravelledWithPlayer), __NFUN_122__(FPSPawn(Pawn).OrigLevelName, "")))
	{
		FPSPawn(Pawn).OrigLevelName = P2GameInfo(Level.Game).ParseLevelName(Level.GetLocalURL());
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " saving this as my original level "), FPSPawn(Pawn).OrigLevelName));		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " travelled.. this was my original level "), FPSPawn(Pawn).OrigLevelName));
	}
	Info.OrigLevelName = FPSPawn(Pawn).OrigLevelName;
	return;
}
