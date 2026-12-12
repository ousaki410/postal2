Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.ListItem.RunTest'
function RunTest()
{
	local @NULL test;

	__NFUN_231__("Test: Init 'B'");
	test = new (none) Class'UTServerAdmin.ListItem';
	test.Tag = "B";
	test.Data = "B";
	__NFUN_231__(__NFUN_112__("  => Test=", string(test)));
	TempItem = new (none) Class'UTServerAdmin.ListItem';
	TempItem.Tag = "A";
	TempItem.Data = "A";
	__NFUN_231__("Test: AddSort 'A'");
	test.AddSortedElement(test, TempItem);
	__NFUN_231__(__NFUN_112__("  => Test=", string(test)));
	TempItem = test;
	J0xDF:

	// End:0x156 [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  => Tag=", TempItem.Tag), " Prev="), string(TempItem.Prev)), " Next="), string(TempItem.Next)));
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0xDF;
	}
	TempItem = new (none) Class'UTServerAdmin.ListItem';
	TempItem.Tag = "D";
	TempItem.Data = "D";
	__NFUN_231__("Test: AddSort 'D'");
	test.AddSortedElement(test, TempItem);
	__NFUN_231__(__NFUN_112__("  => Test=", string(test)));
	TempItem = test;
	J0x1D9:

	// End:0x250 [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  => Tag=", TempItem.Tag), " Prev="), string(TempItem.Prev)), " Next="), string(TempItem.Next)));
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x1D9;
	}
	TempItem = new (none) Class'UTServerAdmin.ListItem';
	TempItem.Tag = "C";
	TempItem.Data = "C";
	__NFUN_231__("Test: AddSort 'C'");
	test.AddSortedElement(test, TempItem);
	__NFUN_231__(__NFUN_112__("  => Test=", string(test)));
	TempItem = test;
	J0x2D3:

	// End:0x34A [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  => Tag=", TempItem.Tag), " Prev="), string(TempItem.Prev)), " Next="), string(TempItem.Next)));
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x2D3;
	}
	__NFUN_231__("");
	__NFUN_231__("Test: Delete 'C'");
	test.DeleteElement(test, "C");
	__NFUN_231__(__NFUN_112__("  => Test=", string(test)));
	TempItem = test;
	J0x39B:

	// End:0x412 [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  => Tag=", TempItem.Tag), " Prev="), string(TempItem.Prev)), " Next="), string(TempItem.Next)));
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x39B;
	}
	__NFUN_231__("Test: Delete 'D'");
	test.DeleteElement(test, "D");
	__NFUN_231__(__NFUN_112__("  => Test=", string(test)));
	TempItem = test;
	J0x45F:

	// End:0x4D6 [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  => Tag=", TempItem.Tag), " Prev="), string(TempItem.Prev)), " Next="), string(TempItem.Next)));
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x45F;
	}
	__NFUN_231__("Test: Delete 'A'");
	test.DeleteElement(test, "A");
	__NFUN_231__(__NFUN_112__("  => Test=", string(test)));
	TempItem = test;
	J0x523:

	// End:0x59A [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  => Tag=", TempItem.Tag), " Prev="), string(TempItem.Prev)), " Next="), string(TempItem.Next)));
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x523;
	}
	__NFUN_231__("Test: Delete 'B'");
	test.DeleteElement(test, "B");
	__NFUN_231__(__NFUN_112__("  => Test=", string(test)));
	TempItem = test;
	J0x5E7:

	// End:0x65E [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  => Tag=", TempItem.Tag), " Prev="), string(TempItem.Prev)), " Next="), string(TempItem.Next)));
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x5E7;
	}
	return;
}
