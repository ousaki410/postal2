Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.SetToDead'
function SetToDead()
{
	MyPawn.TakeDamage(int(MyPawn.HealthMax), none, MyPawn.Location, vect(0.0000000, 0.0000000, 1.0000000), Class'BaseFX.P2Damage');
	SetNextState('Destroying');
	return;
}
