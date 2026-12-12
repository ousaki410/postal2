Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPlayer.PlayAnnouncement'
simulated function PlayAnnouncement()
{
	local @NULL ASound;

	// End:0x15
	if(__NFUN_151__(int(AnnouncementLevel), int(AnnouncerLevel)))
	{
		return;
	}
	// End:0x41
	if(__NFUN_130__(__NFUN_129__(bForce), __NFUN_176__(__NFUN_175__(Level.TimeSeconds, LastPlayAnnouncer), float(1))))
	{
		return;
	}
	LastPlayAnnouncer = Level.TimeSeconds;
	ASound = CustomizeAnnouncer(ASound);
	ClientPlaySound(ASound, true);
	return;
}
