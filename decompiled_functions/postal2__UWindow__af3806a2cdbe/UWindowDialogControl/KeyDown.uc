Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowDialogControl.KeyDown'
function KeyDown()
{
	local int Key;

	P = Root.GetPlayerOwner();
	switch(Key)
	{
		// End:0xA0
		case int(P.Player.Console.9):
			// End:0x9D
			if(__NFUN_119__(TabNext, none))
			{
				N = TabNext;
				J0x54:

				// End:0x8C [Loop If]
				if(__NFUN_130__(__NFUN_119__(N, self), __NFUN_129__(N.bWindowVisible)))
				{
					N = N.TabNext;
					// [Loop Continue]
					goto J0x54;
				}
				N.ActivateWindow(0, false);
			}
			// End:0xBB
			break;
		// End:0xFFFF
		default:
			super.KeyDown(Key, X, Y);
			// End:0xBB
			break;
			break;
	}
	return;
}
