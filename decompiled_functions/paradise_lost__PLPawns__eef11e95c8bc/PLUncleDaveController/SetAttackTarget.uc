Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLUncleDaveController.SetAttackTarget'
function SetAttackTarget()
{
	local @NULL Other;

	// End:0x79
	if(IsValidTarget(Other))
	{
		AttackTarget = Other;
		AttackRange = GetAttackRange(Other);
		EquipWeapon();
		// End:0x79
		if(__NFUN_129__(__NFUN_281__('MoveToHoldPosition')))
		{
			// End:0x62
			if(__NFUN_132__(IsInAttackRange(), __NFUN_154__(int(CurrentCommand), int(2))))
			{
				__NFUN_113__('AttackingTarget');				
			}
			else
			{
				// End:0x79
				if(__NFUN_155__(int(CurrentCommand), int(2)))
				{
					__NFUN_113__('MoveToAttackTarget');
				}
			}
		}
	}
	return;
}
