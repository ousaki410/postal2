Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.xPatchManager.IsException'
function IsException()
{
	local string WeaponClass;

	Result = false;
	// End:0x4F
	if(bAllowExceptions)
	{
		i = 0;
		J0x18:

		// End:0x4F [Loop If]
		if(__NFUN_150__(i, ClassicModeExceptionList.Length))
		{
			// End:0x45
			if(__NFUN_122__(ClassicModeExceptionList[i], WeaponClass))
			{
				Result = true;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x18;
		}
	}
	return Result;
	return;
}
