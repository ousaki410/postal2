Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.AddDefaultInventory'
function AddDefaultInventory()
{
	// End:0x72
	if(__NFUN_129__(bGotDefaultInventory))
	{
		LeftHandBird = HandsWeapon(CreateInventoryByClass(LeftHandBirdClass));
		// End:0x6C
		if(__NFUN_119__(LeftHandBird, none))
		{
			LeftHandBird.__NFUN_113__('Idle');
			LeftHandBird.bJustMade = false;
			// End:0x6C
			if(__NFUN_119__(Controller, none))
			{
				Controller.NotifyAddInventory(LeftHandBird);
			}
		}
		super(AWPerson).AddDefaultInventory();
	}
	return;
}
