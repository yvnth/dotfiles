{ self, ... }:
{
  flake.nixosModules.btop =
    {
      pkgs,
      ...
    }:
    {
      config = {
        environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.btop ];
      };
    };

  flake.wrappers.btop =
    { wlib, ... }:
    {
      imports = [ wlib.wrapperModules.btop ];

      themes.cat-frappe-pink = ./themes/cat-frappe-pink.theme;

      settings = {
        background_update = true;
        base_10_bitrate = "Auto";
        base_10_sizes = false;
        check_temp = true;
        clock_format = "%H:%M:%S";
        color_theme = "cat-frappe-pink";
        cpu_bottom = false;
        cpu_core_map = "";
        cpu_graph_lower = "total";
        cpu_graph_upper = "total";
        cpu_invert_lower = true;
        cpu_sensor = "Auto";
        cpu_single_graph = false;
        custom_cpu_name = "";
        custom_gpu_name0 = "";
        custom_gpu_name1 = "";
        custom_gpu_name2 = "";
        custom_gpu_name3 = "";
        custom_gpu_name4 = "";
        custom_gpu_name5 = "";
        disable_mouse = false;
        disable_presets = "Off";
        disk_free_priv = false;
        disks_filter = "exclude=/boot";
        force_tty = false;
        freq_mode = "first";
        gpu_mirror_graph = true;
        graph_symbol = "braille";
        graph_symbol_cpu = "default";
        graph_symbol_gpu = "default";
        graph_symbol_mem = "default";
        graph_symbol_net = "default";
        graph_symbol_proc = "default";
        io_graph_combined = false;
        io_graph_speeds = "";
        io_mode = true;
        keep_dead_proc_usage = false;
        log_level = "DEBUG";
        mem_below_net = false;
        mem_graphs = true;
        net_auto = true;
        net_download = 100;
        net_iface = "br0";
        net_sync = false;
        net_upload = 100;
        nvml_measure_pcie_speeds = true;
        only_physical = true;
        presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty";
        proc_aggregate = false;
        proc_colors = true;
        proc_cpu_graphs = true;
        proc_filter_kernel = false;
        proc_follow_detailed = true;
        proc_gradient = true;
        proc_info_smaps = false;
        proc_left = false;
        proc_mem_bytes = true;
        proc_per_core = true;
        proc_reversed = false;
        proc_sorting = "cpu lazy";
        proc_tree = false;
        proc_tree_auto_collapse = 0;
        rounded_corners = false;
        rsmi_measure_pcie_speeds = true;
        save_config_on_exit = false;
        selected_battery = "Auto";
        show_battery = true;
        show_battery_watts = true;
        show_coretemp = true;
        show_cpu_freq = true;
        show_cpu_watts = true;
        show_disks = true;
        show_gpu_info = "Auto";
        show_io_stat = true;
        show_swap = true;
        show_uptime = true;
        shown_boxes = "proc cpu mem net";
        shown_gpus = "nvidia amd intel";
        swap_disk = true;
        swap_upload_download = false;
        temp_scale = "celsius";
        terminal_sync = true;
        theme_background = false;
        truecolor = true;
        update_ms = 2000;
        use_fstab = false;
        vim_keys = true;
        zfs_arc_cached = true;
        zfs_hide_datasets = false;
      };
    };
}
