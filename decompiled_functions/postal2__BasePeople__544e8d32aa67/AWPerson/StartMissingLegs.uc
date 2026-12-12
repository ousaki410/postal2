Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.StartMissingLegs'
function StartMissingLegs()
{
	local bool ReturnValue;

	// End:0x64
	if(bStartMissingLegs)
	{
		bMissingBottomHalf = true;
		RemoveLimbsAfterLoad(self);
		BoneArr[4] = 0;
		BoneArr[6] = 0;
		bMissingLegParts = true;
		bMissingLimbs = true;
		// End:0x64
		if(__NFUN_119__(LambController(Controller), none))
		{
			LambController(Controller).StartInHalf();
			return true;
		}
	}
	return;
}
