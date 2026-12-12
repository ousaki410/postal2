Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.SetupAnims'
function SetupAnims()
{
	__NFUN_259__('Base', 1.0000000, 0.1000000, 0);
	bKillTalk = false;
	__NFUN_280__(1.5000000, false);
	// End:0x4E
	if(bReplicateAnimations)
	{
		// End:0x47
		if(__NFUN_155__(int(MyMood), int(0)))
		{
			SimAnimChannel = 1;			
		}
		else
		{
			SimAnimChannel = 0;
		}
	}
	return;
}
