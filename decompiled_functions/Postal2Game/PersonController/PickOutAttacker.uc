Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RecognizeAttacker.PickOutAttacker'
function PickOutAttacker()
{
	local @NULL Other;

	Focus = VisuallyFindPawn(Other, CheckLoc);
	// End:0x2C
	if(__NFUN_114__(Focus, none))
	{
		Focus = InterestPawn2;
	}
	usepawn = FPSPawn(Focus);
	// End:0xAD
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(usepawn), none), __NFUN_119__(usepawn.Weapon, none)), __NFUN_132__(__NFUN_151__(int(P2Weapon(usepawn.Weapon).ViolenceRank), 0), __NFUN_114__(MyPawn.LastDamageType, Class'BaseFX.KickingDamage'))))
	{
		SetAttacker(usepawn);
	}
	return;
}
