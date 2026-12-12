Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWScaredGary.InitBySpawner'
function InitBySpawner()
{
	local @NULL initsp;

	usebodyskin = initsp.SpawnSkin;
	useheadskin = AWPawnSpawner(initsp).SpawnHeadSkin;
	// End:0x45
	if(__NFUN_119__(usebodyskin, none))
	{
		Skins[0] = usebodyskin;
	}
	initsp.SpawnSkin = none;
	// End:0x81
	if(__NFUN_119__(useheadskin, none))
	{
		myHead.Skins[0] = useheadskin;
		HeadSkin = useheadskin;
	}
	AWPawnSpawner(initsp).SpawnHeadSkin = none;
	super(AWPerson).InitBySpawner(initsp);
	initsp.SpawnSkin = usebodyskin;
	AWPawnSpawner(initsp).SpawnHeadSkin = useheadskin;
	return;
}
