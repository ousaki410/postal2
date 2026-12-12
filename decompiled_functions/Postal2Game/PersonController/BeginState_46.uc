Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PlayCustomInterest.BeginState'
function BeginState()
{
	PrintThisState();
	MyPawn.StopAcc();
	CCurrentAction = -1;
	CTotalLoopCount = 0;
	MyPawn.TempBolton.Bone = MyPawn.CustomAnim.Bolton.Bone;
	MyPawn.TempBolton.Mesh = MyPawn.CustomAnim.Bolton.Mesh;
	MyPawn.TempBolton.StaticMesh = MyPawn.CustomAnim.Bolton.StaticMesh;
	MyPawn.TempBolton.Skin = MyPawn.CustomAnim.Bolton.Skin;
	MyPawn.TempBolton.bCanDrop = true;
	MyPawn.TempBolton.bAttachToHead = MyPawn.CustomAnim.Bolton.bAttachToHead;
	MyPawn.TempBolton.DrawScale = MyPawn.CustomAnim.Bolton.DrawScale;
	return;
}
