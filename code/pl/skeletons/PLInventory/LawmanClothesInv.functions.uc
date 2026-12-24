// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.LawmanClothesInv.ChangeWorked

function ChangeWorked()
{
	local @NULL p2p;

	// End:0xDA
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
	{
		__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.DressedAsCop);
		// End:0xCB
		if(__NFUN_153__(P2GameInfoSingle(Level.Game).TheGameState.DressedAsGimp, 1))
		{
			// End:0xCB
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				p2p.GetEntryLevel().EvaluateAchievement(p2p, 'Fabulous');
			}
		}
		p2p.BecomingCop();
	}
	return;
}
