Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.PostBeginPlay'
function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x33
	if(__NFUN_119__(earlyclass, none))
	{
		earlycheck = __NFUN_278__(earlyclass, self,, Location);
		earlycheck.__NFUN_298__(self);
	}
	// End:0x92
	if(__NFUN_119__(firefootclass, none))
	{
		// End:0x58
		if(__NFUN_114__(ffootleft, none))
		{
			ffootleft = __NFUN_278__(firefootclass, self);
		}
		// End:0x72
		if(__NFUN_114__(ffootright, none))
		{
			ffootright = __NFUN_278__(firefootclass, self);
		}
		AttachToBone(ffootleft, 'Bip01 L Toe0');
		AttachToBone(ffootright, 'Bip01 R Toe0');
	}
	SetupDialog();
	SetupDifficulty(false);
	return;
}
