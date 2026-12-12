Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.IWant'
exec function IWant()
{
	local string S;

	// End:0x1C
	if(__NFUN_129__(RecordCheater(__NFUN_168__("IWant", S), false)))
	{
		return;
	}
	NewInv = Class<Inventory>(DynamicLoadObject(S, Class'Core.Class'));
	thisinv = P2Pawn(Outer.Pawn).CreateInventoryByClass(NewInv, CreatedNow);
	// End:0xBE
	if(__NFUN_119__(thisinv, none))
	{
		P2Player(Outer).CommentOnCheating();
		// End:0xBB
		if(__NFUN_154__(int(CreatedNow), 0))
		{
			pinv = P2PowerupInv(thisinv);
			// End:0xBB
			if(__NFUN_119__(pinv, none))
			{
				pinv.AddAmount(1);
			}
		}		
	}
	else
	{
		DudePlayer(Outer).MyPawn.__NFUN_264__(WrongItemSound[__NFUN_167__(WrongItemSound.Length)]);
	}
	return;
}
