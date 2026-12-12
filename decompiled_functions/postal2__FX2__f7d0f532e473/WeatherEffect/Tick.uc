Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:334 Names Offset:64 Exports Count:152 Exports Offset:37720 Imports Count:156 Imports Offset:36360
GUID:39CABE214CE1128AD476C1A79E705F44
Generations Count:1
Performing command: 'obj decompile FX2.WeatherEffect.Tick'
event Tick()
{
	local float dt;

	super(Actor).Tick(dt);
	// End:0x37
	if(__NFUN_119__(Player, none))
	{
		__NFUN_267__(__NFUN_215__(Player.ViewTarget.Location, ViewOffset));
	}
	return;
}
