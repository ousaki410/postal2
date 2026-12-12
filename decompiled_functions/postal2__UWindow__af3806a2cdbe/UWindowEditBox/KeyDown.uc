Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowEditBox.KeyDown'
function KeyDown()
{
	local int Key;

	bKeyDown = true;
	switch(Key)
	{
		// End:0x1F
		case 17:
			bControlDown = true;
			// End:0x3AF
			break;
		// End:0x2F
		case 16:
			bShiftDown = true;
			// End:0x3AF
			break;
		// End:0x37
		case 27:
			// End:0x3AF
			break;
		// End:0xA3
		case 13:
			// End:0xA0
			if(bCanEdit)
			{
				// End:0x98
				if(bHistory)
				{
					// End:0x8D
					if(__NFUN_123__(Value, ""))
					{
						CurrentHistory = UWindowEditBoxHistory(HistoryList.Insert(Class'UWindow.UWindowEditBoxHistory'));
						CurrentHistory.HistoryText = Value;
					}
					CurrentHistory = HistoryList;
				}
				Notify(7);
			}
			// End:0x3AF
			break;
		// End:0xBC
		case 236:
			// End:0xB9
			if(bCanEdit)
			{
				Notify(14);
			}
			// End:0x3AF
			break;
		// End:0xD5
		case 237:
			// End:0xD2
			if(bCanEdit)
			{
				Notify(15);
			}
			// End:0x3AF
			break;
		// End:0x106
		case 39:
			// End:0xFB
			if(bCanEdit)
			{
				// End:0xF5
				if(bControlDown)
				{
					WordRight();					
				}
				else
				{
					MoveRight();
				}
			}
			bAllSelected = false;
			// End:0x3AF
			break;
		// End:0x137
		case 37:
			// End:0x12C
			if(bCanEdit)
			{
				// End:0x126
				if(bControlDown)
				{
					WordLeft();					
				}
				else
				{
					MoveLeft();
				}
			}
			bAllSelected = false;
			// End:0x3AF
			break;
		// End:0x1AF
		case 38:
			// End:0x1AC
			if(__NFUN_130__(bCanEdit, bHistory))
			{
				bAllSelected = false;
				// End:0x1AC
				if(__NFUN_130__(__NFUN_119__(CurrentHistory, none), __NFUN_119__(CurrentHistory.Next, none)))
				{
					CurrentHistory = UWindowEditBoxHistory(CurrentHistory.Next);
					SetValue(CurrentHistory.HistoryText);
					MoveEnd();
				}
			}
			// End:0x3AF
			break;
		// End:0x227
		case 40:
			// End:0x224
			if(__NFUN_130__(bCanEdit, bHistory))
			{
				bAllSelected = false;
				// End:0x224
				if(__NFUN_130__(__NFUN_119__(CurrentHistory, none), __NFUN_119__(CurrentHistory.Prev, none)))
				{
					CurrentHistory = UWindowEditBoxHistory(CurrentHistory.Prev);
					SetValue(CurrentHistory.HistoryText);
					MoveEnd();
				}
			}
			// End:0x3AF
			break;
		// End:0x246
		case 36:
			// End:0x23B
			if(bCanEdit)
			{
				MoveHome();
			}
			bAllSelected = false;
			// End:0x3AF
			break;
		// End:0x265
		case 35:
			// End:0x25A
			if(bCanEdit)
			{
				MoveEnd();
			}
			bAllSelected = false;
			// End:0x3AF
			break;
		// End:0x296
		case 8:
			// End:0x28B
			if(bCanEdit)
			{
				// End:0x285
				if(bAllSelected)
				{
					Clear();					
				}
				else
				{
					Backspace();
				}
			}
			bAllSelected = false;
			// End:0x3AF
			break;
		// End:0x2C7
		case 46:
			// End:0x2BC
			if(bCanEdit)
			{
				// End:0x2B6
				if(bAllSelected)
				{
					Clear();					
				}
				else
				{
					Delete();
				}
			}
			bAllSelected = false;
			// End:0x3AF
			break;
		// End:0x2CC
		case 190:
		// End:0x2EA
		case 110:
			// End:0x2E7
			if(bNumericFloat)
			{
				Insert(byte(__NFUN_237__(".")));
			}
			// End:0x3AF
			break;
		// End:0xFFFF
		default:
			// End:0x36B
			if(bControlDown)
			{
				// End:0x31C
				if(__NFUN_132__(__NFUN_154__(Key, __NFUN_237__("c")), __NFUN_154__(Key, __NFUN_237__("C"))))
				{
					EditCopy();
				}
				// End:0x342
				if(__NFUN_132__(__NFUN_154__(Key, __NFUN_237__("v")), __NFUN_154__(Key, __NFUN_237__("V"))))
				{
					EditPaste();
				}
				// End:0x368
				if(__NFUN_132__(__NFUN_154__(Key, __NFUN_237__("x")), __NFUN_154__(Key, __NFUN_237__("X"))))
				{
					EditCut();
				}				
			}
			else
			{
				// End:0x397
				if(__NFUN_119__(NotifyOwner, none))
				{
					NotifyOwner.KeyDown(Key, X, Y);					
				}
				else
				{
					super.KeyDown(Key, X, Y);
				}
			}
			// End:0x3AF
			break;
			break;
	}
	return;
}
