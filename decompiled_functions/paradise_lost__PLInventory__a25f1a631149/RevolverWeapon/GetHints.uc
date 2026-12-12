Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.GetHints'
function GetHints()
{
	local string str1;

	// End:0x1A
	if(__NFUN_132__(__NFUN_129__(bShowHints), __NFUN_129__(bAllowHints)))
	{
		return false;
	}
	// End:0x46
	if(bHintGainingExecution)
	{
		str1 = HudHint_GainExecution1;
		str2 = HudHint_GainExecution2;
		str3 = HudHint_GainExecution3;
		return true;
	}
	// End:0x72
	if(bHintMarkingTargets)
	{
		str1 = HudHint_MarkTargets1;
		str2 = HudHint_MarkTargets2;
		str3 = HudHint_MarkTargets3;
		return true;
	}
	// End:0x9E
	if(bHintExecutionCost)
	{
		str1 = HudHints_ExecutionCost1;
		str2 = HudHints_ExecutionCost2;
		str3 = HudHints_ExecutionCost3;
		return true;
	}
	return false;
	return;
}
