Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.CheckReadyForHome.BeginState'
function BeginState()
{
	local float Duration;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " CheckReadyForHome lost: "), string(bDudeIsLost)));
	// End:0x70
	if(__NFUN_130__(__NFUN_129__(bGoFast), GetGameSingle().IsPlayerReadyForHome()))
	{
		Duration = PreReadyForHome;
		DelayedGotoState(PreferredTime(Duration), 'CheckReadyForHome2');		
	}
	else
	{
		// End:0xAA
		if(__NFUN_130__(__NFUN_129__(bGoFast), bDudeIsLost))
		{
			Duration = PreReadyForHome;
			DelayedGotoState(PreferredTime(Duration), 'PlayerIsLost');			
		}
		else
		{
			Duration = __NFUN_245__(Duration, BigHoldTime);
			DelayedGotoState(PreferredTime(Duration), 'HoldScreen');
		}
	}
	return;
}
