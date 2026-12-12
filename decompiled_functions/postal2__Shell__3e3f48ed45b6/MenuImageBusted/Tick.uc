Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuImageBusted.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x84
	if(__NFUN_130__(__NFUN_181__(TimeBegin, float(0)), __NFUN_179__(GetPlayerOwner().Level.TimeSecondsAlways, TimeBegin)))
	{
		LookAndFeel.PlayThisLocalSound(self, JailDoorClosingSound, 1.0000000);
		TimeBegin = 0.0000000;
		TimeEnd = __NFUN_174__(GetPlayerOwner().Level.TimeSecondsAlways, GetSoundDuration(JailDoorClosingSound));		
	}
	else
	{
		// End:0xE2
		if(__NFUN_130__(__NFUN_181__(TimeEnd, float(0)), __NFUN_179__(GetPlayerOwner().Level.TimeSecondsAlways, TimeEnd)))
		{
			LookAndFeel.PlayThisLocalSound(self, JailDoorClosedSound, 1.0000000);
			bRequiresTick = false;
			TimeEnd = 0.0000000;
		}
	}
	return;
}
