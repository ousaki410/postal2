Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.CheckIfStumped'
function CheckIfStumped()
{
	local @NULL instigatedBy;

	// End:0xD3
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(BoneArr[0]), 0), __NFUN_154__(int(BoneArr[4]), 0)), __NFUN_154__(int(BoneArr[2]), 0)), __NFUN_154__(int(BoneArr[6]), 0)), __NFUN_151__(Health, 0)), __NFUN_119__(PlayerController(instigatedBy.Controller), none)), __NFUN_114__(AWZombie(self), none)))
	{
		// End:0xD3
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(instigatedBy.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(instigatedBy.Controller), 'Stumped');
		}
	}
	return;
}
