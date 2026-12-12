Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.KeyEvent'
function KeyEvent()
{
	local byte Key;

	bRes = false;
	strkey = GetPlayerOwner().ConsoleCommand(__NFUN_168__("KEYNAME", string(Key)));
	// End:0x69
	if(__NFUN_130__(__NFUN_154__(int(Action), int(3)), bRejectNextInput))
	{
		bRejectNextInput = false;
		return super.KeyEvent(Key, Action, Delta);
	}
	// End:0x1DC
	if(__NFUN_132__(__NFUN_154__(int(Action), int(3)), __NFUN_130__(__NFUN_132__(__NFUN_154__(int(Action), int(1)), __NFUN_130__(__NFUN_130__(__NFUN_154__(int(Action), int(4)), __NFUN_179__(__NFUN_186__(Delta), 0.2500000)), __NFUN_176__(__NFUN_186__(Delta), 0.5000000))), __NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_153__(int(Key), int(200)), __NFUN_152__(int(Key), int(215))), __NFUN_130__(__NFUN_153__(int(Key), int(232)), __NFUN_152__(int(Key), int(235)))), __NFUN_130__(__NFUN_153__(int(Key), int(240)), __NFUN_152__(int(Key), int(243)))))))
	{
		// End:0x15B
		if(__NFUN_154__(int(HoldingButton), int(Key)))
		{
			return super.KeyEvent(Key, Action, Delta);			
		}
		else
		{
			HoldingButton = Key;
		}
		// End:0x1DC
		if(__NFUN_119__(winFocused, none))
		{
			switch(Key)
			{
				// End:0x190
				case 27:
					LookAndFeel.PlaySmallSound(self);
					// End:0x1CD
					break;
				// End:0xFFFF
				default:
					LookAndFeel.PlayBigSound(self);
					SetBinding(winFocused.iBindIndex, Key, winFocused.iCurCtrl);
					// End:0x1CD
					break;
					break;
			}
			bRes = true;
			SetNewBindingTarget(none);
		}
	}
	// End:0x204
	if(__NFUN_242__(bRes, false))
	{
		bRes = super.KeyEvent(Key, Action, Delta);
	}
	return bRes;
	return;
}
