// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MarchingInfoZombie.Init.SetupPawnStates

function SetupPawnStates()
{
	local @NULL checkpawn;

	lambc = PLZombieController(checkpawn.Controller);
	// End:0xAF
	if(__NFUN_114__(lambc, none))
	{
		__NFUN_232__(__NFUN_168__(string(self), "This MarchingInfo is intended only for use with PL Zombies! ===================================================================="));
		return;
	}
	// End:0xDE
	if(checkpawn.bCanEnterHomes)
	{
		lambc.FindHomeList(checkpawn.HomeTag);
	}
	lambc.FindPathList();
	checkpawn.SetMarching(true);
	lambc.__NFUN_113__('Thinking');
	lambc.__NFUN_113__('BeginMarching');
	return;
}
