Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.AnthraxPoisoning'
function AnthraxPoisoning()
{
	local @NULL Doer;

	SetAttacker(Doer);
	MyPawn.DropBoltons(MyPawn.Velocity);
	// End:0x46
	if(__NFUN_179__(MyPawn.TakesAnthraxDamage, 1.0000000))
	{
		ThrowWeapon();
	}
	UseNearestPathNode(2048.0000000);
	// End:0x64
	if(__NFUN_281__('LegMotionToTarget'))
	{
		bPreserveMotionValues = true;
	}
	SetNextState('PoisonedByAnthrax');
	GotoStateSave('RunFromAnthrax');
	return;
}
