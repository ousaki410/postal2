Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInv.Activate'
function Activate()
{
	local @NULL PC;

	// End:0x12
	if(__NFUN_155__(int(WishType), int(0)))
	{
		return;
	}
	// End:0x40
	if(__NFUN_119__(Pawn(Owner), none))
	{
		PC = PlayerController(Pawn(Owner).Controller);
	}
	// End:0xB0
	if(__NFUN_119__(PC, none))
	{
		WishMenu = LeprechaunGaryInteraction(PC.Player.InteractionMaster.AddInteraction("Postal2Holidays.LeprechaunGaryInteraction", PC.Player));
	}
	// End:0xCB
	if(__NFUN_119__(WishMenu, none))
	{
		WishMenu.LeprechaunInv = self;
	}
	return;
}
