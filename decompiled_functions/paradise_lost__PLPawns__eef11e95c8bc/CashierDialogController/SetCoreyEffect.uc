Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.CashierDialogController.SetCoreyEffect'
function SetCoreyEffect()
{
	local bool bShowEffect;

	// End:0x3B
	if(__NFUN_132__(__NFUN_114__(AWDude(CustomerPawn), none), __NFUN_114__(P2HUD(PlayerController(CustomerPawn.Controller).myHUD), none)))
	{
		return;
	}
	// End:0x87
	if(bShowEffect)
	{
		AWDude(CustomerPawn).HasHeadInjury = 1;
		P2HUD(PlayerController(CustomerPawn.Controller).myHUD).DoWalkHeadInjury();		
	}
	else
	{
		AWDude(CustomerPawn).HasHeadInjury = 0;
		P2HUD(PlayerController(CustomerPawn.Controller).myHUD).StopHeadInjury();
	}
	return;
}
