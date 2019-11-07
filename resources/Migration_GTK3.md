# Migration from GTK2 to GTK3
As Gtk2 is no longer supported on Debian and Ubuntu, the migration is welcome to keep GCstar up-to-date. 

## Plan

- Try to rapidly achieve a version with the major screens and dialog
- Commenting some non essentiel code with #GTK to come back later to fix it
- Identify systematic refactoring (from the docs)
- Test on Windows, Linux, MacOS

## Status

- refactoring for tooltips (set_tip to set_tooltip on widget)
- change Combo to ComboBox or ComboBoxText
- some functions changes by prefixing with set_ or get_
- some class methods call changed from -> to ::
- changes to radiobutton
- adaptation to models where tables are missing cols or rows
- models fixed for missing cols or rows attributes

## To check

- append_page_menu, append_page
- ->window->set_cursor








