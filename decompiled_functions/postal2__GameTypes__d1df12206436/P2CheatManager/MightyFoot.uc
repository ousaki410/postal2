Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.MightyFoot'
exec function MightyFoot()
{
	local @NULL p2p;

	// End:0x1A
	if(__NFUN_129__(RecordCheater("MightyFoot", true)))
	{
		return;
	}
	P2GameInfoSingle(Outer.Level.Game).TheGameState.bMightyFoot = __NFUN_129__(P2GameInfoSingle(Outer.Level.Game).TheGameState.bMightyFoot);
	p2p = P2Player(Outer).MyPawn;
	// End:0xE3
	if(P2GameInfoSingle(Outer.Level.Game).TheGameState.bMightyFoot)
	{
		thisinv = p2p.CreateInventoryByClass(Class'AWPStuff.MightyFootWeapon');		
	}
	else
	{
		thisinv = p2p.CreateInventoryByClass(Class'Inventory.FootWeapon');
	}
	// End:0x1AC
	if(__NFUN_119__(FootWeapon(thisinv), none))
	{
		p2p.MyFoot = P2Weapon(thisinv);
		p2p.MyFoot.__NFUN_113__('Idle');
		p2p.MyFoot.bJustMade = false;
		// End:0x193
		if(__NFUN_119__(p2p.Controller, none))
		{
			p2p.Controller.NotifyAddInventory(p2p.MyFoot);
		}
		p2p.ClientSetFoot(P2Weapon(thisinv));
	}
	// End:0x207
	if(P2GameInfoSingle(Outer.Level.Game).TheGameState.bMightyFoot)
	{
		Outer.ClientMessage("Mighty Foot activated");		
	}
	else
	{
		Outer.ClientMessage("Mighty Foot deactivated");
	}
	return;
}
