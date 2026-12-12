Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DayBase.CheckForErrandCompletion'
function CheckForErrandCompletion()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x7F [Loop If]
	if(__NFUN_150__(i, Errands.Length))
	{
		// End:0x75
		if(Errands[i].CheckForCompletion(Other, Another, ActionPawn, CurGameState, CompletionTrigger, SendPlayerTo))
		{
			Errands[i].SetComplete(bPremature);
			ErrandIndex = i;
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}
