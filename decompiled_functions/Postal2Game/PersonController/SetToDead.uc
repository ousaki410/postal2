Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetToDead'
function SetToDead()
{
	MyPawn.TakeDamage(MyPawn.Health, none, MyPawn.Location, vect(0.0000000, 0.0000000, 1.0000000), Class'BaseFX.P2Damage');
	// End:0x87
	if(__NFUN_130__(__NFUN_151__(MyPawn.Skins.Length, 0), __NFUN_114__(MyPawn.Skins[0], MyPawn.BurnSkin)))
	{
		MyPawn.SwapToBurnVictim();
	}
	SetNextState('Destroying');
	return;
}
