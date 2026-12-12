Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuImage.SetButtonLocations'
function SetButtonLocations()
{
	local float W;

	// End:0x129
	if(__NFUN_129__(bModernNoStretch))
	{
		iIter = 0;
		J0x12:

		// End:0x126 [Loop If]
		if(__NFUN_130__(__NFUN_150__(iIter, MenuItems.Length), __NFUN_150__(iIter, aregButtons.Length)))
		{
			MenuItems[iIter].Window.BringToFront();
			MenuItems[iIter].Window.WinLeft = __NFUN_172__(__NFUN_171__(W, float(aregButtons[iIter].X)), 640.0000000);
			MenuItems[iIter].Window.WinTop = __NFUN_172__(__NFUN_171__(H, float(aregButtons[iIter].Y)), 480.0000000);
			MenuItems[iIter].Window.SetSize(__NFUN_172__(__NFUN_171__(W, float(aregButtons[iIter].W)), 640.0000000), __NFUN_172__(__NFUN_171__(H, float(aregButtons[iIter].H)), 480.0000000));
			__NFUN_165__(iIter);
			// [Loop Continue]
			goto J0x12;
		}		
	}
	else
	{
		// End:0x159
		if(__NFUN_181__(__NFUN_172__(W, H), 1.3333334))
		{
			NearestFourByThree = __NFUN_171__(1.3333334, __NFUN_171__(H, float(1)));			
		}
		else
		{
			NearestFourByThree = W;
		}
		offsetX = __NFUN_175__(__NFUN_172__(W, float(2)), __NFUN_172__(NearestFourByThree, float(2)));
		iIter = 0;
		J0x189:

		// End:0x2A4 [Loop If]
		if(__NFUN_130__(__NFUN_150__(iIter, MenuItems.Length), __NFUN_150__(iIter, aregButtons.Length)))
		{
			MenuItems[iIter].Window.BringToFront();
			MenuItems[iIter].Window.WinLeft = __NFUN_174__(offsetX, __NFUN_172__(__NFUN_171__(NearestFourByThree, float(aregButtons[iIter].X)), 640.0000000));
			MenuItems[iIter].Window.WinTop = __NFUN_172__(__NFUN_171__(H, float(aregButtons[iIter].Y)), 480.0000000);
			MenuItems[iIter].Window.SetSize(__NFUN_172__(__NFUN_171__(W, float(aregButtons[iIter].W)), 640.0000000), __NFUN_172__(__NFUN_171__(H, float(aregButtons[iIter].H)), 480.0000000));
			__NFUN_165__(iIter);
			// [Loop Continue]
			goto J0x189;
		}
	}
	return;
}
