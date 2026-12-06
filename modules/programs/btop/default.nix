{ self, ... }:
{
  flake.nixosModules.btop =
    {
      pkgs,
      ...
    }:
    {
      config.environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.btop ];
    };

  flake.wrappers.btop =
    { wlib, ... }:
    {
      imports = [ wlib.wrapperModules.btop ];

      themes.cat-frappe-pink = ./cat-frappe-pink.theme;

      settings.background_update = true;
      settings.base_10_bitrate = "Auto";
      settings.base_10_sizes = false;
      settings.check_temp = true;
      settings.clock_format = "%H:%M:%S";
      settings.color_theme = "cat-frappe-pink";
      settings.cpu_bottom = false;
      settings.cpu_core_map = "";
      settings.cpu_graph_lower = "total";
      settings.cpu_graph_upper = "total";
      settings.cpu_invert_lower = true;
      settings.cpu_sensor = "Auto";
      settings.cpu_single_graph = false;
      settings.custom_cpu_name = "";
      settings.custom_gpu_name0 = "";
      settings.custom_gpu_name1 = "";
      settings.custom_gpu_name2 = "";
      settings.custom_gpu_name3 = "";
      settings.custom_gpu_name4 = "";
      settings.custom_gpu_name5 = "";
      settings.disable_mouse = false;
      settings.disable_presets = "Off";
      settings.disk_free_priv = false;
      settings.disks_filter = "exclude=/boot";
      settings.force_tty = false;
      settings.freq_mode = "first";
      settings.gpu_mirror_graph = true;
      settings.graph_symbol = "braille";
      settings.graph_symbol_cpu = "default";
      settings.graph_symbol_gpu = "default";
      settings.graph_symbol_mem = "default";
      settings.graph_symbol_net = "default";
      settings.graph_symbol_proc = "default";
      settings.io_graph_combined = false;
      settings.io_graph_speeds = "";
      settings.io_mode = true;
      settings.keep_dead_proc_usage = false;
      settings.log_level = "DEBUG";
      settings.mem_below_net = false;
      settings.mem_graphs = true;
      settings.net_auto = true;
      settings.net_download = 100;
      settings.net_iface = "br0";
      settings.net_sync = false;
      settings.net_upload = 100;
      settings.nvml_measure_pcie_speeds = true;
      settings.only_physical = true;
      settings.presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty";
      settings.proc_aggregate = false;
      settings.proc_colors = true;
      settings.proc_cpu_graphs = true;
      settings.proc_filter_kernel = false;
      settings.proc_follow_detailed = true;
      settings.proc_gradient = true;
      settings.proc_info_smaps = false;
      settings.proc_left = false;
      settings.proc_mem_bytes = true;
      settings.proc_per_core = true;
      settings.proc_reversed = false;
      settings.proc_sorting = "cpu lazy";
      settings.proc_tree = false;
      settings.proc_tree_auto_collapse = 0;
      settings.rounded_corners = false;
      settings.rsmi_measure_pcie_speeds = true;
      settings.save_config_on_exit = false;
      settings.selected_battery = "Auto";
      settings.show_battery = true;
      settings.show_battery_watts = true;
      settings.show_coretemp = true;
      settings.show_cpu_freq = true;
      settings.show_cpu_watts = true;
      settings.show_disks = true;
      settings.show_gpu_info = "Auto";
      settings.show_io_stat = true;
      settings.show_swap = true;
      settings.show_uptime = true;
      settings.shown_boxes = "proc cpu mem net";
      settings.shown_gpus = "nvidia amd intel";
      settings.swap_disk = true;
      settings.swap_upload_download = false;
      settings.temp_scale = "celsius";
      settings.terminal_sync = true;
      settings.theme_background = false;
      settings.truecolor = true;
      settings.update_ms = 2000;
      settings.use_fstab = false;
      settings.vim_keys = true;
      settings.zfs_arc_cached = true;
      settings.zfs_hide_datasets = false;
    };
}
