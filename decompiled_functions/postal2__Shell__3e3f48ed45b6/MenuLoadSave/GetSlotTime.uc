Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuLoadSave.GetSlotTime'
function GetSlotTime()
{
	local int iSlot;

	// End:0x14
	if(IsSlotEmpty(iSlot))
	{
		return "";		
	}
	else
	{
		strTime = GetSlot(iSlot).Time;
		// End:0x6F
		if(__NFUN_122__(strTime, ""))
		{
			strTime = GetPlayerOwner().ConsoleCommand(__NFUN_168__("GETFILETIMESTR", GetSlotFileName(aiSlotOrder[iSlot])));
		}
		return strTime;
	}
	return;
}
