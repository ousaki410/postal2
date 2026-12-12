Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWBystanderController.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x53
	if(__NFUN_130__(MyPawn.bHasViolentWeapon, __NFUN_255__(AWPerson(MyPawn).InitAttackTag, 'None')))
	{
		SetToAttackTag(AWPerson(MyPawn).InitAttackTag);
		GotoNextState();		
	}
	else
	{
		super.Trigger(Other, EventInstigator);
	}
	return;
}
