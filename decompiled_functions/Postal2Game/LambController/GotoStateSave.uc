Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.GotoStateSave'
function GotoStateSave()
{
	local name ANewState;

	oldone = __NFUN_284__();
	// End:0x3F
	if(AllowOldState())
	{
		// End:0x37
		if(__NFUN_255__(MyOldState, oldone))
		{
			MyOldState = oldone;
			bRepeatingSameState = false;			
		}
		else
		{
			bRepeatingSameState = true;
		}
	}
	__NFUN_113__(ANewState, ANewLabel);
	return;
}
