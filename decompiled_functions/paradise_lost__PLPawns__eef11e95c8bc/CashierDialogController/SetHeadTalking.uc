Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.CashierDialogController.SetHeadTalking'
function SetHeadTalking()
{
	local bool bLoopAnim;

	// End:0x0D
	if(__NFUN_114__(DialogHead, none))
	{
		return;
	}
	// End:0x4C
	if(bLoopAnim)
	{
		DialogHead.AnimBlendParams(2, 1.0000000);
		DialogHead.__NFUN_260__('Talk', 1.0000000, 0.1000000, 2);		
	}
	else
	{
		DialogHead.AnimBlendParams(2, 0.0000000, 0.1000000);
	}
	return;
}
