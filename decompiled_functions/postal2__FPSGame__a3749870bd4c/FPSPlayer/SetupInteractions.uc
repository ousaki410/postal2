Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPlayer.SetupInteractions'
function SetupInteractions()
{
	local int i;

	i = 0;
	J0x07:

	// End:0xA9 [Loop If]
	if(__NFUN_150__(i, Player.LocalInteractions.Length))
	{
		// End:0x61
		if(__NFUN_119__(JoyMouseInteraction(Player.LocalInteractions[i]), none))
		{
			JoyMouse = JoyMouseInteraction(Player.LocalInteractions[i]);
			// [Explicit Continue]
			goto J0x9F;
		}
		// End:0x9F
		if(__NFUN_119__(InputTrackerInteraction(Player.LocalInteractions[i]), none))
		{
			InputTracker = InputTrackerInteraction(Player.LocalInteractions[i]);
		}
		J0x9F:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0xE3
	if(__NFUN_114__(JoyMouse, none))
	{
		JoyMouse = JoyMouseInteraction(Player.InteractionMaster.AddInteraction(string(JoyMouseInteractionClass), Player));
	}
	// End:0x11D
	if(__NFUN_114__(InputTracker, none))
	{
		InputTracker = InputTrackerInteraction(Player.InteractionMaster.AddInteraction(string(InputTrackerInteractionClass), Player));
	}
	return;
}
