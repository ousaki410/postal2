Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.crossout3.BeginState'
function BeginState()
{
	local float Duration;

	SpriteTurnOn(__NFUN_146__(ErrandLocCrossBase, CrossOutErrand));
	Duration = BigHoldTime;
	RevealErrand = FindUnrevealedErrand(RevealErrand);
	// End:0x56
	if(__NFUN_155__(RevealErrand, -1))
	{
		DelayedGotoState(PreferredTime(ErrandBetweenTime), 'RevealErrands2');		
	}
	else
	{
		// End:0x83
		if(__NFUN_130__(__NFUN_129__(bGoFast), GetGameSingle().IsPlayerReadyForHome()))
		{
			__NFUN_184__(Duration, PlayDudeGoHomeComment());
		}
		// End:0xA8
		if(__NFUN_122__(PostRevealSendToURL, ""))
		{
			DelayedGotoState(PreferredTime(Duration), 'FadeOutScreen');			
		}
		else
		{
			DelayedGotoState(PreferredTime(1.0000000), 'RevealSendPlayer');
		}
	}
	return;
}
