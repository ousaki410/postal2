Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.QuickSave'
exec function QuickSave()
{
	local float CurTime;

	// End:0xA5
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).TryQuickSave(self)))
	{
		CurTime = Level.TimeSeconds;
		// End:0x9A
		if(__NFUN_130__(__NFUN_181__(LastQuickSaveTime, float(0)), __NFUN_176__(__NFUN_175__(CurTime, LastQuickSaveTime), float(60))))
		{
			MyPawn.Say(MyPawn.myDialog.lDude_SaveTooMuch);
		}
		LastQuickSaveTime = CurTime;
	}
	return;
}
