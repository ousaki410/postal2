// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.EnsmallenTrigger.MaybeTrigger

function MaybeTrigger()
{
	local @NULL Victim;

	i = 0;
	J0x07:

	// End:0x83 [Loop If]
	if(__NFUN_150__(i, Events.Length))
	{
		// End:0x79
		if(__NFUN_254__(Events[i].ActorTag, Victim.Tag))
		{
			TriggerEvent(Events[i].TriggerEvent, self, EventInstigator);
			bDontShrink = __NFUN_132__(bDontShrink, Events[i].bDontShrink);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return bDontShrink;
	return;
}
