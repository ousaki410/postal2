Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GameObject.ClearHolder'
function ClearHolder()
{
	local int i;

	// End:0x0D
	if(__NFUN_114__(Holder, none))
	{
		return;
	}
	// End:0xAD
	if(__NFUN_114__(Holder.PlayerReplicationInfo, none))
	{
		GRI = Level.Game.GameReplicationInfo;
		i = 0;
		J0x45:

		// End:0xAA [Loop If]
		if(__NFUN_150__(i, GRI.PRIArray.Length))
		{
			// End:0xA0
			if(__NFUN_114__(GRI.PRIArray[i].HasFlag, self))
			{
				GRI.PRIArray[i].HasFlag = none;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x45;
		}		
	}
	else
	{
		Holder.PlayerReplicationInfo.HasFlag = none;
	}
	Holder = none;
	HolderPRI = none;
	return;
}
