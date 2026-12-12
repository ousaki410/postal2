Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuEula.CreateMenuContents'
function CreateMenuContents()
{
	local string Str;

	Str = P2GameInfo(Root.GetLevel().Game).GetIssuedTo();
	Msg[__NFUN_165__(iEntry)] = __NFUN_112__("This demo of the game \"Postal 2\" (the \"Game\") has been loaned to ", Str);
	Msg[__NFUN_165__(iEntry)] = " solely for evaluation and/or testing purposes.  The Game is a trade secret of Running With ";
	Msg[__NFUN_165__(iEntry)] = __NFUN_112__(__NFUN_112__("Scissors (\"RWS\") and has been encoded with a unique serial number issued solely to ", Str), ".   Viewing and/or use of ");
	Msg[__NFUN_165__(iEntry)] = "the Game should be limited to \"need to know\" employees who are subject to similar confidentiality obligations.  The ";
	Msg[__NFUN_165__(iEntry)] = "Game can be copied to only one hard drive at a time and must be deleted immediately afterwards.  No additional copies of ";
	Msg[__NFUN_165__(iEntry)] = "this Game may be made.   RWS will pursue any and all legal remedies available to RWS if this copy of the Game is leaked to ";
	Msg[__NFUN_165__(iEntry)] = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("the internet or made public by any other means.  Click ACCEPT if ", Str), " accepts these terms or EXIT if "), Str), " does not.");
	super.CreateMenuContents();
	AddTitle(__NFUN_112__(P2GameInfo(Root.GetLevel().Game).GetIssuedTo(), " Version"), 6, 2);
	ItemAlign = 0;
	TextItem = AddWrappedTextItem(Msg, 300.0000000, 4, ItemAlign);
	TextItem.SetTextColor(HintColor);
	AcceptChoice = AddChoice("Accept", "", 5, ItemAlign);
	ExitChoice = AddChoice("Exit", "", 5, ItemAlign);
	return;
}
