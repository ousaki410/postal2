Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CrackInv.Activated.SmokeIt'
function SmokeIt()
{
	local bool ReturnValue;

	checkpawn = P2MoCapPawn(Owner);
	TurnOffHints();
	// End:0x8C
	if(P2GameInfo(Level.Game).InVeteranMode())
	{
		HealingAmount = float(__NFUN_249__(int(__NFUN_171__(checkpawn.HealthPctConversion, AltHealingPct)), int(__NFUN_175__(__NFUN_171__(checkpawn.HealthMax, checkpawn.CrackMaxHealthPercentage), float(checkpawn.Health)))));		
	}
	else
	{
		HealingAmount = __NFUN_175__(__NFUN_171__(checkpawn.HealthMax, checkpawn.CrackMaxHealthPercentage), float(checkpawn.Health));
	}
	// End:0xE9
	if(checkpawn.AddHealth(HealingAmount,,, true, true))
	{
		__NFUN_185__(Amount, float(1));
		return true;
	}
	return false;
	return;
}
