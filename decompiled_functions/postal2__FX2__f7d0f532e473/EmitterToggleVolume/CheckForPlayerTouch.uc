Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:334 Names Offset:64 Exports Count:152 Exports Offset:37720 Imports Count:156 Imports Offset:36360
GUID:39CABE214CE1128AD476C1A79E705F44
Generations Count:1
Performing command: 'obj decompile FX2.EmitterToggleVolume.CheckForPlayerTouch'
function CheckForPlayerTouch()
{
	local @NULL Other;

	// End:0xC2
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Pawn(Other).Controller, none)), __NFUN_119__(PlayerController(Pawn(Other).Controller), none)))
	{
		// End:0x70
		if(__NFUN_255__(Event, 'None'))
		{
			TriggerEvent(Event, self, Pawn(Other));
		}
		i = 0;
		J0x77:

		// End:0xC2 [Loop If]
		if(__NFUN_150__(i, MoreEvents.Length))
		{
			// End:0xB8
			if(__NFUN_255__(MoreEvents[i], 'None'))
			{
				TriggerEvent(MoreEvents[i], self, Pawn(Other));
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x77;
		}
	}
	return;
}
