Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPulldownMenu.KeyDown'
function KeyDown()
{
	local int Key;

	i = Selected;
	switch(Key)
	{
		// End:0x20
		case 27:
			CloseUp();
			// End:0x445
			break;
		// End:0x129
		case 38:
			// End:0x66
			if(__NFUN_132__(__NFUN_114__(i, none), __NFUN_114__(i, Items.Next)))
			{
				i = UWindowPulldownMenuItem(Items.Last);				
			}
			else
			{
				i = UWindowPulldownMenuItem(i.Prev);
			}
			// End:0xA6
			if(__NFUN_114__(i, none))
			{
				i = UWindowPulldownMenuItem(Items.Last);				
			}
			else
			{
				// End:0xD5
				if(__NFUN_122__(i.Caption, "-"))
				{
					i = UWindowPulldownMenuItem(i.Prev);
				}
			}
			// End:0xF9
			if(__NFUN_114__(i, none))
			{
				i = UWindowPulldownMenuItem(Items.Last);
			}
			// End:0x11B
			if(__NFUN_114__(i.SubMenu, none))
			{
				PerformSelect(i);				
			}
			else
			{
				Selected = i;
			}
			// End:0x445
			break;
		// End:0x218
		case 40:
			// End:0x155
			if(__NFUN_114__(i, none))
			{
				i = UWindowPulldownMenuItem(Items.Next);				
			}
			else
			{
				i = UWindowPulldownMenuItem(i.Next);
			}
			// End:0x195
			if(__NFUN_114__(i, none))
			{
				i = UWindowPulldownMenuItem(Items.Next);				
			}
			else
			{
				// End:0x1C4
				if(__NFUN_122__(i.Caption, "-"))
				{
					i = UWindowPulldownMenuItem(i.Next);
				}
			}
			// End:0x1E8
			if(__NFUN_114__(i, none))
			{
				i = UWindowPulldownMenuItem(Items.Next);
			}
			// End:0x20A
			if(__NFUN_114__(i.SubMenu, none))
			{
				PerformSelect(i);				
			}
			else
			{
				Selected = i;
			}
			// End:0x445
			break;
		// End:0x2B1
		case 37:
			// End:0x272
			if(__NFUN_119__(UWindowPulldownMenuItem(Owner), none))
			{
				UWindowPulldownMenuItem(Owner).Owner.PerformSelect(none);
				UWindowPulldownMenuItem(Owner).Owner.Selected = UWindowPulldownMenuItem(Owner);
			}
			// End:0x2AE
			if(__NFUN_119__(UWindowMenuBarItem(Owner), none))
			{
				UWindowMenuBarItem(Owner).Owner.KeyDown(Key, X, Y);
			}
			// End:0x445
			break;
		// End:0x3C2
		case 39:
			// End:0x329
			if(__NFUN_130__(__NFUN_119__(i, none), __NFUN_119__(i.SubMenu, none)))
			{
				Selected = none;
				PerformSelect(i);
				i.SubMenu.Selected = UWindowPulldownMenuItem(i.SubMenu.Items.Next);				
			}
			else
			{
				// End:0x383
				if(__NFUN_119__(UWindowPulldownMenuItem(Owner), none))
				{
					UWindowPulldownMenuItem(Owner).Owner.PerformSelect(none);
					UWindowPulldownMenuItem(Owner).Owner.KeyDown(Key, X, Y);
				}
				// End:0x3BF
				if(__NFUN_119__(UWindowMenuBarItem(Owner), none))
				{
					UWindowMenuBarItem(Owner).Owner.KeyDown(Key, X, Y);
				}
			}
			// End:0x445
			break;
		// End:0x442
		case 13:
			// End:0x3F0
			if(__NFUN_119__(i.SubMenu, none))
			{
				Selected = none;
				PerformSelect(i);				
			}
			else
			{
				// End:0x43F
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Selected, none), __NFUN_123__(Selected.Caption, "-")), __NFUN_129__(Selected.bDisabled)))
				{
					BeforeExecuteItem(Selected);
					ExecuteItem(Selected);
				}
			}
			// End:0x445
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
