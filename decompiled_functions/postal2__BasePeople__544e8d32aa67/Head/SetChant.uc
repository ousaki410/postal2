Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.SetChant'
function SetChant()
{
	local bool bNewChant;

	bChanting = bNewChant;
	// End:0x2B
	if(bChanting)
	{
		AnimBlendParams(2, 1.0000000, 0.1000000);		
	}
	else
	{
		AnimBlendParams(2, 0.0000000, 0.1000000);
	}
	__NFUN_260__('yell', 1.0000000, 0.1000000, 2);
	__NFUN_280__(1.5000000, false);
	return;
}
