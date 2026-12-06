{ self, ... }:
{
  flake.nixosModules.yazi =
    { pkgs, ... }:
    {
      environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.yazi ];
    };

  flake.wrappers.yazi =
    {
      wlib,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [ wlib.wrapperModules.yazi ];

      plugins = {
        inherit (pkgs.yaziPlugins)
          wl-clipboard
          zoom
          ;
      };

      runtimePkgs = [
        pkgs.imagemagick
        pkgs.zoxide
        pkgs.fzf
      ]
      ++ lib.optional pkgs.stdenv.hostPlatform.isLinux pkgs.wl-clipboard;

      settings.keymap.mgr.prepend_keymap = [
        {
          on = "<C-y>";
          run = "plugin wl-clipboard";
          desc = "Copy to the system clipboard";
        }
        {
          on = "<A-i>";
          run = "plugin zoom 1";
          desc = "Zoom in hovered file";
        }
        {
          on = "<A-o>";
          run = "plugin zoom -1";
          desc = "Zoom out hovered file";
        }
      ];

      settings.yazi = {
        confirm = {
          delete_offset = [
            0
            0
            70
            20
          ];
          delete_origin = "center";
          delete_title = "Permanently delete {n} selected file{s}?";
          overwrite_body = "Will overwrite the following file:";
          overwrite_offset = [
            0
            0
            50
            15
          ];
          overwrite_origin = "center";
          overwrite_title = "Overwrite file?";
          quit_body = ''
            There are unfinished tasks, quit anyway?
            (Open task manager with default key 'w')'';
          quit_offset = [
            0
            0
            50
            15
          ];
          quit_origin = "center";
          quit_title = "Quit?";
          trash_offset = [
            0
            0
            70
            20
          ];
          trash_origin = "center";
          trash_title = "Trash {n} selected file{s}?";
        };
        input = {
          cd_offset = [
            0
            2
            50
            3
          ];
          cd_origin = "top-center";
          cd_title = "Change directory:";
          create_offset = [
            0
            2
            50
            3
          ];
          create_origin = "top-center";
          create_title = [
            "Create:"
            "Create (dir):"
          ];
          cursor_blink = false;
          filter_offset = [
            0
            2
            50
            3
          ];
          filter_origin = "top-center";
          filter_title = "Filter:";
          find_offset = [
            0
            2
            50
            3
          ];
          find_origin = "top-center";
          find_title = [
            "Find next:"
            "Find previous:"
          ];
          rename_offset = [
            0
            1
            50
            3
          ];
          rename_origin = "hovered";
          rename_title = "Rename:";
          search_offset = [
            0
            2
            50
            3
          ];
          search_origin = "top-center";
          search_title = "Search via {n}:";
          shell_offset = [
            0
            2
            50
            3
          ];
          shell_origin = "top-center";
          shell_title = [
            "Shell:"
            "Shell (block):"
          ];
        };
        mgr = {
          linemode = "size";
          mouse_events = [
            "click"
            "scroll"
            "drag"
          ];
          ratio = [
            1
            4
            3
          ];
          scrolloff = 5;
          show_hidden = true;
          show_symlink = true;
          sort_by = "natural";
          sort_dir_first = true;
          sort_fallback = "alphabetical";
          sort_reverse = false;
          sort_sensitive = false;
          sort_translit = false;
        };
        open = {
          rules = [
            {
              mime = "folder/*";
              use = [
                "edit"
                "open"
                "reveal"
              ];
            }
            {
              mime = "image/*";
              use = [
                "image"
                "reveal"
              ];
            }
            {
              mime = "application/pdf";
              use = [
                "pdf"
                "reveal"
              ];
            }
            {
              mime = "video/*";
              use = [
                "video"
                "reveal"
              ];
            }
            {
              mime = "audio/*";
              use = [
                "play"
                "reveal"
              ];
            }
            {
              mime = "text/*";
              use = [
                "edit"
                "reveal"
              ];
            }
            {
              mime = "application/{json,ndjson,javascript,wine-extension-ini}";
              use = [
                "edit"
                "reveal"
              ];
            }
            {
              mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}";
              use = [
                "extract"
                "reveal"
              ];
            }
            {
              mime = "inode/empty";
              use = [
                "edit"
                "reveal"
              ];
            }
            {
              mime = "vfs/{absent,stale}";
              use = "download";
            }
            {
              mime = "trash/**";
              use = [
                "open"
                "trash"
              ];
            }
            {
              url = "*";
              use = [
                "open"
                "reveal"
              ];
            }
          ];
        };
        opener = {
          download = [
            {
              desc = "Download and open";
              run = "ya emit download --open %S";
            }
            {
              desc = "Download";
              run = "ya emit download %S";
            }
          ];
          edit = [
            {
              block = true;
              desc = "Neovim";
              run = "nvim %s";
            }
          ];
          extract = [
            {
              desc = "Extract here";
              run = "ya pub extract --list %s";
            }
          ];
          image = [
            {
              desc = "Open image";
              orphan = true;
              run = "nsxiv %s";
            }
          ];
          open = [
            {
              desc = "Open";
              for = "linux";
              run = "xdg-open %s1";
            }
            {
              desc = "Open";
              for = "macos";
              run = "open %s";
            }
            {
              desc = "Open";
              for = "windows";
              orphan = true;
              run = "start \"\" %s1";
            }
            {
              desc = "Open";
              for = "android";
              run = "termux-open %s1";
            }
          ];
          pdf = [
            {
              desc = "Open PDF";
              orphan = true;
              run = "zathura %s";
            }
          ];
          play = [
            {
              desc = "Play";
              for = "linux";
              orphan = true;
              run = "xdg-open %s1";
            }
            {
              desc = "Play";
              for = "macos";
              run = "open %s";
            }
            {
              desc = "Play";
              for = "windows";
              orphan = true;
              run = "start \"\" %s1";
            }
            {
              desc = "Play";
              for = "android";
              run = "termux-open %s1";
            }
            {
              block = true;
              desc = "Show media info";
              for = "unix";
              run = "mediainfo %s1; echo 'Press enter to exit'; read _";
            }
            {
              block = true;
              desc = "Show media info";
              for = "windows";
              run = "mediainfo %s1 & pause";
            }
          ];
          reveal = [
            {
              desc = "Reveal";
              for = "linux";
              run = "xdg-open %d1";
            }
            {
              desc = "Reveal";
              for = "macos";
              run = "open -R %s1";
            }
            {
              desc = "Reveal";
              for = "windows";
              orphan = true;
              run = "explorer /select,%s1";
            }
            {
              desc = "Reveal";
              for = "android";
              run = "termux-open %d1";
            }
            {
              block = true;
              desc = "Show EXIF";
              for = "unix";
              run = "clear; exiftool %s1; echo 'Press enter to exit'; read _";
            }
          ];
          trash = [
            {
              desc = "Restore selected files";
              run = "ya pub trash-restore --list %S";
            }
            {
              desc = "Empty trash bin";
              run = "ya pub trash-empty --list %S";
            }
          ];
          video = [
            {
              desc = "Play video";
              orphan = true;
              run = "mpv %s";
            }
          ];
        };
        pick = {
          open_offset = [
            0
            1
            50
            7
          ];
          open_origin = "hovered";
          open_title = "Open with:";
        };
        plugin = {
          fetchers = [
            {
              group = "mime";
              prio = "high";
              run = "mime.dir";
              url = "*/";
            }
            {
              group = "mime";
              prio = "high";
              run = "mime.local";
              url = "local://*";
            }
            {
              group = "mime";
              prio = "high";
              run = "mime.trash";
              url = "trash://*";
            }
            {
              group = "mime";
              prio = "high";
              run = "mime.remote";
              url = "remote://*";
            }
          ];
          preloaders = [
            {
              mime = "image/{avif,hei?,jxl}";
              run = "magick";
            }
            {
              mime = "image/svg+xml";
              run = "svg";
            }
            {
              mime = "image/*";
              run = "image";
            }
            {
              mime = "video/*";
              run = "video";
            }
            {
              mime = "application/pdf";
              run = "pdf";
            }
            {
              mime = "font/*";
              run = "font";
            }
            {
              mime = "application/ms-opentype";
              run = "font";
            }
            {
              mime = "trash/**";
              run = "trash";
            }
          ];
          previewers = [
            {
              mime = "folder/*";
              run = "folder";
            }
            {
              mime = "text/*";
              run = "code";
            }
            {
              mime = "application/{mbox,javascript,wine-extension-ini}";
              run = "code";
            }
            {
              mime = "application/{json,ndjson}";
              run = "json";
            }
            {
              mime = "image/{avif,hei?,jxl}";
              run = "magick";
            }
            {
              mime = "image/svg+xml";
              run = "svg";
            }
            {
              mime = "image/*";
              run = "image";
            }
            {
              mime = "video/*";
              run = "video";
            }
            {
              mime = "application/pdf";
              run = "pdf";
            }
            {
              mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}";
              run = "archive";
            }
            {
              mime = "application/{debian*-package,redhat-package-manager,rpm,android.package-archive}";
              run = "archive";
            }
            {
              run = "archive";
              url = "*.{AppImage,appimage}";
            }
            {
              mime = "application/{iso9660-image,qemu-disk,ms-wim,apple-diskimage}";
              run = "archive";
            }
            {
              mime = "application/virtualbox-{vhd,vhdx}";
              run = "archive";
            }
            {
              run = "archive";
              url = "*.{img,fat,ext,ext2,ext3,ext4,squashfs,ntfs,hfs,hfsx}";
            }
            {
              mime = "font/*";
              run = "font";
            }
            {
              mime = "application/ms-opentype";
              run = "font";
            }
            {
              mime = "inode/empty";
              run = "empty";
            }
            {
              mime = "vfs/*";
              run = "vfs";
            }
            {
              mime = "trash/**";
              run = "trash";
            }
            {
              mime = "null/*";
              run = "null";
            }
            {
              run = "file";
              url = "*";
            }
          ];
          spotters = [
            {
              mime = "multi/*";
              run = "multi";
            }
            {
              mime = "folder/*";
              run = "folder";
            }
            {
              mime = "text/*";
              run = "code";
            }
            {
              mime = "application/{mbox,javascript,wine-extension-ini}";
              run = "code";
            }
            {
              mime = "image/{avif,hei?,jxl}";
              run = "magick";
            }
            {
              mime = "image/svg+xml";
              run = "svg";
            }
            {
              mime = "image/*";
              run = "image";
            }
            {
              mime = "video/*";
              run = "video";
            }
            {
              mime = "vfs/*";
              run = "vfs";
            }
            {
              mime = "trash/**";
              run = "trash";
            }
            {
              mime = "null/*";
              run = "null";
            }
            {
              run = "file";
              url = "*";
            }
            {
              run = "file";
              url = "*/";
            }
          ];
        };
        preview = {
          cache_dir = "";
          image_delay = 30;
          image_filter = "triangle";
          image_quality = 75;
          max_height = 900;
          max_width = 600;
          tab_size = 2;
          ueberzug_offset = [
            0
            0
            0
            0
          ];
          ueberzug_scale = 1;
          wrap = "no";
        };
        tasks = {
          bizarre_retry = 3;
          fetch_workers = 5;
          file_workers = 3;
          image_alloc = 536870912;
          image_bound = [
            10000
            10000
          ];
          plugin_workers = 5;
          preload_workers = 2;
          process_workers = 5;
          suppress_preload = false;
        };
        which = {
          sort_by = "none";
          sort_reverse = false;
          sort_sensitive = false;
          sort_translit = false;
        };
      };

      settings.keymap = {
        cmp = {
          keymap = [
            {
              desc = "Cancel completion";
              on = "<C-c>";
              run = "close";
            }
            {
              desc = "Submit the completion";
              on = "<Tab>";
              run = "close --submit";
            }
            {
              desc = "Complete and submit the input";
              on = "<Enter>";
              run = [
                "close --submit"
                "input:close --submit"
              ];
            }
            {
              desc = "Previous item";
              on = "<A-k>";
              run = "arrow prev";
            }
            {
              desc = "Next item";
              on = "<A-j>";
              run = "arrow next";
            }
            {
              desc = "Previous item";
              on = "<Up>";
              run = "arrow prev";
            }
            {
              desc = "Next item";
              on = "<Down>";
              run = "arrow next";
            }
            {
              desc = "Previous item";
              on = "<C-p>";
              run = "arrow prev";
            }
            {
              desc = "Next item";
              on = "<C-n>";
              run = "arrow next";
            }
            {
              desc = "Open help";
              on = "~";
              run = "help";
            }
            {
              desc = "Open help";
              on = "<F1>";
              run = "help";
            }
          ];
        };
        confirm = {
          keymap = [
            {
              desc = "Cancel the confirm";
              on = "<Esc>";
              run = "close";
            }
            {
              desc = "Cancel the confirm";
              on = "<C-[>";
              run = "close";
            }
            {
              desc = "Cancel the confirm";
              on = "<C-c>";
              run = "close";
            }
            {
              desc = "Submit the confirm";
              on = "<Enter>";
              run = "close --submit";
            }
            {
              desc = "Cancel the confirm";
              on = "n";
              run = "close";
            }
            {
              desc = "Submit the confirm";
              on = "y";
              run = "close --submit";
            }
            {
              desc = "Previous line";
              on = "k";
              run = "arrow prev";
            }
            {
              desc = "Next line";
              on = "j";
              run = "arrow next";
            }
            {
              desc = "Previous line";
              on = "<Up>";
              run = "arrow prev";
            }
            {
              desc = "Next line";
              on = "<Down>";
              run = "arrow next";
            }
            {
              desc = "Open help";
              on = "~";
              run = "help";
            }
            {
              desc = "Open help";
              on = "<F1>";
              run = "help";
            }
          ];
        };
        help = {
          keymap = [
            {
              desc = "Enter normal mode, or hide help menu";
              on = "<Esc>";
              run = "escape";
            }
            {
              desc = "Enter normal mode, or hide help menu";
              on = "<C-[>";
              run = "escape";
            }
            {
              desc = "Close help menu";
              on = "<C-c>";
              run = "close";
            }
            {
              desc = "Close help menu and run selected action(s)";
              on = "<Enter>";
              run = "close --submit";
            }
            {
              desc = "Previous line";
              on = "k";
              run = "arrow prev";
            }
            {
              desc = "Next line";
              on = "j";
              run = "arrow next";
            }
            {
              desc = "Previous line";
              on = "<Up>";
              run = "arrow prev";
            }
            {
              desc = "Next line";
              on = "<Down>";
              run = "arrow next";
            }
            {
              desc = "Previous line";
              on = "<C-p>";
              run = "arrow prev";
            }
            {
              desc = "Next line";
              on = "<C-n>";
              run = "arrow next";
            }
          ];
        };
        input = {
          keymap = [
            {
              desc = "Cancel input";
              on = "<C-c>";
              run = "close";
            }
            {
              desc = "Submit input";
              on = "<Enter>";
              run = "close --submit";
            }
            {
              desc = "Back to normal mode, or cancel input";
              on = "<Esc>";
              run = "escape";
            }
            {
              desc = "Back to normal mode, or cancel input";
              on = "<C-[>";
              run = "escape";
            }
            {
              desc = "Enter insert mode";
              on = "i";
              run = "insert";
            }
            {
              desc = "Move to the BOL, and enter insert mode";
              on = "I";
              run = [
                "move first-char"
                "insert"
              ];
            }
            {
              desc = "Enter append mode";
              on = "a";
              run = "insert --append";
            }
            {
              desc = "Move to the EOL, and enter append mode";
              on = "A";
              run = [
                "move eol"
                "insert --append"
              ];
            }
            {
              desc = "Enter visual mode";
              on = "v";
              run = "visual";
            }
            {
              desc = "Replace a single character";
              on = "r";
              run = "replace";
            }
            {
              desc = "Select from BOL to EOL";
              on = "V";
              run = [
                "move bol"
                "visual"
                "move eol"
              ];
            }
            {
              desc = "Select from EOL to BOL";
              on = "<C-A>";
              run = [
                "move eol"
                "visual"
                "move bol"
              ];
            }
            {
              desc = "Select from BOL to EOL";
              on = "<C-E>";
              run = [
                "move bol"
                "visual"
                "move eol"
              ];
            }
            {
              desc = "Move back a character";
              on = "h";
              run = "move -1";
            }
            {
              desc = "Move forward a character";
              on = "l";
              run = "move 1";
            }
            {
              desc = "Move back a character";
              on = "<Left>";
              run = "move -1";
            }
            {
              desc = "Move forward a character";
              on = "<Right>";
              run = "move 1";
            }
            {
              desc = "Move back a character";
              on = "<C-b>";
              run = "move -1";
            }
            {
              desc = "Move forward a character";
              on = "<C-f>";
              run = "move 1";
            }
            {
              desc = "Move back to the start of the current or previous word";
              on = "b";
              run = "backward";
            }
            {
              desc = "Move back to the start of the current or previous WORD";
              on = "B";
              run = "backward wide";
            }
            {
              desc = "Move forward to the start of the next word";
              on = "w";
              run = "forward";
            }
            {
              desc = "Move forward to the start of the next WORD";
              on = "W";
              run = "forward wide";
            }
            {
              desc = "Move forward to the end of the current or next word";
              on = "e";
              run = "forward --end-of-word";
            }
            {
              desc = "Move forward to the end of the current or next WORD";
              on = "E";
              run = "forward wide --end-of-word";
            }
            {
              desc = "Move back to the start of the current or previous word";
              on = "<A-b>";
              run = "backward lean";
            }
            {
              desc = "Move forward to the end of the current or next word";
              on = "<A-f>";
              run = "forward lean --end-of-word";
            }
            {
              desc = "Move back to the start of the current or previous word";
              on = "<C-Left>";
              run = "backward lean";
            }
            {
              desc = "Move forward to the end of the current or next word";
              on = "<C-Right>";
              run = "forward lean --end-of-word";
            }
            {
              desc = "Move to the BOL";
              on = "0";
              run = "move bol";
            }
            {
              desc = "Move to the EOL";
              on = "$";
              run = "move eol";
            }
            {
              desc = "Move to the first non-whitespace character";
              on = "_";
              run = "move first-char";
            }
            {
              desc = "Move to the first non-whitespace character";
              on = "^";
              run = "move first-char";
            }
            {
              desc = "Move to the BOL";
              on = "<C-a>";
              run = "move bol";
            }
            {
              desc = "Move to the EOL";
              on = "<C-e>";
              run = "move eol";
            }
            {
              desc = "Move to the BOL";
              on = "<Home>";
              run = "move bol";
            }
            {
              desc = "Move to the EOL";
              on = "<End>";
              run = "move eol";
            }
            {
              desc = "Delete the character before the cursor";
              on = "<Backspace>";
              run = "backspace";
            }
            {
              desc = "Delete the character under the cursor";
              on = "<Delete>";
              run = "backspace --under";
            }
            {
              desc = "Delete the character before the cursor";
              on = "<C-h>";
              run = "backspace";
            }
            {
              desc = "Delete the character under the cursor";
              on = "<C-d>";
              run = "backspace --under";
            }
            {
              desc = "Kill backwards to the BOL";
              on = "<C-u>";
              run = "kill bol";
            }
            {
              desc = "Kill forwards to the EOL";
              on = "<C-k>";
              run = "kill eol";
            }
            {
              desc = "Kill backwards to the start of the current word";
              on = "<C-w>";
              run = "kill backward";
            }
            {
              desc = "Kill forwards to the end of the current word";
              on = "<A-d>";
              run = "kill forward";
            }
            {
              desc = "Kill backwards to the start of the current word";
              on = "<C-Backspace>";
              run = "kill backward";
            }
            {
              desc = "Kill forwards to the end of the current word";
              on = "<C-Delete>";
              run = "kill forward";
            }
            {
              desc = "Cut selected characters";
              on = "d";
              run = "delete --cut";
            }
            {
              desc = "Cut until EOL";
              on = "D";
              run = [
                "delete --cut"
                "move eol"
              ];
            }
            {
              desc = "Cut selected characters, and enter insert mode";
              on = "c";
              run = "delete --cut --insert";
            }
            {
              desc = "Cut until EOL, and enter insert mode";
              on = "C";
              run = [
                "delete --cut --insert"
                "move eol"
              ];
            }
            {
              desc = "Cut current character, and enter insert mode";
              on = "s";
              run = [
                "delete --cut --insert"
                "move 1"
              ];
            }
            {
              desc = "Cut from BOL until EOL, and enter insert mode";
              on = "S";
              run = [
                "move bol"
                "delete --cut --insert"
                "move eol"
              ];
            }
            {
              desc = "Cut current character";
              on = "x";
              run = [
                "delete --cut"
                "move 1 --in-operating"
              ];
            }
            {
              desc = "Copy selected characters";
              on = "y";
              run = "yank";
            }
            {
              desc = "Paste copied characters after the cursor";
              on = "p";
              run = "paste";
            }
            {
              desc = "Paste copied characters before the cursor";
              on = "P";
              run = "paste --before";
            }
            {
              desc = "Undo, or lowercase if in visual mode";
              on = "u";
              run = [
                "undo"
                "casefy lower"
              ];
            }
            {
              desc = "Uppercase";
              on = "U";
              run = "casefy upper";
            }
            {
              desc = "Redo the last operation";
              on = "<C-r>";
              run = "redo";
            }
            {
              desc = "Recall previous input";
              on = "k";
              run = "recall -1";
            }
            {
              desc = "Recall next input";
              on = "j";
              run = "recall 1";
            }
            {
              desc = "Recall previous input";
              on = "<Up>";
              run = "recall -1";
            }
            {
              desc = "Recall next input";
              on = "<Down>";
              run = "recall 1";
            }
            {
              desc = "Recall previous input";
              on = "<C-p>";
              run = "recall -1";
            }
            {
              desc = "Recall next input";
              on = "<C-n>";
              run = "recall 1";
            }
            {
              desc = "Open help";
              on = "~";
              run = "help";
            }
            {
              desc = "Open help";
              on = "<F1>";
              run = "help";
            }
          ];
        };
        mgr = {
          keymap = [
            {
              desc = "Exit visual mode, clear selection, or cancel search";
              on = "<Esc>";
              run = "escape";
            }
            {
              desc = "Exit visual mode, clear selection, or cancel search";
              on = "<C-[>";
              run = "escape";
            }
            {
              desc = "Quit the process";
              on = "q";
              run = "quit";
            }
            {
              desc = "Quit without outputting cwd-file";
              on = "Q";
              run = "quit --no-cwd-file";
            }
            {
              desc = "Close the current tab, or quit if it's last";
              on = "<C-c>";
              run = "close";
            }
            {
              desc = "Suspend the process";
              on = "<C-z>";
              run = "suspend";
            }
            {
              desc = "Previous file";
              on = "k";
              run = "arrow prev";
            }
            {
              desc = "Next file";
              on = "j";
              run = "arrow next";
            }
            {
              desc = "Previous file";
              on = "<Up>";
              run = "arrow prev";
            }
            {
              desc = "Next file";
              on = "<Down>";
              run = "arrow next";
            }
            {
              desc = "Go to top";
              on = [
                "g"
                "g"
              ];
              run = "arrow top";
            }
            {
              desc = "Go to bottom";
              on = "G";
              run = "arrow bot";
            }
            {
              desc = "Go to top";
              on = "<Home>";
              run = "arrow top";
            }
            {
              desc = "Go to bottom";
              on = "<End>";
              run = "arrow bot";
            }
            {
              desc = "Move cursor up half page";
              on = "<C-u>";
              run = "arrow -50%";
            }
            {
              desc = "Move cursor down half page";
              on = "<C-d>";
              run = "arrow 50%";
            }
            {
              desc = "Move cursor up one page";
              on = "<C-b>";
              run = "arrow -100%";
            }
            {
              desc = "Move cursor down one page";
              on = "<C-f>";
              run = "arrow 100%";
            }
            {
              desc = "Move cursor up half page";
              on = "<S-PageUp>";
              run = "arrow -50%";
            }
            {
              desc = "Move cursor down half page";
              on = "<S-PageDown>";
              run = "arrow 50%";
            }
            {
              desc = "Move cursor up one page";
              on = "<PageUp>";
              run = "arrow -100%";
            }
            {
              desc = "Move cursor down one page";
              on = "<PageDown>";
              run = "arrow 100%";
            }
            {
              desc = "Back to the parent directory";
              on = "h";
              run = "leave";
            }
            {
              desc = "Enter the child directory";
              on = "l";
              run = "enter";
            }
            {
              desc = "Back to the parent directory";
              on = "<Left>";
              run = "leave";
            }
            {
              desc = "Enter the child directory";
              on = "<Right>";
              run = "enter";
            }
            {
              desc = "Back to previous directory";
              on = "H";
              run = "back";
            }
            {
              desc = "Forward to next directory";
              on = "L";
              run = "forward";
            }
            {
              desc = "Toggle the current selection state";
              on = "<Space>";
              run = [
                "toggle"
                "arrow 1"
              ];
            }
            {
              desc = "Select all files";
              on = "<C-a>";
              run = "toggle_all --state=on";
            }
            {
              desc = "Invert selection of all files";
              on = "<C-r>";
              run = "toggle_all";
            }
            {
              desc = "Enter visual mode (selection mode)";
              on = "v";
              run = "visual_mode";
            }
            {
              desc = "Enter visual mode (unset mode)";
              on = "V";
              run = "visual_mode --unset";
            }
            {
              desc = "Seek up 5 units in the preview";
              on = "K";
              run = "seek -5";
            }
            {
              desc = "Seek down 5 units in the preview";
              on = "J";
              run = "seek 5";
            }
            {
              desc = "Spot hovered file";
              on = "<Tab>";
              run = "spot";
            }
            {
              desc = "Open selected files";
              on = "o";
              run = "open";
            }
            {
              desc = "Open selected files interactively";
              on = "O";
              run = "open --interactive";
            }
            {
              desc = "Open selected files";
              on = "<Enter>";
              run = "open";
            }
            {
              desc = "Open selected files interactively";
              on = "<S-Enter>";
              run = "open --interactive";
            }
            {
              desc = "Yank selected files (copy)";
              on = "y";
              run = "yank";
            }
            {
              desc = "Yank selected files (cut)";
              on = "x";
              run = "yank --cut";
            }
            {
              desc = "Paste yanked files";
              on = "p";
              run = "paste";
            }
            {
              desc = "Paste yanked files (overwrite if the destination exists)";
              on = "P";
              run = "paste --force";
            }
            {
              desc = "Symlink the absolute path of yanked files";
              on = "-";
              run = "link";
            }
            {
              desc = "Symlink the relative path of yanked files";
              on = "_";
              run = "link --relative";
            }
            {
              desc = "Hardlink yanked files";
              on = "<C-->";
              run = "hardlink";
            }
            {
              desc = "Cancel the yank status";
              on = "Y";
              run = "unyank";
            }
            {
              desc = "Cancel the yank status";
              on = "X";
              run = "unyank";
            }
            {
              desc = "Trash selected files";
              on = "d";
              run = "remove";
            }
            {
              desc = "Permanently delete selected files";
              on = "D";
              run = "remove --permanently";
            }
            {
              desc = "Create a file (ends with / for directories)";
              on = "a";
              run = "create";
            }
            {
              desc = "Bulk create files";
              on = "A";
              run = "bulk_create";
            }
            {
              desc = "Rename selected file(s)";
              on = "r";
              run = "rename --cursor=before_ext";
            }
            {
              desc = "Run a shell command";
              on = ";";
              run = "shell --interactive";
            }
            {
              desc = "Run a shell command (block until finishes)";
              on = ":";
              run = "shell --block --interactive";
            }
            {
              desc = "Toggle the visibility of hidden files";
              on = ".";
              run = "hidden toggle";
            }
            {
              desc = "Search files by name via fd";
              on = "s";
              run = "search --via=fd";
            }
            {
              desc = "Search files by content via ripgrep";
              on = "S";
              run = "search --via=rg";
            }
            {
              desc = "Cancel the ongoing search";
              on = "<C-s>";
              run = "escape --search";
            }
            {
              desc = "Jump to a file/directory via fzf";
              on = "z";
              run = "plugin fzf";
            }
            {
              desc = "Jump to a directory via zoxide";
              on = "Z";
              run = "plugin zoxide";
            }
            {
              desc = "Linemode: size";
              on = [
                "m"
                "s"
              ];
              run = "linemode size";
            }
            {
              desc = "Linemode: permissions";
              on = [
                "m"
                "p"
              ];
              run = "linemode permissions";
            }
            {
              desc = "Linemode: btime";
              on = [
                "m"
                "b"
              ];
              run = "linemode btime";
            }
            {
              desc = "Linemode: mtime";
              on = [
                "m"
                "m"
              ];
              run = "linemode mtime";
            }
            {
              desc = "Linemode: owner";
              on = [
                "m"
                "o"
              ];
              run = "linemode owner";
            }
            {
              desc = "Linemode: none";
              on = [
                "m"
                "n"
              ];
              run = "linemode none";
            }
            {
              desc = "Copy file path";
              on = [
                "c"
                "c"
              ];
              run = "copy path";
            }
            {
              desc = "Copy file URL";
              on = [
                "c"
                "C"
              ];
              run = "copy url";
            }
            {
              desc = "Copy directory path";
              on = [
                "c"
                "d"
              ];
              run = "copy dirpath";
            }
            {
              desc = "Copy directory URL";
              on = [
                "c"
                "D"
              ];
              run = "copy dirurl";
            }
            {
              desc = "Copy filename";
              on = [
                "c"
                "f"
              ];
              run = "copy filename";
            }
            {
              desc = "Copy filename without extension";
              on = [
                "c"
                "n"
              ];
              run = "copy name_without_ext";
            }
            {
              desc = "Filter files";
              on = "f";
              run = "filter --smart";
            }
            {
              desc = "Find next file";
              on = "/";
              run = "find --smart";
            }
            {
              desc = "Find previous file";
              on = "?";
              run = "find --previous --smart";
            }
            {
              desc = "Next found";
              on = "n";
              run = "find_arrow";
            }
            {
              desc = "Previous found";
              on = "N";
              run = "find_arrow --previous";
            }
            {
              desc = "Sort by modified time";
              on = [
                ","
                "m"
              ];
              run = [
                "sort mtime --reverse=no"
                "linemode mtime"
              ];
            }
            {
              desc = "Sort by modified time (reverse)";
              on = [
                ","
                "M"
              ];
              run = [
                "sort mtime --reverse=yes"
                "linemode mtime"
              ];
            }
            {
              desc = "Sort by birth time";
              on = [
                ","
                "b"
              ];
              run = [
                "sort btime --reverse=no"
                "linemode btime"
              ];
            }
            {
              desc = "Sort by birth time (reverse)";
              on = [
                ","
                "B"
              ];
              run = [
                "sort btime --reverse=yes"
                "linemode btime"
              ];
            }
            {
              desc = "Sort by extension";
              on = [
                ","
                "e"
              ];
              run = "sort extension --reverse=no";
            }
            {
              desc = "Sort by extension (reverse)";
              on = [
                ","
                "E"
              ];
              run = "sort extension --reverse=yes";
            }
            {
              desc = "Sort alphabetically";
              on = [
                ","
                "a"
              ];
              run = "sort alphabetical --reverse=no";
            }
            {
              desc = "Sort alphabetically (reverse)";
              on = [
                ","
                "A"
              ];
              run = "sort alphabetical --reverse=yes";
            }
            {
              desc = "Sort naturally";
              on = [
                ","
                "n"
              ];
              run = "sort natural --reverse=no";
            }
            {
              desc = "Sort naturally (reverse)";
              on = [
                ","
                "N"
              ];
              run = "sort natural --reverse=yes";
            }
            {
              desc = "Sort by size";
              on = [
                ","
                "s"
              ];
              run = [
                "sort size --reverse=no"
                "linemode size"
              ];
            }
            {
              desc = "Sort by size (reverse)";
              on = [
                ","
                "S"
              ];
              run = [
                "sort size --reverse=yes"
                "linemode size"
              ];
            }
            {
              desc = "Sort randomly";
              on = [
                ","
                "r"
              ];
              run = "sort random --reverse=no";
            }
            {
              desc = "Go home";
              on = [
                "g"
                "h"
              ];
              run = "cd ~";
            }
            {
              desc = "Go to ~/.config";
              on = [
                "g"
                "c"
              ];
              run = "cd ~/.config";
            }
            {
              desc = "Go to ~/Downloads";
              on = [
                "g"
                "d"
              ];
              run = "cd ~/Downloads";
            }
            {
              desc = "Go to trash bin";
              on = [
                "g"
                "t"
              ];
              run = "plugin trash";
            }
            {
              desc = "Jump interactively";
              on = [
                "g"
                "<Space>"
              ];
              run = "cd --interactive";
            }
            {
              desc = "Follow hovered symlink";
              on = [
                "g"
                "f"
              ];
              run = "follow";
            }
            {
              desc = "Create a new tab in CWD";
              on = [
                "t"
                "t"
              ];
              run = "tab_create --current";
            }
            {
              desc = "Rename current tab";
              on = [
                "t"
                "r"
              ];
              run = "tab_rename --interactive";
            }
            {
              desc = "Switch to first tab";
              on = "1";
              run = "tab_switch 0";
            }
            {
              desc = "Switch to second tab";
              on = "2";
              run = "tab_switch 1";
            }
            {
              desc = "Switch to third tab";
              on = "3";
              run = "tab_switch 2";
            }
            {
              desc = "Switch to fourth tab";
              on = "4";
              run = "tab_switch 3";
            }
            {
              desc = "Switch to fifth tab";
              on = "5";
              run = "tab_switch 4";
            }
            {
              desc = "Switch to sixth tab";
              on = "6";
              run = "tab_switch 5";
            }
            {
              desc = "Switch to seventh tab";
              on = "7";
              run = "tab_switch 6";
            }
            {
              desc = "Switch to eighth tab";
              on = "8";
              run = "tab_switch 7";
            }
            {
              desc = "Switch to ninth tab";
              on = "9";
              run = "tab_switch 8";
            }
            {
              desc = "Switch to previous tab";
              on = "[";
              run = "tab_switch -1 --relative";
            }
            {
              desc = "Switch to next tab";
              on = "]";
              run = "tab_switch 1 --relative";
            }
            {
              desc = "Swap current tab with previous tab";
              on = "{";
              run = "tab_swap -1";
            }
            {
              desc = "Swap current tab with next tab";
              on = "}";
              run = "tab_swap 1";
            }
            {
              desc = "Show task manager";
              on = "w";
              run = "tasks:show";
            }
            {
              desc = "Open help";
              on = "~";
              run = "help";
            }
            {
              desc = "Open help";
              on = "<F1>";
              run = "help";
            }
          ];
        };
        pick = {
          keymap = [
            {
              desc = "Cancel pick";
              on = "<Esc>";
              run = "close";
            }
            {
              desc = "Cancel pick";
              on = "<C-[>";
              run = "close";
            }
            {
              desc = "Cancel pick";
              on = "<C-c>";
              run = "close";
            }
            {
              desc = "Submit the pick";
              on = "<Enter>";
              run = "close --submit";
            }
            {
              desc = "Previous option";
              on = "k";
              run = "arrow prev";
            }
            {
              desc = "Next option";
              on = "j";
              run = "arrow next";
            }
            {
              desc = "Previous option";
              on = "<Up>";
              run = "arrow prev";
            }
            {
              desc = "Next option";
              on = "<Down>";
              run = "arrow next";
            }
            {
              desc = "Open help";
              on = "~";
              run = "help";
            }
            {
              desc = "Open help";
              on = "<F1>";
              run = "help";
            }
          ];
        };
        spot = {
          keymap = [
            {
              desc = "Close the spot";
              on = "<Esc>";
              run = "close";
            }
            {
              desc = "Close the spot";
              on = "<C-[>";
              run = "close";
            }
            {
              desc = "Close the spot";
              on = "<C-c>";
              run = "close";
            }
            {
              desc = "Close the spot";
              on = "<Tab>";
              run = "close";
            }
            {
              desc = "Previous line";
              on = "k";
              run = "arrow prev";
            }
            {
              desc = "Next line";
              on = "j";
              run = "arrow next";
            }
            {
              desc = "Swipe to previous file";
              on = "h";
              run = "swipe prev";
            }
            {
              desc = "Swipe to next file";
              on = "l";
              run = "swipe next";
            }
            {
              desc = "Previous line";
              on = "<Up>";
              run = "arrow prev";
            }
            {
              desc = "Next line";
              on = "<Down>";
              run = "arrow next";
            }
            {
              desc = "Swipe to previous file";
              on = "<Left>";
              run = "swipe prev";
            }
            {
              desc = "Swipe to next file";
              on = "<Right>";
              run = "swipe next";
            }
            {
              desc = "Copy selected cell";
              on = [
                "c"
                "c"
              ];
              run = "copy cell";
            }
            {
              desc = "Open help";
              on = "~";
              run = "help";
            }
            {
              desc = "Open help";
              on = "<F1>";
              run = "help";
            }
          ];
        };
        tasks = {
          keymap = [
            {
              desc = "Close task manager";
              on = "<Esc>";
              run = "close";
            }
            {
              desc = "Close task manager";
              on = "<C-[>";
              run = "close";
            }
            {
              desc = "Close task manager";
              on = "<C-c>";
              run = "close";
            }
            {
              desc = "Close task manager";
              on = "w";
              run = "close";
            }
            {
              desc = "Previous task";
              on = "k";
              run = "arrow prev";
            }
            {
              desc = "Next task";
              on = "j";
              run = "arrow next";
            }
            {
              desc = "Previous task";
              on = "<Up>";
              run = "arrow prev";
            }
            {
              desc = "Next task";
              on = "<Down>";
              run = "arrow next";
            }
            {
              desc = "Inspect the task";
              on = "<Enter>";
              run = "inspect";
            }
            {
              desc = "Cancel the task";
              on = "x";
              run = "cancel";
            }
            {
              desc = "Open help";
              on = "~";
              run = "help";
            }
            {
              desc = "Open help";
              on = "<F1>";
              run = "help";
            }
          ];
        };
      };

      settings.theme.icon = {
        conds = [
          {
            fg = "#c6d0f5";
            "if" = "orphan";
            text = "";
          }
          {
            fg = "#a5adce";
            "if" = "link";
            text = "";
          }
          {
            fg = "#e5c890";
            "if" = "block";
            text = "";
          }
          {
            fg = "#e5c890";
            "if" = "char";
            text = "";
          }
          {
            fg = "#e5c890";
            "if" = "fifo";
            text = "";
          }
          {
            fg = "#e5c890";
            "if" = "sock";
            text = "";
          }
          {
            fg = "#e5c890";
            "if" = "sticky";
            text = "";
          }
          {
            fg = "#e78284";
            "if" = "dummy";
            text = "";
          }
          {
            fg = "#f4b8e4";
            "if" = "dir";
            text = "";
          }
          {
            fg = "#a6d189";
            "if" = "exec";
            text = "";
          }
          {
            fg = "#c6d0f5";
            "if" = "!dir";
            text = "";
          }
        ];
        dirs = [
          {
            fg = "#f4b8e4";
            name = ".config";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = ".git";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = ".github";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = ".npm";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "Desktop";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "Development";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "Documents";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "Downloads";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "Library";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "Movies";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "Music";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "Pictures";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "Public";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "Videos";
            text = "";
          }
        ];
        exts = [
          {
            fg = "#a6d189";
            name = "txt";
            text = "󰈙";
          }
          {
            fg = "#f2d5cf";
            name = "kicad_dru";
            text = "";
          }
          {
            fg = "#51576d";
            name = "cbl";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "mpp";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "cljc";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "jsonl";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "exs";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "liquid";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "vue";
            text = "";
          }
          {
            fg = "#626880";
            name = "hrl";
            text = "";
          }
          {
            fg = "#414559";
            name = "app";
            text = "";
          }
          {
            fg = "#e78284";
            name = "stories.vue";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "avi";
            text = "";
          }
          {
            fg = "#737994";
            name = "makefile";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "hpp";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "ino";
            text = "";
          }
          {
            fg = "#ea999c";
            name = "drl";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "epp";
            text = "";
          }
          {
            fg = "#51576d";
            name = "gv";
            text = "󱁉";
          }
          {
            fg = "#85c1dc";
            name = "cpp";
            text = "";
          }
          {
            fg = "#e78284";
            name = "stories.jsx";
            text = "";
          }
          {
            fg = "#e78284";
            name = "git";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "tgz";
            text = "";
          }
          {
            fg = "#303446";
            name = "ical";
            text = "";
          }
          {
            fg = "#626880";
            name = "R";
            text = "󰟔";
          }
          {
            fg = "#ef9f76";
            name = "ogv";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "strings";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "bmp";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "styl";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "ex";
            text = "";
          }
          {
            fg = "#e78284";
            name = "d";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "c";
            text = "";
          }
          {
            fg = "#51576d";
            name = "huff";
            text = "󰡘";
          }
          {
            fg = "#8caaee";
            name = "pyw";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "a";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "bicep";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "download";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "pyo";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "cu";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "h";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "blend";
            text = "󰂫";
          }
          {
            fg = "#e5c890";
            name = "zip";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "unity";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "zig";
            text = "";
          }
          {
            fg = "#e78284";
            name = "yml";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "m";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "xz";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "ifc";
            text = "󰻫";
          }
          {
            fg = "#ef9f76";
            name = "xul";
            text = "";
          }
          {
            fg = "#414559";
            name = "ebuild";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "f#";
            text = "";
          }
          {
            fg = "#51576d";
            name = "fish";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "scm";
            text = "󰘧";
          }
          {
            fg = "#51576d";
            name = "tbc";
            text = "󰛓";
          }
          {
            fg = "#e78284";
            name = "slim";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "pyi";
            text = "";
          }
          {
            fg = "#e78284";
            name = "xpi";
            text = "";
          }
          {
            fg = "#e78284";
            name = "astro";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "lrc";
            text = "󰨖";
          }
          {
            fg = "#51576d";
            name = "vala";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "tmpl";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "xm";
            text = "";
          }
          {
            fg = "#51576d";
            name = "f90";
            text = "󱈚";
          }
          {
            fg = "#a6d189";
            name = "fods";
            text = "";
          }
          {
            fg = "#414559";
            name = "elf";
            text = "";
          }
          {
            fg = "#626880";
            name = "pcm";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "kdenlivetitle";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "xcstrings";
            text = "";
          }
          {
            fg = "#e78284";
            name = "ccm";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "aac";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "kicad_prl";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "xcplayground";
            text = "";
          }
          {
            fg = "#51576d";
            name = "xcf";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "cfc";
            text = "";
          }
          {
            fg = "#414559";
            name = "less";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "hh";
            text = "";
          }
          {
            fg = "#51576d";
            name = "xaml";
            text = "󰙳";
          }
          {
            fg = "#ef9f76";
            name = "hx";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "wvc";
            text = "";
          }
          {
            fg = "#737994";
            name = "pck";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "eot";
            text = "";
          }
          {
            fg = "#51576d";
            name = "docx";
            text = "󰈬";
          }
          {
            fg = "#f2d5cf";
            name = "sqlite3";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "wv";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "cxxm";
            text = "";
          }
          {
            fg = "#51576d";
            name = "dot";
            text = "󱁉";
          }
          {
            fg = "#ef9f76";
            name = "tsconfig";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "wrz";
            text = "󰆧";
          }
          {
            fg = "#838ba7";
            name = "stl";
            text = "󰆧";
          }
          {
            fg = "#838ba7";
            name = "wrl";
            text = "󰆧";
          }
          {
            fg = "#e5c890";
            name = "gz";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "woff2";
            text = "";
          }
          {
            fg = "#e78284";
            name = "stories.mjs";
            text = "";
          }
          {
            fg = "#e78284";
            name = "fctb";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "asm";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "ogx";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "wmv";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "terminal";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "webpack";
            text = "󰜫";
          }
          {
            fg = "#a6d189";
            name = "v";
            text = "󰍛";
          }
          {
            fg = "#e5c890";
            name = "webmanifest";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "webm";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "wav";
            text = "";
          }
          {
            fg = "#626880";
            name = "wasm";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "ape";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "pot";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "skp";
            text = "󰻫";
          }
          {
            fg = "#e5c890";
            name = "license";
            text = "";
          }
          {
            fg = "#626880";
            name = "vsix";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "vsh";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "vim";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "ai";
            text = "";
          }
          {
            fg = "#e78284";
            name = "fctl";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "markdown";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "cts";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "config.ru";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "stp";
            text = "󰻫";
          }
          {
            fg = "#a6d189";
            name = "feature";
            text = "";
          }
          {
            fg = "#737994";
            name = "cfg";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "mov";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "ads";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "vh";
            text = "󰍛";
          }
          {
            fg = "#8caaee";
            name = "blp";
            text = "󰺾";
          }
          {
            fg = "#e5c890";
            name = "bz";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "lff";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "torrent";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "rmd";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "mkv";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "webp";
            text = "";
          }
          {
            fg = "#414559";
            name = "bin";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "svg";
            text = "󰜡";
          }
          {
            fg = "#ca9ee6";
            name = "hxx";
            text = "";
          }
          {
            fg = "#626880";
            name = "ui";
            text = "";
          }
          {
            fg = "#626880";
            name = "oga";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "apk";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "🔥";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "cxx";
            text = "";
          }
          {
            fg = "#51576d";
            name = "gradle";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "ods";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "eex";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "typ";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "avif";
            text = "";
          }
          {
            fg = "#414559";
            name = "out";
            text = "";
          }
          {
            fg = "#626880";
            name = "ogg";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "import";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "bazel";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "dwg";
            text = "󰻫";
          }
          {
            fg = "#8caaee";
            name = "pxi";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "ttf";
            text = "";
          }
          {
            fg = "#51576d";
            name = "tsx";
            text = "";
          }
          {
            fg = "#737994";
            name = "tscn";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "kdbx";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "heex";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "sldprt";
            text = "󰻫";
          }
          {
            fg = "#626880";
            name = "hex";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "erb";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "vi";
            text = "";
          }
          {
            fg = "#51576d";
            name = "ksh";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "sqlite";
            text = "";
          }
          {
            fg = "#e78284";
            name = "toml";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "spec.jsx";
            text = "";
          }
          {
            fg = "#51576d";
            name = "sh";
            text = "";
          }
          {
            fg = "#626880";
            name = "tfvars";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "3gp";
            text = "";
          }
          {
            fg = "#626880";
            name = "tf";
            text = "";
          }
          {
            fg = "#51576d";
            name = "csh";
            text = "";
          }
          {
            fg = "#414559";
            name = "tex";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "android";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "aiff";
            text = "";
          }
          {
            fg = "#51576d";
            name = "diff";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "7z";
            text = "";
          }
          {
            fg = "#737994";
            name = "norg";
            text = "";
          }
          {
            fg = "#51576d";
            name = "test.tsx";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "apl";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "sldasm";
            text = "󰻫";
          }
          {
            fg = "#e5c890";
            name = "cjs";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "test.ts";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "ejs";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "test.jsx";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "test.js";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "wma";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "templ";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "msf";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "query";
            text = "";
          }
          {
            fg = "#51576d";
            name = "tcl";
            text = "󰛓";
          }
          {
            fg = "#414559";
            name = "desktop";
            text = "";
          }
          {
            fg = "#e78284";
            name = "svx";
            text = "";
          }
          {
            fg = "#51576d";
            name = "cobol";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "t";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "swift";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "svh";
            text = "󰍛";
          }
          {
            fg = "#ea999c";
            name = "m3u8";
            text = "󰲹";
          }
          {
            fg = "#e5c890";
            name = "scad";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "svelte";
            text = "";
          }
          {
            fg = "#737994";
            name = "bak";
            text = "󰁯";
          }
          {
            fg = "#a6d189";
            name = "sv";
            text = "󰍛";
          }
          {
            fg = "#81c8be";
            name = "nu";
            text = "";
          }
          {
            fg = "#e78284";
            name = "java";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "sublime";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "sub";
            text = "󰨖";
          }
          {
            fg = "#ef9f76";
            name = "jar";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "mjs";
            text = "";
          }
          {
            fg = "#e78284";
            name = "magnet";
            text = "";
          }
          {
            fg = "#737994";
            name = "el";
            text = "";
          }
          {
            fg = "#737994";
            name = "jwmrc";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "cache";
            text = "";
          }
          {
            fg = "#e78284";
            name = "odf";
            text = "";
          }
          {
            fg = "#e78284";
            name = "pdf";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "fodp";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "vhdl";
            text = "󰍛";
          }
          {
            fg = "#e78284";
            name = "stories.tsx";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "jsx";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "gql";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "cs";
            text = "󰌛";
          }
          {
            fg = "#e5c890";
            name = "pyd";
            text = "";
          }
          {
            fg = "#626880";
            name = "asc";
            text = "󰦝";
          }
          {
            fg = "#e5c890";
            name = "bz3";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "woff";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "otf";
            text = "";
          }
          {
            fg = "#e78284";
            name = "stories.js";
            text = "";
          }
          {
            fg = "#e78284";
            name = "pptx";
            text = "󰈧";
          }
          {
            fg = "#85c1dc";
            name = "elm";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "glb";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "fsx";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "py";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "ste";
            text = "󰻫";
          }
          {
            fg = "#626880";
            name = "sln";
            text = "";
          }
          {
            fg = "#f4b8e4";
            name = "gleam";
            text = "";
          }
          {
            fg = "#e78284";
            name = "fcscript";
            text = "";
          }
          {
            fg = "#51576d";
            name = "spec.tsx";
            text = "";
          }
          {
            fg = "#737994";
            name = "eln";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "sql";
            text = "";
          }
          {
            fg = "#e78284";
            name = "rkt";
            text = "󰘧";
          }
          {
            fg = "#838ba7";
            name = "md5";
            text = "󰕥";
          }
          {
            fg = "#a6d189";
            name = "clj";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "sha224";
            text = "󰕥";
          }
          {
            fg = "#e5c890";
            name = "spec.js";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "sha384";
            text = "󰕥";
          }
          {
            fg = "#85c1dc";
            name = "sol";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "so";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "sml";
            text = "󰘧";
          }
          {
            fg = "#85c1dc";
            name = "mdx";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "slvs";
            text = "󰻫";
          }
          {
            fg = "#626880";
            name = "slnx";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "ssa";
            text = "󰨖";
          }
          {
            fg = "#ca9ee6";
            name = "kra";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "sig";
            text = "󰘧";
          }
          {
            fg = "#ca9ee6";
            name = "jpeg";
            text = "";
          }
          {
            fg = "#51576d";
            name = "cshtml";
            text = "󱦗";
          }
          {
            fg = "#85c1dc";
            name = "fsi";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "coffee";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "bzl";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "sha512";
            text = "󰕥";
          }
          {
            fg = "#626880";
            name = "flac";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "sha256";
            text = "󰕥";
          }
          {
            fg = "#81c8be";
            name = "org";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "spec.ts";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "brep";
            text = "󰻫";
          }
          {
            fg = "#e5c890";
            name = "pub";
            text = "󰷖";
          }
          {
            fg = "#e5c890";
            name = "jsonc";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "sha1";
            text = "󰕥";
          }
          {
            fg = "#a6d189";
            name = "tmux";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "vert";
            text = "";
          }
          {
            fg = "#51576d";
            name = "cpy";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "xml";
            text = "󰗀";
          }
          {
            fg = "#e78284";
            name = "sc";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "cljs";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "kicad_sym";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "bat";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "fodg";
            text = "";
          }
          {
            fg = "#e78284";
            name = "sass";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "cuh";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "rasi";
            text = "";
          }
          {
            fg = "#232634";
            name = "dll";
            text = "";
          }
          {
            fg = "#303446";
            name = "ics";
            text = "";
          }
          {
            fg = "#51576d";
            name = "razor";
            text = "󱦘";
          }
          {
            fg = "#737994";
            name = "gpr";
            text = "";
          }
          {
            fg = "#626880";
            name = "kbx";
            text = "󰯄";
          }
          {
            fg = "#ef9f76";
            name = "mustache";
            text = "";
          }
          {
            fg = "#e78284";
            name = "resi";
            text = "";
          }
          {
            fg = "#e78284";
            name = "res";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "mp3";
            text = "";
          }
          {
            fg = "#e78284";
            name = "hurl";
            text = "";
          }
          {
            fg = "#737994";
            name = "gnumakefile";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "rproj";
            text = "󰗆";
          }
          {
            fg = "#e5c890";
            name = "rar";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "rake";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "igs";
            text = "󰻫";
          }
          {
            fg = "#737994";
            name = "elc";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "dump";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "qrc";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "qml";
            text = "";
          }
          {
            fg = "#303446";
            name = "ifb";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "qm";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "mm";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "pyx";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "typoscript";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "pm";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "pyc";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "mo";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "zsh";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "frag";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "fbx";
            text = "󰆧";
          }
          {
            fg = "#e78284";
            name = "stories.svelte";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "step";
            text = "󰻫";
          }
          {
            fg = "#85c1dc";
            name = "go";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "mp4";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "bicepparam";
            text = "";
          }
          {
            fg = "#e78284";
            name = "c++";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "ada";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "twig";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "pxd";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "odt";
            text = "";
          }
          {
            fg = "#737994";
            name = "psd1";
            text = "󰨊";
          }
          {
            fg = "#85c1dc";
            name = "po";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "psd";
            text = "";
          }
          {
            fg = "#51576d";
            name = "cob";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "rb";
            text = "";
          }
          {
            fg = "#737994";
            name = "ps1";
            text = "󰨊";
          }
          {
            fg = "#e78284";
            name = "fcmat";
            text = "";
          }
          {
            fg = "#737994";
            name = "tres";
            text = "";
          }
          {
            fg = "#737994";
            name = "prisma";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "prefab";
            text = "";
          }
          {
            fg = "#e78284";
            name = "ppt";
            text = "󰈧";
          }
          {
            fg = "#737994";
            name = "applescript";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "pp";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "cp";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "png";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "ply";
            text = "󰆧";
          }
          {
            fg = "#ea999c";
            name = "pls";
            text = "󰲹";
          }
          {
            fg = "#85c1dc";
            name = "pl";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "php";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "dxf";
            text = "󰻫";
          }
          {
            fg = "#51576d";
            name = "patch";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "part";
            text = "";
          }
          {
            fg = "#626880";
            name = "opus";
            text = "";
          }
          {
            fg = "#626880";
            name = "gcode";
            text = "󰐫";
          }
          {
            fg = "#737994";
            name = "psm1";
            text = "󰨊";
          }
          {
            fg = "#85c1dc";
            name = "cppm";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "m4v";
            text = "";
          }
          {
            fg = "#e78284";
            name = "fcmacro";
            text = "";
          }
          {
            fg = "#51576d";
            name = "doc";
            text = "󰈬";
          }
          {
            fg = "#e5c890";
            name = "odg";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "ko";
            text = "";
          }
          {
            fg = "#414559";
            name = "o";
            text = "";
          }
          {
            fg = "#626880";
            name = "suo";
            text = "";
          }
          {
            fg = "#e78284";
            name = "fcstd1";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "http";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "nswag";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "nix";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "kdenlive";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "geom";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "nim";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "env";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "nfo";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "mts";
            text = "";
          }
          {
            fg = "#737994";
            name = "azcli";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "bash";
            text = "";
          }
          {
            fg = "#b5bfe2";
            name = "lock";
            text = "";
          }
          {
            fg = "#e78284";
            name = "fcstd";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "vhd";
            text = "󰍛";
          }
          {
            fg = "#ef9f76";
            name = "mojo";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "luau";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "mli";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "ml";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "bz2";
            text = "";
          }
          {
            fg = "#737994";
            name = "mk";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "csv";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "mint";
            text = "󰌪";
          }
          {
            fg = "#81c8be";
            name = "crdownload";
            text = "";
          }
          {
            fg = "#626880";
            name = "spx";
            text = "";
          }
          {
            fg = "#e78284";
            name = "yaml";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "pro";
            text = "";
          }
          {
            fg = "#626880";
            name = "material";
            text = "";
          }
          {
            fg = "#ea999c";
            name = "m3u";
            text = "󰲹";
          }
          {
            fg = "#ef9f76";
            name = "odp";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "Dockerfile";
            text = "󰡨";
          }
          {
            fg = "#e78284";
            name = "fcbak";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "dconf";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "bqn";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "svgz";
            text = "󰜡";
          }
          {
            fg = "#f2d5cf";
            name = "md";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "aif";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "bib";
            text = "󱉟";
          }
          {
            fg = "#e5c890";
            name = "mobi";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "luac";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "ebook";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "krz";
            text = "";
          }
          {
            fg = "#737994";
            name = "conf";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "iges";
            text = "󰻫";
          }
          {
            fg = "#414559";
            name = "exe";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "lua";
            text = "";
          }
          {
            fg = "#e78284";
            name = "scala";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "signature";
            text = "󰘧";
          }
          {
            fg = "#232634";
            name = "lib";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "image";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "lhs";
            text = "";
          }
          {
            fg = "#e78284";
            name = "scss";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "leex";
            text = "";
          }
          {
            fg = "#b5bfe2";
            name = "lck";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "kicad_sch";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "iso";
            text = "";
          }
          {
            fg = "#737994";
            name = "kts";
            text = "";
          }
          {
            fg = "#737994";
            name = "kt";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "log";
            text = "󰌱";
          }
          {
            fg = "#ca9ee6";
            name = "kpp";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "obj";
            text = "󰆧";
          }
          {
            fg = "#f2d5cf";
            name = "db";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "kicad_wks";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "kicad_pro";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "cow";
            text = "󰆚";
          }
          {
            fg = "#51576d";
            name = "dart";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "json";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "ico";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "kicad_mod";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "kdb";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "rlib";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "jxl";
            text = "";
          }
          {
            fg = "#e78284";
            name = "fcparam";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "kicad_pcb";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "haml";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "js";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "jpg";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "jl";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "ixx";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "ipynb";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "cfm";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "3mf";
            text = "󰆧";
          }
          {
            fg = "#626880";
            name = "s";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "hs";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "fodt";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "odin";
            text = "󰟢";
          }
          {
            fg = "#e78284";
            name = "cc";
            text = "";
          }
          {
            fg = "#626880";
            name = "r";
            text = "󰟔";
          }
          {
            fg = "#e5c890";
            name = "srt";
            text = "󰨖";
          }
          {
            fg = "#ef9f76";
            name = "rs";
            text = "";
          }
          {
            fg = "#e78284";
            name = "html";
            text = "";
          }
          {
            fg = "#303446";
            name = "icalendar";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "cson";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "x";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "xslt";
            text = "󰗀";
          }
          {
            fg = "#85c1dc";
            name = "ts";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "cast";
            text = "";
          }
          {
            fg = "#51576d";
            name = "csproj";
            text = "󰪮";
          }
          {
            fg = "#ef9f76";
            name = "hbs";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "gemspec";
            text = "";
          }
          {
            fg = "#e78284";
            name = "sbt";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "cr";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "psb";
            text = "";
          }
          {
            fg = "#626880";
            name = "erl";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "ige";
            text = "󰻫";
          }
          {
            fg = "#ca9ee6";
            name = "gif";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "gresource";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "f3d";
            text = "󰻫";
          }
          {
            fg = "#85c1dc";
            name = "fsscript";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "cljd";
            text = "";
          }
          {
            fg = "#626880";
            name = "dropbox";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "txz";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "info";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "fnl";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "d.ts";
            text = "";
          }
          {
            fg = "#51576d";
            name = "awk";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "flc";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "fdmdownload";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "json5";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "img";
            text = "";
          }
          {
            fg = "#51576d";
            name = "xlsx";
            text = "󰈛";
          }
          {
            fg = "#737994";
            name = "gd";
            text = "";
          }
          {
            fg = "#e78284";
            name = "htm";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "glsl";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "epub";
            text = "";
          }
          {
            fg = "#51576d";
            name = "xls";
            text = "󰈛";
          }
          {
            fg = "#a6d189";
            name = "qss";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "rss";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "zst";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "dockerignore";
            text = "󰡨";
          }
          {
            fg = "#85c1dc";
            name = "edn";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "m4a";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "adb";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "flf";
            text = "";
          }
          {
            fg = "#737994";
            name = "ini";
            text = "";
          }
          {
            fg = "#ea999c";
            name = "cue";
            text = "󰲹";
          }
          {
            fg = "#a6d189";
            name = "conda";
            text = "";
          }
          {
            fg = "#51576d";
            name = "css";
            text = "";
          }
          {
            fg = "#e78284";
            name = "blade.php";
            text = "";
          }
          {
            fg = "#e78284";
            name = "stories.ts";
            text = "";
          }
          {
            fg = "#737994";
            name = "godot";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "fs";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "ass";
            text = "󰨖";
          }
          {
            fg = "#ca9ee6";
            name = "graphql";
            text = "";
          }
          {
            fg = "#c6d0f5";
            name = "cmake";
            text = "";
          }
        ];
        files = [
          {
            fg = "#51576d";
            name = "eslint.config.cjs";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "hyprlandd.conf";
            text = "";
          }
          {
            fg = "#51576d";
            name = "settings.gradle";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "PrusaSlicerGcodeViewer.ini";
            text = "";
          }
          {
            fg = "#a6d189";
            name = ".nvmrc";
            text = "";
          }
          {
            fg = "#e78284";
            name = ".gitmodules";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "tailwind.config.ts";
            text = "󱏿";
          }
          {
            fg = "#f2d5cf";
            name = "bun.lockb";
            text = "";
          }
          {
            fg = "#e78284";
            name = ".npmignore";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "wrangler.jsonc";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".prettierrc.toml";
            text = "";
          }
          {
            fg = "#a6d189";
            name = ".zshenv";
            text = "";
          }
          {
            fg = "#e78284";
            name = "code_of_conduct";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = ".Xauthority";
            text = "";
          }
          {
            fg = "#51576d";
            name = "gradle-wrapper.properties";
            text = "";
          }
          {
            fg = "#737994";
            name = ".clang-tidy";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".prettierrc.cjs";
            text = "";
          }
          {
            fg = "#737994";
            name = ".clangd";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "playwright.config.js";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = ".Xresources";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "weston.ini";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "vite.config.mts";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "vercel.json";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "docker-compose.yaml";
            text = "󰡨";
          }
          {
            fg = "#8caaee";
            name = "compose.yaml";
            text = "󰡨";
          }
          {
            fg = "#a6d189";
            name = "build";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".luaurc";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "AUTHORS.txt";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "pnpm-lock.yaml";
            text = "";
          }
          {
            fg = "#a6d189";
            name = ".codespellrc";
            text = "󰓆";
          }
          {
            fg = "#ca9ee6";
            name = "mix.lock";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "hyprlock.conf";
            text = "";
          }
          {
            fg = "#232634";
            name = "bspwmrc";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".prettierrc.json5";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "license.md";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".prettierignore";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "fp-info-cache";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "kdeglobals";
            text = "";
          }
          {
            fg = "#a6d189";
            name = ".zshrc";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "webpack";
            text = "󰜫";
          }
          {
            fg = "#8caaee";
            name = "checkhealth";
            text = "󰓙";
          }
          {
            fg = "#e78284";
            name = ".npmrc";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "PKGBUILD";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".prettierrc.yml";
            text = "";
          }
          {
            fg = "#e78284";
            name = "commit_editmsg";
            text = "";
          }
          {
            fg = "#e78284";
            name = ".gitattributes";
            text = "";
          }
          {
            fg = "#a6d189";
            name = ".vimrc";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "xsettingsd.conf";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "gruntfile.babel.js";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "xorg.conf";
            text = "";
          }
          {
            fg = "#e78284";
            name = "xmonad.hs";
            text = "";
          }
          {
            fg = "#e78284";
            name = "xmobarrc.hs";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "rakefile";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "vite.config.mjs";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "xdph.conf";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "wrangler.toml";
            text = "";
          }
          {
            fg = "#e5c890";
            name = ".babelrc";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "AUTHORS";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "lxde-rc.xml";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "vlcrc";
            text = "󰕼";
          }
          {
            fg = "#a6d189";
            name = "vitest.config.ts";
            text = "";
          }
          {
            fg = "#737994";
            name = "prisma.config.mts";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "vitest.config.mts";
            text = "";
          }
          {
            fg = "#e5c890";
            name = ".env";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "vitest.config.mjs";
            text = "";
          }
          {
            fg = "#a6d189";
            name = ".condarc";
            text = "";
          }
          {
            fg = "#e5c890";
            name = ".pre-commit-config.yaml";
            text = "󰛢";
          }
          {
            fg = "#a6d189";
            name = "_vimrc";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "vitest.config.cts";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "vitest.config.cjs";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "PrusaSlicer.ini";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "vite.config.ts";
            text = "";
          }
          {
            fg = "#e78284";
            name = "xmobarrc";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = ".editorconfig";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = ".xinitrc";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "vite.config.cts";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "prettier.config.mjs";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "vite.config.cjs";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "ext_typoscript_setup.txt";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".prettierrc";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "hypridle.conf";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "containerfile";
            text = "󰡨";
          }
          {
            fg = "#626880";
            name = "vagrantfile";
            text = "";
          }
          {
            fg = "#e78284";
            name = ".gitlab-ci.yml";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = ".gtkrc-2.0";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "unlicense";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "tsconfig.json";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "tmux.conf.local";
            text = "";
          }
          {
            fg = "#737994";
            name = "justfile";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "readme.md";
            text = "󰂺";
          }
          {
            fg = "#85c1dc";
            name = "tailwind.config.js";
            text = "󱏿";
          }
          {
            fg = "#e5c890";
            name = "license";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "sym-lib-table";
            text = "";
          }
          {
            fg = "#232634";
            name = "sxhkdrc";
            text = "";
          }
          {
            fg = "#a6d189";
            name = ".gvimrc";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".SRCINFO";
            text = "󰣇";
          }
          {
            fg = "#ef9f76";
            name = "svelte.config.js";
            text = "";
          }
          {
            fg = "#b5bfe2";
            name = "security.md";
            text = "󰒃";
          }
          {
            fg = "#8caaee";
            name = "Directory.Build.targets";
            text = "";
          }
          {
            fg = "#c6d0f5";
            name = "i3status.conf";
            text = "";
          }
          {
            fg = "#c6d0f5";
            name = "cmakelists.txt";
            text = "";
          }
          {
            fg = "#626880";
            name = "robots.txt";
            text = "󰚩";
          }
          {
            fg = "#e78284";
            name = "gulpfile.ts";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".dockerignore";
            text = "󰡨";
          }
          {
            fg = "#85c1dc";
            name = "rmd";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "nuxt.config.ts";
            text = "󱄆";
          }
          {
            fg = "#ef9f76";
            name = "gruntfile.js";
            text = "";
          }
          {
            fg = "#737994";
            name = "prisma.config.ts";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "cantorrc";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "tailwind.config.mjs";
            text = "󱏿";
          }
          {
            fg = "#81c8be";
            name = "hyprsunset.conf";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "readme";
            text = "󰂺";
          }
          {
            fg = "#e5c890";
            name = "py.typed";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "procfile";
            text = "";
          }
          {
            fg = "#51576d";
            name = "eslint.config.ts";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "ionic.config.json";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "prettier.config.ts";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "index.theme";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "prettier.config.cjs";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "pom.xml";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "gruntfile.ts";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "package-lock.json";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "gtkrc";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = ".xsession";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "Directory.Packages.props";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "brewfile";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "playwright.config.mts";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "bun.lock";
            text = "";
          }
          {
            fg = "#737994";
            name = ".justfile";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "playwright.config.mjs";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".prettierrc.js";
            text = "";
          }
          {
            fg = "#e78284";
            name = ".gitconfig";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "kalgebrarc";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "nuxt.config.mjs";
            text = "󱄆";
          }
          {
            fg = "#ef9f76";
            name = "platformio.ini";
            text = "";
          }
          {
            fg = "#a6d189";
            name = ".bash_profile";
            text = "";
          }
          {
            fg = "#51576d";
            name = "build.gradle";
            text = "";
          }
          {
            fg = "#e78284";
            name = "package.json";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "playwright.config.ts";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "next.config.js";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "nuxt.config.js";
            text = "󱄆";
          }
          {
            fg = "#e78284";
            name = ".git-blame-ignore-revs";
            text = "";
          }
          {
            fg = "#e78284";
            name = "node_modules";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "next.config.ts";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "go.mod";
            text = "";
          }
          {
            fg = "#626880";
            name = ".settings.json";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "favicon.ico";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "kdenliverc";
            text = "";
          }
          {
            fg = "#737994";
            name = "makefile";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "prettier.config.js";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "kritarc";
            text = "";
          }
          {
            fg = "#ca9ee6";
            name = "kritadisplayrc";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "mpv.conf";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "kdenlive-layoutsrc";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "playwright.config.cjs";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "tmux.conf";
            text = "";
          }
          {
            fg = "#a6d189";
            name = ".zprofile";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "lxqt.conf";
            text = "";
          }
          {
            fg = "#e78284";
            name = ".mailmap";
            text = "󰊢";
          }
          {
            fg = "#b5bfe2";
            name = "security";
            text = "󰒃";
          }
          {
            fg = "#85c1dc";
            name = "go.sum";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".prettierrc.json";
            text = "";
          }
          {
            fg = "#737994";
            name = "config";
            text = "";
          }
          {
            fg = "#e78284";
            name = "FreeCAD.conf";
            text = "";
          }
          {
            fg = "#c6d0f5";
            name = "i3blocks.conf";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "commitlint.config.js";
            text = "󰜘";
          }
          {
            fg = "#838ba7";
            name = "i18n.config.js";
            text = "󰗊";
          }
          {
            fg = "#e5c890";
            name = ".pnpmfile.cjs";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".luacheckrc";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "vitest.config.js";
            text = "";
          }
          {
            fg = "#e78284";
            name = "code_of_conduct.md";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "hyprland.conf";
            text = "";
          }
          {
            fg = "#414559";
            name = "dune";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "_gvimrc";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "Directory.Build.props";
            text = "";
          }
          {
            fg = "#51576d";
            name = "gradlew";
            text = "";
          }
          {
            fg = "#e78284";
            name = "gulpfile.coffee";
            text = "";
          }
          {
            fg = "#e78284";
            name = "gulpfile.babel.js";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "pnpm-workspace.yaml";
            text = "";
          }
          {
            fg = "#51576d";
            name = "eslint.config.js";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "dockerfile";
            text = "󰡨";
          }
          {
            fg = "#626880";
            name = "groovy";
            text = "";
          }
          {
            fg = "#e78284";
            name = ".gitignore";
            text = "";
          }
          {
            fg = "#a6d189";
            name = ".bashrc";
            text = "";
          }
          {
            fg = "#e78284";
            name = "gulpfile.js";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "gruntfile.coffee";
            text = "";
          }
          {
            fg = "#85c1dc";
            name = "go.work";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "next.config.cjs";
            text = "";
          }
          {
            fg = "#51576d";
            name = ".eslintrc";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "commitlint.config.ts";
            text = "󰜘";
          }
          {
            fg = "#8caaee";
            name = "compose.yml";
            text = "󰡨";
          }
          {
            fg = "#51576d";
            name = "eslint.config.mjs";
            text = "";
          }
          {
            fg = "#51576d";
            name = "gradle.properties";
            text = "";
          }
          {
            fg = "#737994";
            name = ".clang-format";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "docker-compose.yml";
            text = "󰡨";
          }
          {
            fg = "#e5c890";
            name = "copying.lesser";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "copying";
            text = "";
          }
          {
            fg = "#f2d5cf";
            name = "fp-lib-table";
            text = "";
          }
          {
            fg = "#81c8be";
            name = ".nuxtrc";
            text = "󱄆";
          }
          {
            fg = "#737994";
            name = "gnumakefile";
            text = "";
          }
          {
            fg = "#838ba7";
            name = "i18n.config.ts";
            text = "󰗊";
          }
          {
            fg = "#737994";
            name = ".pylintrc";
            text = "";
          }
          {
            fg = "#ef9f76";
            name = "build.zig.zon";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".prettierrc.mjs";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "hyprpaper.conf";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "QtProject.conf";
            text = "";
          }
          {
            fg = "#51576d";
            name = ".ds_store";
            text = "";
          }
          {
            fg = "#e78284";
            name = "Jenkinsfile";
            text = "";
          }
          {
            fg = "#292c3c";
            name = "Gemfile";
            text = "";
          }
          {
            fg = "#a6d189";
            name = "workspace";
            text = "";
          }
          {
            fg = "#e5c890";
            name = "vite.config.js";
            text = "";
          }
          {
            fg = "#303446";
            name = ".nanorc";
            text = "";
          }
          {
            fg = "#8caaee";
            name = ".prettierrc.yaml";
            text = "";
          }
          {
            fg = "#8caaee";
            name = "bitbucket-pipelines.yml";
            text = "󰂨";
          }
          {
            fg = "#a6d189";
            name = "playwright.config.cts";
            text = "";
          }
          {
            fg = "#81c8be";
            name = "nuxt.config.cjs";
            text = "󱄆";
          }
          {
            fg = "#51576d";
            name = ".eslintignore";
            text = "";
          }
        ];
      };

      settings.theme = {
        app = {
          overall = {
            bg = "#303446";
          };
        };
        cmp = {
          border = {
            fg = "#f4b8e4";
          };
        };
        confirm = {
          body = { };
          border = {
            fg = "#f4b8e4";
          };
          btn_no = { };
          btn_yes = {
            reversed = true;
          };
          list = { };
          title = {
            fg = "#f4b8e4";
          };
        };
        filetype = {
          rules = [
            {
              fg = "#e5c890";
              mime = "image/*";
            }
            {
              fg = "#f4b8e4";
              mime = "{audio,video}/*";
            }
            {
              fg = "#e78284";
              mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}";
            }
            {
              fg = "#99d1db";
              mime = "application/{pdf,doc,rtf}";
            }
            {
              fg = "#51576d";
              mime = "vfs/{absent,stale}";
            }
            {
              bg = "#e78284";
              is = "orphan";
              url = "*";
            }
            {
              fg = "#a6d189";
              is = "exec";
              url = "*";
            }
            {
              bg = "#e78284";
              is = "dummy";
              url = "*";
            }
            {
              bg = "#e78284";
              is = "dummy";
              url = "*/";
            }
            {
              fg = "#f4b8e4";
              url = "*/";
            }
          ];
        };
        help = {
          desc = {
            fg = "#949cbb";
          };
          footer = {
            bg = "#51576d";
            fg = "#c6d0f5";
          };
          hovered = {
            bg = "#626880";
            bold = true;
          };
          on = {
            fg = "#81c8be";
          };
          run = {
            fg = "#f4b8e4";
          };
        };
        indicator = {
          current = {
            bg = "#f4b8e4";
            fg = "#303446";
          };
          padding = {
            close = "█";
            open = "█";
          };
          parent = {
            bg = "#c6d0f5";
            fg = "#303446";
          };
          preview = {
            bg = "#c6d0f5";
            fg = "#303446";
          };
        };
        input = {
          border = {
            fg = "#f4b8e4";
          };
          selected = {
            reversed = true;
          };
          title = { };
          value = { };
        };
        mgr = {
          border_style = {
            fg = "#838ba7";
          };
          border_symbol = "│";
          count_copied = {
            bg = "#a6d189";
            fg = "#303446";
          };
          count_cut = {
            bg = "#e78284";
            fg = "#303446";
          };
          count_selected = {
            bg = "#f4b8e4";
            fg = "#303446";
          };
          cwd = {
            fg = "#81c8be";
          };
          find_keyword = {
            fg = "#e5c890";
            italic = true;
          };
          find_position = {
            bg = "reset";
            fg = "#f4b8e4";
            italic = true;
          };
          marker_copied = {
            bg = "#a6d189";
            fg = "#a6d189";
          };
          marker_cut = {
            bg = "#e78284";
            fg = "#e78284";
          };
          marker_marked = {
            bg = "#81c8be";
            fg = "#81c8be";
          };
          marker_selected = {
            bg = "#f4b8e4";
            fg = "#f4b8e4";
          };
          syntect_theme = "~/.config/yazi/Catppuccin-frappe.tmTheme";
        };
        mode = {
          normal_alt = {
            bg = "#414559";
            fg = "#f4b8e4";
          };
          normal_main = {
            bg = "#f4b8e4";
            bold = true;
            fg = "#303446";
          };
          select_alt = {
            bg = "#414559";
            fg = "#a6d189";
          };
          select_main = {
            bg = "#a6d189";
            bold = true;
            fg = "#303446";
          };
          unset_alt = {
            bg = "#414559";
            fg = "#eebebe";
          };
          unset_main = {
            bg = "#eebebe";
            bold = true;
            fg = "#303446";
          };
        };
        notify = {
          title_error = {
            fg = "#e78284";
          };
          title_info = {
            fg = "#81c8be";
          };
          title_warn = {
            fg = "#e5c890";
          };
        };
        pick = {
          active = {
            fg = "#f4b8e4";
          };
          border = {
            fg = "#f4b8e4";
          };
          inactive = { };
        };
        spot = {
          border = {
            fg = "#f4b8e4";
          };
          tbl_cell = {
            fg = "#f4b8e4";
            reversed = true;
          };
          tbl_col = {
            bold = true;
          };
          title = {
            fg = "#f4b8e4";
          };
        };
        status = {
          perm_exec = {
            fg = "#a6d189";
          };
          perm_read = {
            fg = "#e5c890";
          };
          perm_sep = {
            fg = "#838ba7";
          };
          perm_type = {
            fg = "#8caaee";
          };
          perm_write = {
            fg = "#e78284";
          };
          progress_error = {
            bg = "#e78284";
            fg = "#e5c890";
          };
          progress_label = {
            bold = true;
            fg = "#ffffff";
          };
          progress_normal = {
            bg = "#51576d";
            fg = "#a6d189";
          };
          sep_left = {
            close = "█";
            open = "█";
          };
          sep_right = {
            close = "█";
            open = "█";
          };
        };
        tabs = {
          active = {
            bg = "#c6d0f5";
            bold = true;
            fg = "#303446";
          };
          inactive = {
            bg = "#51576d";
            fg = "#c6d0f5";
          };
          sep_inner = {
            close = "█";
            open = "█";
          };
          sep_outer = {
            close = "";
            open = "";
          };
        };
        tasks = {
          border = {
            fg = "#f4b8e4";
          };
          hovered = {
            bold = true;
            fg = "#f4b8e4";
          };
          title = { };
        };
        which = {
          cand = {
            fg = "#81c8be";
          };
          desc = {
            fg = "#f4b8e4";
          };
          mask = {
            bg = "#414559";
          };
          rest = {
            fg = "#949cbb";
          };
          separator = "  ";
          separator_style = {
            fg = "#626880";
          };
        };
      };
    };
}
