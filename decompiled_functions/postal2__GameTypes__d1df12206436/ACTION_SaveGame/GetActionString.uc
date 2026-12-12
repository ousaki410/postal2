Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.ACTION_SaveGame.GetActionString'
function GetActionString()
{
	local string ReturnValue;

	// End:0x25
	if(__NFUN_154__(int(SaveSlot), int(0)))
	{
		return __NFUN_168__(ActionString, "AutoSave");		
	}
	else
	{
		// End:0x4A
		if(__NFUN_154__(int(SaveSlot), int(1)))
		{
			return __NFUN_168__(ActionString, "EasySave");			
		}
		else
		{
			return __NFUN_168__(ActionString, "CheckpointSave");
		}
	}
	return;
}
