Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.GotoNextState'
function GotoNextState()
{
	local bool bDontSave;

	// End:0x30
	if(__NFUN_254__(MyNextLabel, 'Begin'))
	{
		// End:0x22
		if(bDontSave)
		{
			__NFUN_113__(MyNextState);			
		}
		else
		{
			GotoStateSave(MyNextState);
		}		
	}
	else
	{
		__NFUN_113__(MyNextState, MyNextLabel);
	}
	MyNextState = 'None';
	MyNextLabel = 'None';
	return;
}
