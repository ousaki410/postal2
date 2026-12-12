Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.AddAnimalFriend'
function AddAnimalFriend()
{
	local @NULL newfriend;

	i = 0;
	J0x07:

	// End:0x3E [Loop If]
	if(__NFUN_150__(i, AnimalFriends.Length))
	{
		// End:0x34
		if(__NFUN_114__(AnimalFriends[i], newfriend))
		{
			bDontAdd = true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0x72
	if(__NFUN_129__(bDontAdd))
	{
		i = AnimalFriends.Length;
		AnimalFriends.Insert(i, 1);
		AnimalFriends[i] = newfriend;
	}
	return;
}
