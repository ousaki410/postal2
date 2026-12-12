Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStarterFollow.TriggerNextPuddle'
function TriggerNextPuddle()
{
	// End:0x20C
	if(__NFUN_119__(GasSource, none))
	{
		// End:0x7B
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(GasSource.Next, none), __NFUN_129__(GasSource.Next.bDeleteMe)), __NFUN_129__(GasSource.Next.bOnFire)))
		{
			GasSource.Next.SetAblaze(Location, false);
		}
		// End:0xEB
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(GasSource.Prev, none), __NFUN_129__(GasSource.Prev.bDeleteMe)), __NFUN_129__(GasSource.Prev.bOnFire)))
		{
			GasSource.Prev.SetAblaze(Location, false);
		}
		// End:0x158
		if(__NFUN_130__(__NFUN_119__(GasSource.Next, none), __NFUN_129__(GasSource.Next.bDeleteMe)))
		{
			// End:0x158
			if(__NFUN_114__(GasSource.Next.Prev, GasSource))
			{
				GasSource.Next.Prev = none;
			}
		}
		// End:0x1C5
		if(__NFUN_130__(__NFUN_119__(GasSource.Prev, none), __NFUN_129__(GasSource.Prev.bDeleteMe)))
		{
			// End:0x1C5
			if(__NFUN_114__(GasSource.Prev.Next, GasSource))
			{
				GasSource.Prev.Next = none;
			}
		}
		GasSource.Prev = none;
		GasSource.Next = none;
		// End:0x205
		if(__NFUN_129__(GasSource.bDeleteMe))
		{
			GasSource.__NFUN_279__();
		}
		GasSource = none;
	}
	return;
}
