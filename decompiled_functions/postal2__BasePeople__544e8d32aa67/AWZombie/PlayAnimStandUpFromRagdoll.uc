Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.PlayAnimStandUpFromRagdoll'
function PlayAnimStandUpFromRagdoll()
{
	local float ReturnValue;

	__NFUN_259__(GetAnimDeathCrawl(), 10.0000000, 0.0000000);
	BlendTime = 0.4000000;
	AnimBlendParams(12, 1.0000000, BlendTime);
	__NFUN_259__(GetAnimStand(), 4.0000000, 0.0000000, 12);
	return 0.4000000;
	return;
}
