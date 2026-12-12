Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DonutInv.Activated.EatIt'
function EatIt()
{
	local bool ReturnValue;

	checkpawn = P2Pawn(Owner);
	IsTainted = TaintedOnes[__NFUN_147__(TaintedOnes.Length, 1)];
	// End:0x113
	if(checkpawn.AddHealthPct(__NFUN_172__(HealingPct, float(__NFUN_146__(1, IsTainted))), IsTainted,,,, true))
	{
		TurnOffHints();
		EatingFood();
		ReduceAmount(1);
		// End:0x111
		if(__NFUN_130__(__NFUN_119__(P2Player(checkpawn.Controller), none), Class<ClothesInv>(P2Player(checkpawn.Controller).CurrentClothes).default.bIsCopUniform))
		{
			// End:0x111
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(checkpawn.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(checkpawn.Controller), 'DonutsEaten', 1, true);
			}
		}
		return true;
	}
	return false;
	return;
}
