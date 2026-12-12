Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.DetachScreens'
function DetachScreens()
{
	// End:0x162
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		// End:0x48
		if(__NFUN_119__(MyMapScreen, none))
		{
			Player.InteractionMaster.RemoveInteraction(MyMapScreen);
			MyMapScreen = none;
		}
		// End:0x77
		if(__NFUN_119__(MyNewsScreen, none))
		{
			Player.InteractionMaster.RemoveInteraction(MyNewsScreen);
			MyNewsScreen = none;
		}
		// End:0xA6
		if(__NFUN_119__(MyVoteScreen, none))
		{
			Player.InteractionMaster.RemoveInteraction(MyVoteScreen);
			MyVoteScreen = none;
		}
		// End:0xD5
		if(__NFUN_119__(MyPickScreen, none))
		{
			Player.InteractionMaster.RemoveInteraction(MyPickScreen);
			MyPickScreen = none;
		}
		// End:0x104
		if(__NFUN_119__(MyLoadScreen, none))
		{
			Player.InteractionMaster.RemoveInteraction(MyLoadScreen);
			MyLoadScreen = none;
		}
		// End:0x133
		if(__NFUN_119__(MyClothesScreen, none))
		{
			Player.InteractionMaster.RemoveInteraction(MyClothesScreen);
			MyClothesScreen = none;
		}
		// End:0x162
		if(__NFUN_119__(MyStatsScreen, none))
		{
			Player.InteractionMaster.RemoveInteraction(MyStatsScreen);
			MyStatsScreen = none;
		}
	}
	return;
}
