Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.ClientSetupSubtitles'
simulated function ClientSetupSubtitles()
{
	// End:0x1B
	if(__NFUN_155__(int(Level.NetMode), int(NM_Client)))
	{
		return;
	}
	// End:0x40
	if(__NFUN_114__(SubtitleManager, none))
	{
		SubtitleManager = __NFUN_278__(Class'Engine.SubtitleManager',,, Location, Rotation);
	}
	// End:0x6A
	if(__NFUN_130__(__NFUN_119__(SubtitleManager, none), __NFUN_151__(SubtitleManager.SubSound.Length, 0)))
	{
		bAllowSubs = true;
	}
	return;
}
