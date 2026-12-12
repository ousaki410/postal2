Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LookingForAttacker.DetectAttackerOrQuit'
function DetectAttackerOrQuit()
{
	local @NULL checkpawn;

	DetectAttacker(checkpawn, StateChange, LostHim, true, RunState);
	// End:0x4B
	if(__NFUN_154__(int(LostHim), 1))
	{
		// End:0x48
		if(__NFUN_177__(MyPawn.Champ, __NFUN_195__()))
		{
			GotoStateSave('Thinking');
		}		
	}
	else
	{
		// End:0x63
		if(__NFUN_154__(int(StateChange), 0))
		{
			FoundHim(InterestPawn);
		}
	}
	return;
}
