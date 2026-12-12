Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedController.SetNewScript'
function SetNewScript()
{
	local @NULL NewScript;

	MyScript = NewScript;
	SequenceScript = NewScript;
	ActionNum = 0;
	Focus = none;
	CurrentAction = none;
	CurrentAnimation = none;
	ScriptedFocus = none;
	Pawn.SetWalking(false);
	Pawn.ShouldCrouch(false);
	SetEnemyReaction(3);
	SequenceScript.SetActions(self);
	return;
}
