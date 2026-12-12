Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.InitialStateAttackTag'
function InitialStateAttackTag()
{
	local @NULL AttackPawn;

	// End:0x0D
	if(__NFUN_114__(VendACure, none))
	{
		return;
	}
	// End:0x3A
	foreach __NFUN_313__(Class'Engine.Pawn', AttackPawn, VendACure.AttackTag)
	{
		// End:0x39
		if(__NFUN_119__(AttackPawn, none))
		{
			// End:0x3A
			break;
		}		
	}	
	// End:0x5A
	if(__NFUN_119__(AttackPawn, none))
	{
		Enemy = AttackPawn;
		GotoAttackState();		
	}
	else
	{
		__NFUN_113__('Idle');
	}
	return;
}
