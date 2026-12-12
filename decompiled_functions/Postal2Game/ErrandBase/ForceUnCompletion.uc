Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ErrandBase.ForceUnCompletion'
function ForceUnCompletion()
{
	local @NULL CurGameState;

	bCompleted = false;
	i = 0;
	J0x0F:

	// End:0x6A [Loop If]
	if(__NFUN_150__(i, Goals.Length))
	{
		// End:0x60
		if(__NFUN_255__(Goals[i].HateClass, 'None'))
		{
			CurGameState.RemoveHaters(Goals[i].HateClass);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	return;
}
