Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AchievementManager.ResetStatFloat'
function ResetStatFloat()
{
	local @NULL Statter;

	i = 0;
	J0x07:

	// End:0xB1 [Loop If]
	if(__NFUN_150__(i, Stats.Length))
	{
		// End:0xA7
		if(__NFUN_130__(__NFUN_254__(Stats[i].APIName, StatName), __NFUN_129__(Stats[i].bIgnore)))
		{
			Stats[i].StatValue_float = 0.0000000;
			StatValues[i].StatValue_float = 0.0000000;
			__NFUN_536__();
			Level.RequestUpdateStatFloat(Stats[i].APIName, Stats[i].StatValue_float);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
