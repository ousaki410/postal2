Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SmokeHere.BeginState'
function BeginState()
{
	local @NULL thesmoke;

	PrintThisState();
	MyPawn.TempBolton.Bone = 'MALE01 L Finger2';
	MyPawn.TempBolton.Mesh = SkeletalMesh(DynamicLoadObject("MoreCharacters.cig_skel", Class'Engine.SkeletalMesh'));
	MyPawn.TempBolton.bCanDrop = true;
	MyPawn.TempBolton.DrawScale = 1.0000000;
	MyPawn.SetupTempBolton();
	// End:0x112
	if(__NFUN_119__(MyPawn.TempBolton.part, none))
	{
		thesmoke = __NFUN_278__(Class'BaseFX.CigaretteSmoke',,, MyPawn.Location);
		__NFUN_231__(__NFUN_168__("created smoke", string(thesmoke)));
		MyPawn.TempBolton.part.AttachToBone(thesmoke, 'cig_end');
	}
	MyPawn.StopAcc();
	return;
}
