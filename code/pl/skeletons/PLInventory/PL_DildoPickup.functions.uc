// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.PL_DildoPickup.AnnouncePickup

function AnnouncePickup()
{
	local @NULL Receiver;

	// End:0x68
	if(__NFUN_130__(P2Pawn(Receiver).bPlayer, __NFUN_119__(P2GameInfoSingle(Level.Game), none)))
	{
		Level.ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "PLBase.PLPlayer bDong"), "true"));
	}
	super.AnnouncePickup(Receiver);
	return;
}
