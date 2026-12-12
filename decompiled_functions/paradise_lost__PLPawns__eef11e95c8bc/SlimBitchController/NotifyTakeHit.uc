Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x0D
	if(__NFUN_114__(SlimBitch, none))
	{
		return;
	}
	// End:0x1C
	if(bPlayPainSound)
	{
		PlayPainSound();
	}
	// End:0x59
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.FlashBangDamage'), CanBeBlinded()))
	{
		bCanBeBlinded = false;
		// End:0x52
		if(IsPerformingDash())
		{
			__NFUN_113__('BlindFallDown');			
		}
		else
		{
			__NFUN_113__('BlindStart');
		}
	}
	// End:0x98
	if(__NFUN_130__(__NFUN_129__(bFinisherUnlocked), __NFUN_176__(float(SlimBitch.Health), __NFUN_171__(SlimBitch.HealthMax, FinisherHealthPct))))
	{
		bFinisherUnlocked = true;
	}
	return;
}
