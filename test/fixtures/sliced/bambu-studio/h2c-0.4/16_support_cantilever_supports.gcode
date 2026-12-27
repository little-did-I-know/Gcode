; HEADER_BLOCK_START
; BambuStudio 02.07.01.57
; model printing time: 9m 30s; total estimated time: 14m 37s
; total layer number: 133
; total filament length [mm] : 1044.13
; total filament volume [cm^3] : 2511.44
; total filament weight [g] : 3.16
; filament_density: 1.26
; filament_diameter: 1.75
; max_z_height: 17.00
; filament: 1
; HEADER_BLOCK_END

; CONFIG_BLOCK_START
; accel_to_decel_enable = 0
; accel_to_decel_factor = 50%
; activate_air_filtration = 0
; additional_cooling_fan_speed = 75
; additional_fan_full_speed_layer = 0
; alternate_extra_wall = 0
; apply_scarf_seam_on_circles = 1
; auxiliary_fan = 1
; avoid_crossing_wall_includes_support = 0
; bed_custom_model = 
; bed_custom_texture = 
; bed_exclude_area = 
; bed_temperature_formula = by_highest_temp
; before_layer_change_gcode = 
; best_object_pos = 0.3,0.5
; bottom_color_penetration_layers = 3
; bottom_shell_layers = 3
; bottom_shell_thickness = 0
; bottom_surface_density = 100%
; bottom_surface_pattern = monotonic
; bridge_angle = 0
; bridge_flow = 1
; bridge_no_support = 0
; bridge_speed = 50,50
; brim_object_gap = 0.1
; brim_type = no_brim
; brim_width = 5
; chamber_temperatures = 0
; change_filament_gcode = ;======== H2C filament_change ========\n;===== 20260413 =====\nM993 A2 B2 C2 ; nozzle cam detection allow status save.\nM993 A0 B0 C0 ; nozzle cam detection not allowed.\n\n{if (filament_type[next_extruder] == \"PLA\") ||  (filament_type[next_extruder] == \"PETG\")\n ||  (filament_type[next_extruder] == \"PLA-CF\")  ||  (filament_type[next_extruder] == \"PETG-CF\")}\nM1015.4 S1 K0 ;disable E air printing detect\n{else}\nM1015.4 S0 ; disable E air printing detect\n{endif}\n\nM620 S[next_extruder]A H[next_hotend]\nM1002 gcode_claim_action : 4\nM204 S9000\n\nG1 Z{max_layer_z + 3.0} F1200\n\nM400\nM106 P1 S0\nM106 P2 S0\n\n{if toolchange_count == 2}\n; get travel path for change filament\n;M620.1 X[travel_point_1_x] Y[travel_point_1_y] F21000 P0\n;M620.1 X[travel_point_2_x] Y[travel_point_2_y] F21000 P1\n;M620.1 X[travel_point_3_x] Y[travel_point_3_y] F21000 P2\n{endif}\n\n{if wipe_tower_center_pos_valid}\n    M620.14 X[wipe_tower_center_pos_x] Y[wipe_tower_center_pos_y]\n{else}\n    M620.14 X95.5 Y336\n{endif}\n\n{if ((filament_type[current_extruder] == \"PLA\") || (filament_type[current_extruder] == \"PLA-CF\") || (filament_type[current_extruder] == \"PETG\")) && (nozzle_diameter[current_extruder] == 0.2)}\nM620.10 A0 F74.8347 L[flush_length] H{nozzle_diameter[current_extruder]} T{flush_temperatures[current_extruder]} P[old_filament_temp] S1\n{else}\nM620.10 A0 F{flush_volumetric_speeds[current_extruder]/2.4053*60*0.8} L[flush_length] H{nozzle_diameter[current_extruder]} T{flush_temperatures[current_extruder]} P[old_filament_temp] S1\n{endif}\n\n{if ((filament_type[next_extruder] == \"PLA\") || (filament_type[next_extruder] == \"PLA-CF\") || (filament_type[next_extruder] == \"PETG\")) && (nozzle_diameter[next_extruder] == 0.2)}\nM620.10 A1 F74.8347 L[flush_length] H{nozzle_diameter[next_extruder]} T{flush_temperatures[next_extruder]} P[new_filament_temp] S1\n{else}\nM620.10 A1 F{flush_volumetric_speeds[next_extruder]/2.4053*60*0.8} L[flush_length] H{nozzle_diameter[next_extruder]} T{flush_temperatures[next_extruder]} P[new_filament_temp] S1\n{endif}\n\n{if long_retraction_when_cut}\nM620.11 P1 I[current_extruder] B[current_hotend] E-{retraction_distance_when_cut} F{max((flush_volumetric_speeds[current_extruder]/2.4053*60), 200)}\n{else}\nM620.11 P0 I[current_extruder] B[current_hotend] E0\n{endif}\n\n\nM620.15 P[filament_pre_cooling_temperature_nc[next_extruder]]\nM620.15 C{new_filament_temp - filament_cooling_before_tower[next_extruder]}\nM620.11 O1 T[filament_retract_length_nc]\n\n{if long_retraction_when_ec}\nM620.11 K1 I[current_extruder] B[current_hotend] R{retraction_distance_when_ec} F{max((flush_volumetric_speeds[current_extruder]/2.4053*60), 200)}\n{else}\nM620.11 K0 I[current_extruder] B[current_hotend] R0\n{endif}\n\nM620.15 C{new_filament_temp - filament_cooling_before_tower[next_extruder]}\n\nM628 S1\n{if filament_type[current_extruder] == \"TPU\"}\nM620.11 S0 L0 I[current_extruder] B[current_hotend] E-{retraction_distances_when_cut[current_extruder]} F{max((flush_volumetric_speeds[current_extruder]/2.4053*60), 200)}\n{else}\n{if (filament_type[current_extruder] == \"PA\") || (filament_type[current_extruder] == \"PA-GF\")}\nM620.11 S1 L0 I[current_extruder] B[current_hotend] R4 D2 E-{retraction_distances_when_cut[current_extruder]} F{max((flush_volumetric_speeds[current_extruder]/2.4053*60), 200)}\n{else}\nM620.11 S1 L0 I[current_extruder] B[current_hotend] R10 D8 E-{retraction_distances_when_cut[current_extruder]} F{max((flush_volumetric_speeds[current_extruder]/2.4053*60), 200)}\n{endif}\n{endif}\nM629\n\n{if (filament_type[current_extruder] == \"TPU\") && (filament_map[current_extruder] == 2) && (old_extruder_variant != \"Direct Drive TPU High Flow\")}\nM620.11 H2 C331\n{else}\nM620.11 H0\n{endif}\n\n{if  (old_extruder_variant == \"Direct Drive TPU High Flow\") && (filament_map[current_extruder] == 2) && (filament_map[next_extruder] == 1)}\n;debug log pe:{previous_extruder} ce:{current_extruder} ne:{next_extruder} oev: {old_extruder_variant} nev:{new_extruder_variant}\n;debug fm-curr:{filament_map[current_extruder]} fm-next:{filament_map[next_extruder]}\n;sw from R2L&TPU kit, travel run a distance for sketch TPU\nG1 X30 Y30 F5000\nM400\nG1 X300 Y30 F5000\nM400\n{endif}\n\nT[next_extruder] H[next_hotend]\n\n;deretract\n{if filament_type[next_extruder] == \"TPU\"}\n{else}\n{if (filament_type[next_extruder] == \"PA\") || (filament_type[next_extruder] == \"PA-GF\")}\n;VG1 E1 F{max(new_filament_e_feedrate, 200)}\n;VG1 E1 F{max(new_filament_e_feedrate/2, 100)}\n{else}\n;VG1 E4 F{max(new_filament_e_feedrate, 200)}\n;VG1 E4 F{max(new_filament_e_feedrate/2, 100)}\n{endif}\n{endif}\n\n; VFLUSH_START\n\n{if flush_length>41.5}\n;VG1 E41.5 F{min(old_filament_e_feedrate,new_filament_e_feedrate)}\n;VG1 E{flush_length-41.5} F{new_filament_e_feedrate}\n{else}\n;VG1 E{flush_length} F{min(old_filament_e_feedrate,new_filament_e_feedrate)}\n{endif}\n\nSYNC T{ceil(flush_length / 125) * 5}\n\n; compensate for heating and cooling\n{if flush_length > 0}\n{if flush_temperatures[next_extruder] > new_filament_temp}\nSYNC T{(flush_temperatures[next_extruder]-(new_filament_temp - filament_cooling_before_tower[next_extruder]))/hotend_cooling_rate[filament_map[next_extruder]-1]}\nSYNC T{(flush_temperatures[next_extruder]-(new_filament_temp - filament_cooling_before_tower[next_extruder]))/hotend_heating_rate[filament_map[next_extruder]-1]}\n{else}\nSYNC T{(new_filament_temp - filament_cooling_before_tower[next_extruder] -flush_temperatures[next_extruder])/hotend_cooling_rate[filament_map[next_extruder]-1]}\nSYNC T{(new_filament_temp - filament_cooling_before_tower[next_extruder] -flush_temperatures[next_extruder])/hotend_heating_rate[filament_map[next_extruder]-1]}\n{endif}\n{endif}\n\n; VFLUSH_END\n\nM1002 set_filament_type:{filament_type[next_extruder]}\n\nM400\nM83\n{if next_extruder < 255}\n\n\nM620.10 R{new_extruder_retracted_length}\n\n{if (print_sequence == \"by object\" && !has_wipe_tower)}\nM628 S0 F1 L10.0\n; VFLUSH_START\n;VG1 E10 F[new_filament_e_feedrate]\n; VFLUSH_END\n{else}\nM628 S0\n{endif}\n;VM109 S[new_filament_temp]\n\nM629\nM400\n\n;prime_tower_interface\n{if is_prime_tower_interface && filament_tower_interface_purge_volume !=0}\nG150.1\nM620.13 W0 L{filament_tower_interface_purge_volume} T{filament_tower_interface_print_temp} R0.0\n{endif}\n;prime_tower_interface\n\nM983.3 F{filament_max_volumetric_speed[next_extruder]/2.4} A0.4 R{new_extruder_retracted_length}\n\n\nM400\n{if wipe_avoid_perimeter}\nG387 Y320 J1 F10000\nG1 X{wipe_avoid_pos_x} F30000\n{endif}\nG387 Y295 J1 F30000\nG387 Y265 J1 F18000\nG1 Z{max_layer_z + 3.0} F3000\n{if layer_z <= (initial_layer_print_height + 0.001)}\nM204 S[initial_layer_acceleration]\n{else}\nM204 S[default_acceleration]\n{endif}\n{else}\nG1 X[x_after_toolchange] Y[y_after_toolchange] Z[z_after_toolchange] F12000\n{endif}\nM621 S[next_extruder]A\n\nM622.1 S0 ;for prev version, default skip\nM1002 judge_flag powerloss_resume_flag\nM622 J1\nM983.3 F{filament_max_volumetric_speed[next_extruder]/2.4} A0.4 R{new_extruder_retracted_length}\nM400\n{if wipe_avoid_perimeter}\nG387 Y320 J1 F10000\nG1 X{wipe_avoid_pos_x} F30000\n{endif}\nG387 Y295 J1 F30000\nG387 Y265 J1 F18000\nG1 Z{max_layer_z + 3.0} F3000\n{if layer_z <= (initial_layer_print_height + 0.001)}\nM204 S[initial_layer_acceleration]\n{else}\nM204 S[default_acceleration]\n{endif}\nM1002 set_flag powerloss_resume_flag=0\nM623\n\nM993 A3 B3 C3 ; nozzle cam detection allow status restore.\n\n{if (filament_type[next_extruder]  == \"TPU\")}\nM1015.3 S1;enable tpu clog detect\n{else}\nM1015.3 S0;disable tpu clog detect\n{endif}\n\n{if (filament_type[next_extruder] == \"PLA\") ||  (filament_type[next_extruder] == \"PETG\")\n ||  (filament_type[next_extruder] == \"PLA-CF\")  ||  (filament_type[next_extruder] == \"PETG-CF\")}\nM1015.4 S1 K1 H[nozzle_diameter] ;enable E air printing detect\n{else}\nM1015.4 S0 ; disable E air printing detect\n{endif}\n\nM620.6 I[next_extruder] H[next_hotend] W1 ;enable ams air printing detect\nM620 O{toolchange_count + 1}\nM1002 gcode_claim_action : 0
; circle_compensation_manual_offset = 0
; circle_compensation_speed = 200
; close_additional_fan_first_x_layers = 1
; close_fan_the_first_x_layers = 1
; compatible_printers_condition = 
; complete_print_exhaust_fan_speed = 70
; cool_plate_temp = 35
; cool_plate_temp_initial_layer = 35
; cooling_filter_enabled = 0
; cooling_perimeter_transition_distance = 10
; cooling_slowdown_logic = uniform_cooling
; counter_coef_1 = 0
; counter_coef_2 = 0.0025
; counter_coef_3 = 0.014
; counter_limit_max = 0.076
; counter_limit_min = 0.014
; curr_bed_type = Textured PEI Plate
; default_acceleration = 8000,8000
; default_filament_colour = ""
; default_filament_profile = "Bambu PLA Basic @BBL H2C"
; default_jerk = 0
; default_nozzle_volume_type = Standard,Standard
; default_print_profile = 0.20mm Standard @BBL H2C
; deretraction_speed = 30,30
; detect_floating_vertical_shell = 1
; detect_narrow_internal_solid_infill = 1
; detect_overhang_wall = 1
; detect_thin_wall = 0
; diameter_limit = 50
; different_settings_to_system = ;;
; draft_shield = disabled
; during_print_exhaust_fan_speed = 70
; elefant_foot_compensation = 0.15
; embedding_wall_into_infill = 0
; enable_arc_fitting = 1
; enable_circle_compensation = 0
; enable_filament_dynamic_map = 0
; enable_height_slowdown = 0,0
; enable_long_retraction_when_cut = 2
; enable_mixed_color_sublayer = 0
; enable_order_independent_overlap_carving = 0
; enable_overhang_bridge_fan = 1
; enable_overhang_speed = 1,1
; enable_pre_heating = 1
; enable_pressure_advance = 0
; enable_prime_tower = 1
; enable_support = 1
; enable_support_ironing = 0
; enable_tower_interface_features = 1
; enable_wrapping_detection = 0
; enforce_support_layers = 0
; eng_plate_temp = 55
; eng_plate_temp_initial_layer = 55
; ensure_vertical_shell_thickness = enabled
; exclude_object = 1
; extruder_ams_count = 1#0|4#1;1#0|4#1
; extruder_clearance_dist_to_rod = 50
; extruder_clearance_height_to_lid = 201
; extruder_clearance_height_to_rod = 47.4
; extruder_clearance_max_radius = 96
; extruder_colour = #018001;#018001
; extruder_max_nozzle_count = 1,6
; extruder_nozzle_stats = Standard#1;Standard#6
; extruder_offset = 0x0,0x0
; extruder_printable_area = 0x0,325x0,325x320,0x320#25x0,330x0,330x320,25x320
; extruder_printable_height = 320,325
; extruder_type = Direct Drive,Direct Drive
; extruder_variant_list = "Direct Drive Standard,Direct Drive High Flow";"Direct Drive Standard,Direct Drive High Flow"
; fan_cooling_layer_time = 100
; fan_direction = left
; fan_max_speed = 80
; fan_min_speed = 60
; filament_adaptive_volumetric_speed = 0
; filament_adhesiveness_category = 100
; filament_bridge_speed = 25
; filament_change_length = 4
; filament_change_length_nc = 4
; filament_colour = #00AE42
; filament_cooling_before_tower = 10
; filament_cost = 24.99
; filament_density = 1.26
; filament_dev_ams_drying_ams_limitations = 1
; filament_dev_ams_drying_heat_distortion_temperature = 45
; filament_dev_ams_drying_temperature = 45
; filament_dev_ams_drying_time = 12
; filament_dev_chamber_drying_bed_temperature = 70
; filament_dev_chamber_drying_time = 12
; filament_dev_drying_cooling_temperature = 45
; filament_dev_drying_softening_temperature = 50
; filament_diameter = 1.75
; filament_enable_overhang_speed = 1
; filament_end_gcode = "; filament end gcode \n"
; filament_extruder_compatibility = 0
; filament_extruder_variant = "Direct Drive Standard"
; filament_flow_ratio = 0.99
; filament_flush_temp = 0
; filament_flush_temp_fast = 0
; filament_flush_volumetric_speed = 0
; filament_ids = GFA00
; filament_is_mixed = 0
; filament_is_support = 0
; filament_map = 2
; filament_map_2 = 1
; filament_map_mode = Auto For Flush
; filament_max_volumetric_speed = 25
; filament_metal_stickiness = None
; filament_minimal_purge_on_wipe_tower = 15
; filament_mixed_components = ""
; filament_mixed_gradient = 0
; filament_mixed_gradient_curve = ""
; filament_mixed_gradient_per_part = 0
; filament_mixed_gradient_range = ""
; filament_mixed_sublayer_ratios = ""
; filament_notes = 
; filament_nozzle_map = 1
; filament_overhang_1_4_speed = 0
; filament_overhang_2_4_speed = 50
; filament_overhang_3_4_speed = 30
; filament_overhang_4_4_speed = 10
; filament_overhang_totally_speed = 10
; filament_pre_cooling_temperature = 0
; filament_pre_cooling_temperature_nc = 180
; filament_preheat_temperature_delta = 20
; filament_prime_volume = 30
; filament_prime_volume_nc = 30
; filament_printable = 3
; filament_ramming_travel_time = 0
; filament_ramming_travel_time_nc = 1
; filament_ramming_volumetric_speed = -1
; filament_ramming_volumetric_speed_nc = -1
; filament_retract_length_nc = 18
; filament_retraction_length = 0.4
; filament_scarf_gap = 0%
; filament_scarf_height = 10%
; filament_scarf_length = 10
; filament_scarf_seam_type = none
; filament_self_index = 1
; filament_settings_id = "Bambu PLA Basic @BBL H2C"
; filament_shrink = 100%
; filament_soluble = 0
; filament_start_gcode = "; filament start gcode\n"
; filament_tower_interface_pre_extrusion_dist = 10
; filament_tower_interface_pre_extrusion_length = 0
; filament_tower_interface_print_temp = -1
; filament_tower_interface_purge_volume = 20
; filament_tower_ironing_area = 4
; filament_type = PLA
; filament_velocity_adaptation_factor = 1
; filament_vendor = "Bambu Lab"
; filament_volume_map = 0
; filament_wipe = 1
; filament_wipe_distance = 1
; filament_z_hop_types = Spiral Lift
; filename_format = {input_filename_base}_{filament_type[0]}_{print_time}.gcode
; fill_multiline = 1
; filter_out_gap_fill = 0
; first_layer_print_sequence = 0
; first_x_layer_fan_speed = 0
; first_x_layer_part_fan_speed = 0
; flush_into_infill = 0
; flush_into_objects = 0
; flush_into_support = 1
; flush_multiplier = 1
; flush_multiplier_fast = 1.2
; flush_volumes_matrix = 0,280,280,280,280,0,280,280,280,280,0,280,280,280,280,0
; flush_volumes_vector = 140,140,140,140,140,140,140,140
; full_fan_speed_layer = 0
; fuzzy_skin = none
; fuzzy_skin_first_layer = 0
; fuzzy_skin_mode = displacement
; fuzzy_skin_noise_type = classic
; fuzzy_skin_octaves = 4
; fuzzy_skin_persistence = 0.5
; fuzzy_skin_point_distance = 0.8
; fuzzy_skin_scale = 1
; fuzzy_skin_thickness = 0.3
; gap_infill_speed = 250,250
; gcode_add_line_number = 0
; gcode_flavor = marlin
; grab_length = 0,0
; group_algo_with_time = 0
; has_filament_switcher = 0
; has_scarf_joint_seam = 0
; head_wrap_detect_zone = 
; hole_coef_1 = 0
; hole_coef_2 = -0.0028
; hole_coef_3 = 0.12
; hole_limit_max = 0.12
; hole_limit_min = 0.05
; hot_plate_temp = 55
; hot_plate_temp_initial_layer = 55
; hotend_cooling_rate = 1.6,3.4
; hotend_heating_rate = 3.5,13.3
; impact_strength_z = 13.8
; independent_support_layer_height = 1
; infill_combination = 0
; infill_direction = 45
; infill_instead_top_bottom_surfaces = 0
; infill_jerk = 9
; infill_lock_depth = 1
; infill_rotate_step = 0
; infill_shift_step = 0.4
; infill_wall_overlap = 15%
; inherits_group = ;;
; initial_layer_acceleration = 500,500
; initial_layer_flow_ratio = 1
; initial_layer_infill_speed = 105,105
; initial_layer_jerk = 9
; initial_layer_line_width = 0.5
; initial_layer_print_height = 0.2
; initial_layer_speed = 50,50
; initial_layer_travel_acceleration = 6000,6000
; inner_wall_acceleration = 0,0
; inner_wall_jerk = 9
; inner_wall_line_width = 0.45
; inner_wall_speed = 300,300
; interface_shells = 0
; interlocking_beam = 0
; interlocking_beam_layer_count = 2
; interlocking_beam_width = 0.8
; interlocking_boundary_avoidance = 2
; interlocking_depth = 2
; interlocking_orientation = 22.5
; internal_bridge_support_thickness = 0.8
; internal_solid_infill_line_width = 0.42
; internal_solid_infill_pattern = zig-zag
; internal_solid_infill_speed = 250,250
; ironing_direction = 45
; ironing_fan_speed = -1
; ironing_flow = 15%
; ironing_inset = 0.21
; ironing_pattern = zig-zag
; ironing_spacing = 0.15
; ironing_speed = 30
; ironing_type = no ironing
; is_infill_first = 0
; layer_change_gcode = ; layer num/total_layer_count: {layer_num+1}/[total_layer_count]\n; update layer progress\nM73 L{layer_num+1}\nM991 S0 P{layer_num} ;notify layer change
; layer_height = 0.2
; line_width = 0.42
; locked_skeleton_infill_pattern = zigzag
; locked_skin_infill_pattern = crosszag
; long_retractions_when_cut = 1,1
; long_retractions_when_ec = 1
; machine_bed_mass_Y = 0
; machine_end_gcode = ;===== machine: H2C end =====\n;====== date: 20260313 ======\n\nG392 S0 ;turn off nozzle clog detect\nM993 A0 B0 C0 ; nozzle cam detection not allowed.\n\nM400 ; wait for buffer to clear\nG92 E0 ; zero the extruder\nM211 Z1\nM640.2 R0\n\nG90\nG1 Z{max_layer_z + 0.4} F900 ; lower z a little\nM1002 judge_flag timelapse_record_flag\nM622 J1\n    G150.3\n    M400 ; wait all motion done\n    M991 S0 P-1 ;end smooth timelapse at safe pos\n    M400 S5 ;wait for last picture to be taken\nM623  ;end of \"timelapse_record_flag\"\n\nG90\nG1 Z{max_layer_z + 10} F900 ; lower z a little\n\nG90\nM141 S0 ; turn off chamber heating\nM140 S0 ; turn off bed\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off remote part cooling fan\nM106 P3 S0 ; turn off chamber cooling fan\nM106 P9 S0 ; turn off ext toodhead cooling fan\n\n; pull back filament to AMS\nM620 S65535\n{if long_retraction_when_cut}\nM620.11 P1 I[current_extruder] B[current_hotend] E-{retraction_distance_when_cut} F{max((flush_volumetric_speeds[current_extruder]/2.4053*60), 200)}\n{else}\nM620.11 P0 I[current_extruder] B[current_hotend] E0\n{endif}\n\n{if long_retraction_when_ec}\nM620.11 K1 I[current_extruder] B[current_hotend] R{retraction_distance_when_ec} F{max((flush_volumetric_speeds[current_extruder]/2.4053*60), 200)}\n{else}\nM620.11 K0 I[current_extruder] B[current_hotend] R0\n{endif}\n\nM620.11 P1 I[current_extruder] B[current_hotend] E-14\nT65535\nG150.2\nM621 S65535\n\nM620 S65279\nT65279\nG150.2\nM621 S65279\n\nG150.3\n\nM104 S0 T0; turn off hotend\nM104 S0 T1; turn off hotend\n\nM400 ; wait all motion done\nM17 S\nM17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom\n{if (100.0 - max_layer_z/2) > 0}\n    {if (max_layer_z + 100.0 - max_layer_z/2) < 320}\n        G1 Z{max_layer_z + 100.0 - max_layer_z/2} F600\n        G1 Z{max_layer_z + 98.0 - max_layer_z/2}\n    {else}\n        G1 Z320 F600\n        G1 Z320\n    {endif}\n{else}\n    {if (max_layer_z + 4.0) < 320}\n        G1 Z{max_layer_z + 4.0} F600\n        G1 Z{max_layer_z + 2.0}\n    {else}\n        G1 Z320 F600\n        G1 Z320\n    {endif}\n{endif}\nM400 P100\nM17 R ; restore z current\n\nM220 S100  ; Reset feedrate magnitude\nM201.2 K1.0 ; Reset acc magnitude\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 0\n\nM1015.4 S0 K0 ;disable air printing detect\n\n\n;=====printer finish air purification=========\nM622.1 S0\nM1002 judge_flag print_finish_air_filt_flag\n\nM622 J1\nM1002 gcode_claim_action : 66\nM145 P1\nM106 P6 S255\nM400 S180\nM106 P6 S0\nM623\n\nM622 J2\nM1002 gcode_claim_action : 66\nM145 P0\nM106 P3 S127\nM400 S180\nM106 P3 S0\nM623\n;=====printer finish air purification=========\n\n;=====printer finish  sound=========\nM17\nM400 S1\nM1006 S1\nM1006 A53 B10 L99 C53 D10 M99 E53 F10 N99 \nM1006 A57 B10 L99 C57 D10 M99 E57 F10 N99 \nM1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 \nM1006 A53 B10 L99 C53 D10 M99 E53 F10 N99 \nM1006 A57 B10 L99 C57 D10 M99 E57 F10 N99 \nM1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 \nM1006 A48 B10 L99 C48 D10 M99 E48 F10 N99 \nM1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 \nM1006 A60 B10 L99 C60 D10 M99 E60 F10 N99 \nM1006 W\n;=====printer finish  sound=========\nM400\nM18\n\n
; machine_hotend_change_time = 0
; machine_load_filament_time = 15
; machine_max_acceleration_e = 5000,5000,5000,5000
; machine_max_acceleration_extruding = 20000,20000,20000,20000
; machine_max_acceleration_retracting = 5000,5000,5000,5000
; machine_max_acceleration_travel = 9000,9000,9000,9000
; machine_max_acceleration_x = 20000,20000,20000,20000
; machine_max_acceleration_y = 20000,20000,20000,20000
; machine_max_acceleration_z = 500,500,500,500
; machine_max_force_Y = 0
; machine_max_jerk_e = 2.5,2.5,2.5,2.5
; machine_max_jerk_x = 9,9,9,9
; machine_max_jerk_y = 9,9,9,9
; machine_max_jerk_z = 3,3,3,3
; machine_max_printed_mass = 0
; machine_max_speed_e = 50,50,50,50
; machine_max_speed_x = 1000,1000,1000,1000
; machine_max_speed_y = 1000,1000,1000,1000
; machine_max_speed_z = 30,30,30,30
; machine_min_extruding_rate = 0,0
; machine_min_travel_rate = 0,0
; machine_pause_gcode = M400 U1
; machine_prepare_compensation_time = 260
; machine_start_gcode = ;===== machine: H2C =========================\n;===== date: 20260422 =====================\n\n;M1002 set_flag extrude_cali_flag=1\n;M1002 set_flag g29_before_print_flag=1\n;M1002 set_flag auto_cali_toolhead_offset_flag=1\n;M1002 set_flag build_plate_detect_flag=1\n\nM993 A0 B0 C0 ; nozzle cam detection not allowed.\n\nM400\n;M73 P99\n\nM960 S10 P1 ; ext fan led\n\n;=====printer start sound ===================\nM17\nM400 S1\nM1006 S1\nM1006 A53 B9 L99 C53 D9 M99 E53 F9 N99 \nM1006 A56 B9 L99 C56 D9 M99 E56 F9 N99 \nM1006 A61 B9 L99 C61 D9 M99 E61 F9 N99 \nM1006 A53 B9 L99 C53 D9 M99 E53 F9 N99 \nM1006 A56 B9 L99 C56 D9 M99 E56 F9 N99 \nM1006 A61 B18 L99 C61 D18 M99 E61 F18 N99 \nM1006 W\n;=====printer start sound ===================\n\n;===== reset machine status =================\nM204 S10000\nM630 S0 P0\n\nG90\nM17 D ; reset motor current to default\nM960 S5 P1 ; turn on logo lamp\nG90\nM1002 set_gcode_claim_speed_level 5 ;Reset speed level\nM220 S100 ;Reset Feedrate\nM221 S100 ;Reset Flowrate\nM73.2   R1.0 ;Reset left time magnitude\nG29.1 Z{+0.0} ; clear z-trim value first\nM983.1 M1 \nM901 D4\nM481 S0 ; turn off cutter pos comp\nG28.140 D0; reset pre-extrude z pos\n;===== reset machine status =================\n\nM620 M ;enable remap\nM620 N ;enable hotend remap\nM620 T0 ;print tmpr\nM620 T1 ;sn -> pos\nM620 T2 ;filament_id\n\n;===== start to heat heatbed & hotend==========\n\n    M104 O-80 A\n    M140 D[bed_temperature_initial_layer_single]\n\n;===== start to heat heatbead & hotend==========\n\n;===== avoid end stop =================\nG91\nG380 S2 Z42 F1200\nG380 S2 Z-12 F1200\nG90\n;===== avoid end stop =================\n\n;==== set airduct mode ==== \n\n{if (overall_chamber_temperature >= 40)}\n\n    M145 P1 ; set airduct mode to heating mode for heating\n    M106 P2 S0 ; turn off auxiliary fan\n    M106 P3 S0 ; turn off chamber fan\n\n{else}\n    M145 P0 ; set airduct mode to cooling mode for cooling\n    M106 P2 S178 ; turn on auxiliary fan for cooling\n    M106 P3 S127 ; turn on chamber fan for cooling\n\n    M1002 gcode_claim_action : 29\n    M191 S0 ; wait for chamber temp\n    M106 P2 S0 ; turn off auxiliary fan\n    {if (min_vitrification_temperature <= 50)}\n        {if (nozzle_diameter == 0.2)}\n            M142 P1 R30 S35 T40 U0.3 V0.5 W0.8 O40 ; set PLA/TPU ND0.2 chamber autocooling\n        {else}\n            M142 P1 R30 S40 T45 U0.3 V0.5 W0.8 O45; set PLA/TPU ND0.4 chamber autocooling\n        {endif}\n    {else}\n        {if (!is_all_bbl_filament)}\n            M142 P1 R35 S40 T45 U0.3 V0.5 W0.8 O45 L1 ; set third-party PETG chamber autocooling\n        {else}\n            {if (nozzle_diameter == 0.2)}\n                M142 P1 R35 S45 T50 U0.3 V0.5 W0.8 O50 L1 ; set PETG ND0.2 chamber autocooling\n            {else}\n                M142 P1 R35 S50 T55 U0.3 V0.5 W0.8 O55 L1 ; set PETG ND0.4 chamber autocooling\n            {endif}\n        {endif}\n    {endif}\n{if(cooling_filter_enabled)}\nM145.2 P0 F0\n{else}\nM145.2 P0 F1\n{endif}\n{endif}\n;==== set airduct mode ==== \n\n\n;====== cog noise reduction=================\nM982.2 S1 ; turn on cog noise reduction\n\n;===== first homing start =====\nM1002 gcode_claim_action : 13\n\nM640 S\nM640.1 R\nM641\nG28 X T300\nT1000\n\nG150.3\nM972 S24 P0 T2000 ; live-view camera foolproof\nM972 S46 P0 T5000 ; vortek anti-collision\nM640.1 S\nM640.4\n{if (first_non_support_filaments[0] != -1)}\nM640 S\nM640.8 T A{first_non_support_filaments[0]} H{first_non_support_hotend[0]}\nM640.7 L\nM641\n{endif}\n\n\n{if wipe_tower_center_pos_valid}\n    M620.14 X[wipe_tower_center_pos_x] Y[wipe_tower_center_pos_y]\n{else}\n    M620.14 X95.5 Y336\n{endif}\n\n\nG150.1 F18000 ; wipe mouth to avoid filament stick to heatbed\nG150.3 F18000\nM400 P200\n\nM1002 gcode_claim_action : 74 ; Heatbed surface foreign object detection\nM104 S0\n{if curr_bed_type==\"Textured PEI Plate\"}\nM972 S26 P0 C0\n{else}\nM972 S36 P0 C0 X1\n{endif}\nM972 S35 P0 C0\n\nM972 S41 P0 T5000 ; trash can anti-collision\n\nM1009 Q1 L1\nG91\nG380 S2 Z30 F1200 ; lower heatbed to move toolhead\nG90\nG1 X175 Y160 F30000\nG28 Z P0 T250\nM1009 Q1 L0\n\n\n;===== first homing end =====\n\n;===== detection start =====\n    \nM1002 judge_flag build_plate_detect_flag\nM104 S0\nM622 S1\n    ;M1002 gcode_claim_action : 11 ; Indentifying build plate type\n    M972 S19 P0 C0    ; heatbed presence detection\n    M972 S31 P0 T5000 ; toolhead camera dirty detection\n    ;M1002 gcode_claim_action : 73 ; Build plate alignment detection\n    M972 S34 P0 T5000 ; heatbed plate offset detection\nM623\n\nM1002 gcode_claim_action : 72 ; Hotend Type Detection\nT1001\nM972 S14 P0 T5000 ; nozzle type detection\n\nM104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]} T{filament_map[initial_no_support_extruder] % 2} ; rise temp in advance\n\nG151 P{filament_map[initial_no_support_extruder] % 2} M ; plug the heat nozzle\n\n{if max_print_z >= 145}\nM1002 gcode_claim_action : 75 ; Heatbed underside foreign object detection\nG3811 Z{max_print_z}  ; Detect obstacles at the bottom of the heated bed\n{endif}\n\n;===== detection end =====\n\nM400\n;M73 P99\n\n;===== prepare print temperature and material ==========\nM400\nM211 X0 Y0 Z0 ;turn off soft endstop\nM975 S1 ; turn on input shaping\n\nG29.2 S0 ; avoid invalid abl data\n\n{if ((filament_type[initial_no_support_extruder] == \"PLA\") || (filament_type[initial_no_support_extruder] == \"PLA-CF\") || (filament_type[initial_no_support_extruder] == \"PETG\")) && (nozzle_diameter[initial_no_support_extruder] == 0.2)}\nM620.10 A0 F74.8347 H{nozzle_diameter[initial_no_support_extruder]} T{flush_temperatures[initial_no_support_extruder]} P{nozzle_temperature_initial_layer[initial_no_support_extruder]} S1\nM620.10 A1 F74.8347 H{nozzle_diameter[initial_no_support_extruder]} T{flush_temperatures[initial_no_support_extruder]} P{nozzle_temperature_initial_layer[initial_no_support_extruder]} S1\n{else}\nM620.10 A0 F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60*0.8} H{nozzle_diameter[initial_no_support_extruder]} T{flush_temperatures[initial_no_support_extruder]} P{nozzle_temperature_initial_layer[initial_no_support_extruder]} S1\nM620.10 A1 F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60*0.8} H{nozzle_diameter[initial_no_support_extruder]} T{flush_temperatures[initial_no_support_extruder]} P{nozzle_temperature_initial_layer[initial_no_support_extruder]} S1\n{endif}\n\nM620.11 P1 I[initial_no_support_extruder] B[initial_no_support_hotend] E0\n\n{if long_retraction_when_ec }\nM620.11 K1 I[initial_no_support_extruder] B[initial_no_support_hotend] R{retraction_distance_when_ec} F{max((flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60), 200)}\n{else}\nM620.11 K0 I[initial_no_support_extruder] B[initial_no_support_hotend] R0\n{endif}\n\nM628 S1\n{if filament_type[initial_no_support_extruder] == \"TPU\"}\n    M620.11 S0 L0 I[initial_no_support_extruder] B[initial_no_support_hotend] E-{retraction_distances_when_cut[initial_no_support_extruder]} F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60}\n{else}\n{if (filament_type[initial_no_support_extruder] == \"PA\") ||  (filament_type[initial_no_support_extruder] == \"PA-GF\")}\n    M620.11 S1 L0 I[initial_no_support_extruder] B[initial_no_support_hotend] R4 D2 E-{retraction_distances_when_cut[initial_no_support_extruder]} F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60}\n{else}\n    M620.11 S1 L0 I[initial_no_support_extruder] B[initial_no_support_hotend] R10 D8 E-{retraction_distances_when_cut[initial_no_support_extruder]} F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60}\n{endif}\n{endif}\nM629\n\nM620 S[initial_no_support_extruder]A H[initial_no_support_hotend] ; switch material if AMS exist\nM1002 gcode_claim_action : 4\nM1002 set_filament_type:UNKNOWN\nM400\nT[initial_no_support_extruder] H[initial_no_support_hotend]\nM400\nM628 S0\nM629\nM400\nM1002 set_filament_type:{filament_type[initial_no_support_extruder]}\nM621 S[initial_no_support_extruder]A\n\nM104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]}\nM400\nM106 P1 S0\n\nG91\nG1 Y-16 F60000\nG90\n\nG29.2 S1\n;===== prepare print temperature and material ==========\n\n\nM400\n;M73 P99\n\n;===== xy ofst cali start =====\n\nM1002 judge_flag auto_cali_toolhead_offset_flag\n\nM622 J2\n    M1002 gcode_claim_action : 54\n    M190 D[bed_temperature_initial_layer_single]\n    \n    M1002 gcode_claim_action : 39\n    M620 D[initial_no_support_hotend]\n    G383.3 U140 L{initial_no_support_extruder}\nM623\n\nM622 J1\n    M1002 gcode_claim_action : 54\n    M190 D[bed_temperature_initial_layer_single]\n\n    M1002 gcode_claim_action : 39\n    M620 D[initial_no_support_hotend]\n    G383 O2 U140 L{initial_no_support_extruder}\nM623\n\n;===== xy ofst cali end =====\n\n;===== start to heat heatbed & hotend==========\n\n    M1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n    G150.3\n    M104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]}\n    M140 S[bed_temperature_initial_layer_single]\n\n    ;===== set chamber temperature ==========\n    {if (overall_chamber_temperature >= 40)}\n        M145 P1 ; set airduct mode to heating mode\n        M141 S[overall_chamber_temperature] ; Let Chamber begin to heat\n    {endif}\n    ;===== set chamber temperature ==========\n\n;===== start to heat heatbead & hotend==========\n\n\n\nM400\n;M73 P99\n\n;===== auto extrude cali start =========================\nM975 S1\nM1002 judge_flag extrude_cali_flag\n\nM622 J0\n    M983.3 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4} A0.4 ; cali dynamic extrusion compensation\nM623\n\nM622 J1\n    M1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n    M1002 gcode_claim_action : 8\n\n    M109 S{nozzle_temperature[initial_no_support_extruder]}\n\n    G90\n    M83\n    M983.3 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4} A0.4 ; cali dynamic extrusion compensation\n\n    M400\n    M106 P1 S255\n    M400 S5\n    M106 P1 S0\n    G150.3\nM623\n\nM622 J2\n    M1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n    M1002 gcode_claim_action : 8\n\n    M109 S{nozzle_temperature[initial_no_support_extruder]}\n\n    G90\n    M83\n    M983.3 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4} A0.4 ; cali dynamic extrusion compensation\n\n    M400\n    M106 P1 S255\n    M400 S5\n    M106 P1 S0\n    G150.3\nM623\n\n;===== auto extrude cali end =========================\n\n{if filament_type[initial_no_support_extruder] == \"TPU\"}\n    G150.2\n    G150.1\n    G150.2\n    G150.1\n    G150.2\n    G150.1\n{else}\n    G150.3\n    M106 P1 S0\n    M400 S2\n    M109 S{nozzle_temperature[initial_no_support_extruder]} ; wait tmpr to extrude\n    M83\n    {if(nozzle_diameter == 0.8)}\n        G1 E60 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4053*60}\n    {else}\n        G1 E45 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4053*60}\n    {endif}\n    G1 E-3 F1800\n    M400 P500\n    G150.2\n    G150.1\n{endif}\n\nG91\nG1 Y-16 F12000 ; move away from the trash bin\nG90\n\nM400\n;M73 P99\n\n;===== wipe right nozzle start =====\n\nM1002 gcode_claim_action : 14\n    G150 T{nozzle_temperature_initial_layer[initial_no_support_extruder]}\n    {if (overall_chamber_temperature >= 40)}\n        G150 T{nozzle_temperature_initial_layer[initial_no_support_extruder] - 80}\n    {endif}\nM106 S255 ; turn on fan to cool the nozzle\n\n;===== wipe left nozzle end =====\n\nM400\n;M73 P99\n\nM1002 judge_flag auto_cali_toolhead_offset_flag\nM622 J0\n    G91\n    G1 Z5 F1200\n    G90\n    M1012.7\n    G383.7 U140 J0\nM623\n\n{if (overall_chamber_temperature >= 40)}\n    M1002 gcode_claim_action : 49\n    M191 S[overall_chamber_temperature] ; wait for chamber temp\n{endif}\n\nM400\n;M73 P99\n\n;===== bed leveling ==================================\n\nM1002 judge_flag g29_before_print_flag\n\nM190 S[bed_temperature_initial_layer_single]; ensure bed temp\nM109 S140 A\nM106 S0 ; turn off fan , too noisy\n\nG91\nG1 Z10 F1200\n{if (first_non_support_filaments[0] != -1)}\nM640 S\nM83\nG1 E-3 F1500\nM640.7 U\nM640.7 L\nM640.2 R1\nM641\n{endif}\nG90\nG1 X175 Y160 F30000\n\nM622 J1\n    M1002 gcode_claim_action : 1\n    G29.20 A3\n    G29 A1 O X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]} R \n    M400\nM623\n    \nM622 J2\n    M1002 gcode_claim_action : 1\n    {if has_tpu_in_first_layer}\n        G29.20 A3\n        G29 A1 O X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]} R\n    {else}\n        G29.20 A4\n        G29 A2 O X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]} R\n    {endif}\n    M400\nM623\n\nM622 J0\n    G28 R\nM623\n\n;===== bed leveling end ================================\n\nG39.1 ; cali nozzle wrapped detection pos\n\nG90\nG1 Z5 F1200\nG1 X270 Y-0.5 F60000\nG28.140 S0 ; cali pre-extrude z pos\n\n;============switch again==================\nM211 X0 Y0 Z0 ;turn off soft endstop\nG91\nG1 Z6 F1200\nG90\nM1002 set_filament_type:{filament_type[initial_no_support_extruder]}\nM620 S[initial_no_support_extruder]A H[initial_no_support_hotend]\nM400\nT[initial_no_support_extruder] H[initial_no_support_hotend]\nM400\nM628 S0\nM629\nM400\nM621 S[initial_no_support_extruder]A\n\n;============switch again==================\n\nM400\n;M73 P99\n\nM141 S[overall_chamber_temperature]\n\n;===== mech mode sweep start =====\n    M1002 gcode_claim_action : 3\n\n    G90\n    G1 Z5 F1200\n    G1 X165 Y160 F20000\n    M400 P200\n\n    M970.3 Q1 A5 K0 O1\n    M974 Q1 S2 P0\n\n    M970.3 Q0 A5 K0 O1\n    M974 Q0 S2 P0\n\n    M970.2 Q2 K0 W38 Z0.01\n    M974 Q2 S2 P0\n\n    M975 S1\n;===== mech mode sweep end =====\n\n;===== wait temperature reaching the reference value =======\n\nM140 S[bed_temperature_initial_layer_single] \nM190 S[bed_temperature_initial_layer_single] \n\n    ;========turn off light and fans =============\n    M960 S1 P0 ; turn off laser\n    M960 S2 P0 ; turn off laser\n    M106 S0 ; turn off fan\n    M106 P2 S0 ; turn off big fan\n    ;==== set ext toodhead cooling fan ==== \n    {if (min_vitrification_temperature <= 50)}\n    M106 P9 S255\n    {endif}\n    ;============set motor current==================\n    M400 S1\n\n;===== wait temperature reaching the reference value =======\n\nM400\n;M73 P99\n\n;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==\n    {if curr_bed_type==\"Textured PEI Plate\"}\n        {if nozzle_diameter[initial_no_support_extruder] == 0.2}\n            G29.1 Z{-0.01} ; for Textured PEI Plate\n        {else}\n            G29.1 Z{-0.02} ; for Textured PEI Plate\n        {endif}\n    {else}\n        {if nozzle_diameter[initial_no_support_extruder] == 0.2}\n            G29.1 Z{0.01} ; for Textured PEI Plate\n        {endif}\n    {endif}\nG150.1\n\nM975 S1 ; turn on mech mode supression\nM983.4 S1 ; turn on deformation compensation \nG29.2 S1 ; turn on pos comp\nG29.7 S1\n\nG90\nG1 Z5 F1200\nG1 Y295 F30000\nG1 Y265 F18000\n\n;===== nozzle load line ===============================\n    G29.2 S1 ; ensure z comp turn on\n    G90\n    M83\n    G1 Z5 F1200\n    G1 X270 Y-0.5 F60000\n    G28.14 R0\n    G29.2 S0\n    G91\n    G1 Z0.8 F1200\n    G90\n    G1 X250 F60000\n    M104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]}\n    \n    ========== record data ==========\n    M1026\n    M1012.8\n    M1012.9\n    G29.9\n    ========== record data ==========\n    \n    M400 P50\n    M500 D1\n    M400 S3\n    M109 S{nozzle_temperature_initial_layer[initial_no_support_extruder]}\n    M83\n{if nozzle_diameter[initial_no_support_extruder] == 0.8}\n    G1 E5 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4053*60}\n{endif}\n{if (filament_type[initial_no_support_extruder] == \"TPU\")}\n    G1 E5 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4053*60}\n{endif}\n    G1 E5 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4053*60}\n    G1 X290 E10 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4053*60}\n    G91\n    G3 Z0.4 I1.217 J0 P1 F60000\n    G90\n    M83\n    G29.2 S1 ; ensure z comp turn on\n;===== noozle load line end ===========================\n\nM400\n;M73 P99\n\nM993 A1 B1 C1 ; nozzle cam detection allowed.\n\n{if (filament_type[initial_no_support_extruder] == \"TPU\")}\nM1015.3 S1;enable tpu clog detect\n{else}\nM1015.3 S0;disable tpu clog detect\n{endif}\n\n{if (filament_type[initial_no_support_extruder] == \"PLA\") ||  (filament_type[initial_no_support_extruder] == \"PETG\")\n ||  (filament_type[initial_no_support_extruder] == \"PLA-CF\")  ||  (filament_type[initial_no_support_extruder] == \"PETG-CF\")}\nM1015.4 S1 K1 H[nozzle_diameter] ;enable E air printing detect\n{else}\nM1015.4 S0 K0 H[nozzle_diameter] ;disable E air printing detect\n{endif}\n\nM620.6 I[initial_no_support_extruder] H[initial_no_support_hotend] W1 ;enable ams air printing detect\nM620 O1\n\nM211 Z1\nG29.99\nM1002 gcode_claim_action : 0\nM400\n
; machine_switch_extruder_time = 5
; machine_unload_filament_time = 15
; master_extruder_id = 2
; max_bridge_length = 0
; max_layer_height = 0.28,0.28
; max_travel_detour_distance = 0
; min_bead_width = 85%
; min_feature_size = 25%
; min_layer_height = 0.08,0.08
; minimum_sparse_infill_area = 15
; mmu_segmented_region_interlocking_depth = 0
; mmu_segmented_region_max_width = 0
; monotonic_travel_into_wall = 45%
; no_slow_down_for_cooling_on_outwalls = 0
; nozzle_diameter = 0.4,0.4
; nozzle_flush_dataset = 1,1
; nozzle_height = 4
; nozzle_temperature = 220
; nozzle_temperature_initial_layer = 220
; nozzle_temperature_range_high = 240
; nozzle_temperature_range_low = 190
; nozzle_type = hardened_steel,hardened_steel
; nozzle_volume = 130,145
; nozzle_volume_type = Standard,Standard
; only_one_wall_first_layer = 0
; ooze_prevention = 0
; other_layers_print_sequence = 0
; other_layers_print_sequence_nums = 0
; outer_wall_acceleration = 5000,5000
; outer_wall_jerk = 9
; outer_wall_line_width = 0.42
; outer_wall_speed = 200,200
; overhang_1_4_speed = 0,0
; overhang_2_4_speed = 50,50
; overhang_3_4_speed = 30,30
; overhang_4_4_speed = 10,10
; overhang_fan_speed = 100
; overhang_fan_threshold = 50%
; overhang_threshold_participating_cooling = 95%
; overhang_totally_speed = 10,10
; override_filament_scarf_seam_setting = 0
; override_process_overhang_speed = 0
; physical_extruder_map = 1,0
; post_process = 
; pre_start_fan_time = 2
; precise_outer_wall = 0
; precise_z_height = 0
; pressure_advance = 0.02
; prime_tower_brim_width = -1
; prime_tower_enable_framework = 0
; prime_tower_extra_rib_length = 0
; prime_tower_fillet_wall = 1
; prime_tower_flat_ironing = 1
; prime_tower_infill_gap = 150%
; prime_tower_lift_height = -1
; prime_tower_lift_speed = 90
; prime_tower_max_speed = 90
; prime_tower_rib_wall = 1
; prime_tower_rib_width = 8
; prime_tower_skip_points = 1
; prime_tower_width = 60
; prime_volume_mode = Default
; print_compatible_printers = "Bambu Lab H2C 0.4 nozzle"
; print_extruder_id = 1,2
; print_extruder_variant = "Direct Drive Standard";"Direct Drive Standard"
; print_flow_ratio = 1
; print_in_clockwise = 0
; print_sequence = by layer
; print_settings_id = 0.20mm Standard @BBL H2C
; printable_area = 0x0,330x0,330x320,0x320
; printable_height = 325
; printer_extruder_id = 1,2
; printer_extruder_variant = "Direct Drive Standard";"Direct Drive Standard"
; printer_model = Bambu Lab H2C
; printer_notes = 
; printer_settings_id = Bambu Lab H2C 0.4 nozzle
; printer_structure = corexy
; printer_technology = FFF
; printer_variant = 0.4
; printing_by_object_gcode = 
; process_notes = 
; raft_contact_distance = 0.1
; raft_expansion = 1.5
; raft_first_layer_density = 90%
; raft_first_layer_expansion = -1
; raft_layers = 0
; reduce_crossing_wall = 0
; reduce_fan_stop_start_freq = 1
; reduce_infill_retraction_mode = Auto
; required_nozzle_HRC = 3
; resolution = 0.012
; retract_before_wipe = 0%,0%
; retract_length_toolchange = 2,2
; retract_lift_above = 0,0
; retract_lift_below = 319,319
; retract_restart_extra = 0,0
; retract_restart_extra_toolchange = 0,0
; retract_when_changing_layer = 1,1
; retraction_distances_when_cut = 14,14
; retraction_distances_when_ec = 10
; retraction_length = 0.8,0.8
; retraction_minimum_travel = 1,1
; retraction_speed = 30,30
; role_base_wipe_speed = 1
; scan_first_layer = 0
; scarf_angle_threshold = 155
; seam_gap = 15%
; seam_placement_away_from_overhangs = 0
; seam_position = aligned
; seam_slope_conditional = 1
; seam_slope_entire_loop = 0
; seam_slope_gap = 0
; seam_slope_inner_walls = 1
; seam_slope_min_length = 10
; seam_slope_start_height = 10%
; seam_slope_steps = 10
; seam_slope_type = none
; silent_mode = 0
; single_extruder_multi_material = 1
; skeleton_infill_density = 15%
; skeleton_infill_line_width = 0.45
; skin_infill_density = 15%
; skin_infill_depth = 2
; skin_infill_line_width = 0.45
; skirt_distance = 2
; skirt_height = 1
; skirt_loops = 0
; skirt_per_object = 1
; slice_closing_radius = 0.049
; slicing_mode = regular
; slow_down_for_layer_cooling = 1
; slow_down_layer_time = 4
; slow_down_min_speed = 20
; slowdown_end_acc = 100000,100000
; slowdown_end_height = 400,400
; slowdown_end_speed = 1000,1000
; slowdown_start_acc = 100000,100000
; slowdown_start_height = 0,0
; slowdown_start_speed = 1000,1000
; small_perimeter_speed = 50%,50%
; small_perimeter_threshold = 0,0
; smooth_coefficient = 4
; smooth_speed_discontinuity_area = 1
; solid_infill_filament = 0
; sparse_infill_acceleration = 100%,100%
; sparse_infill_anchor = 400%
; sparse_infill_anchor_max = 20
; sparse_infill_density = 15%
; sparse_infill_filament = 0
; sparse_infill_lattice_angle_1 = -45
; sparse_infill_lattice_angle_2 = 45
; sparse_infill_line_width = 0.45
; sparse_infill_pattern = zig-zag
; sparse_infill_speed = 350,350
; spiral_mode = 0
; spiral_mode_max_xy_smoothing = 200%
; spiral_mode_smooth = 0
; standby_temperature_delta = -5
; start_end_points = 30x-3,54x245
; supertack_plate_temp = 40
; supertack_plate_temp_initial_layer = 40
; support_air_filtration = 0
; support_angle = 0
; support_base_pattern = default
; support_base_pattern_spacing = 2.5
; support_bottom_interface_spacing = 0.5
; support_bottom_z_distance = 0.2
; support_chamber_temp_control = 1
; support_cooling_filter = 1
; support_critical_regions_only = 0
; support_expansion = 0
; support_fast_purge_mode = 0
; support_filament = 0
; support_interface_bottom_layers = 2
; support_interface_filament = 0
; support_interface_loop_pattern = 0
; support_interface_not_for_body = 1
; support_interface_pattern = auto
; support_interface_spacing = 0.5
; support_interface_speed = 80,80
; support_interface_top_layers = 2
; support_ironing_direction = 0
; support_ironing_flow = 10%
; support_ironing_inset = 0
; support_ironing_pattern = zig-zag
; support_ironing_spacing = 0.15
; support_ironing_speed = 30
; support_line_width = 0.42
; support_object_first_layer_gap = 0.2
; support_object_skip_flush = 0
; support_object_xy_distance = 0.35
; support_on_build_plate_only = 0
; support_remove_small_overhang = 1
; support_speed = 150,150
; support_style = default
; support_threshold_angle = 30
; support_top_z_distance = 0.2
; support_type = normal(auto)
; symmetric_infill_y_axis = 0
; temperature_vitrification = 45
; template_custom_gcode = 
; textured_plate_temp = 55
; textured_plate_temp_initial_layer = 55
; thick_bridges = 0
; thumbnail_size = 50x50
; time_lapse_gcode = ;===== machine: H2C timelapse =====\n;======== date: 20260122 ========\n\n; SKIPPABLE_START\n; SKIPTYPE: timelapse\n\nM1002 judge_flag timelapse_record_flag\nM622 J1\n    {if !spiral_mode}\n        M993 A2 B2 C2\n        M993 A0 B0 C0\n    {endif}\n\n    {if !spiral_mode && !(has_timelapse_safe_pos) }\n        {if most_used_physical_extruder_id!= curr_physical_extruder_id || timelapse_type == 1}\n            M83\n            G1 Z{max_layer_z + 0.4} F1200\n            M400\n        {endif}\n    {endif}\n\n    {if has_timelapse_safe_pos && !spiral_mode}\n        M9711 M{timelapse_type} E{most_used_physical_extruder_id} U{timelapse_pos_x} V{timelapse_pos_y} Z{layer_z + 0.4} S11 C10 O0 T3000\n    {else}\n        {if spiral_mode}\n            M971 S11 C10 O0\n            M1004 S5 P1  ; external shutter\n        {else}\n            M9711 M{timelapse_type} E{most_used_physical_extruder_id} Z{layer_z + 0.4} S11 C10 O0 T3000\n        {endif}\n    {endif}\n\n    {if !spiral_mode && !(has_timelapse_safe_pos) }\n        {if most_used_physical_extruder_id!= curr_physical_extruder_id || timelapse_type == 1}\n            G90\n            G1 Z{max_layer_z + 3.0} F1200\n            G1 Y295 F30000\n            G1 Y265 F18000\n            M83\n        {endif}\n    {endif}\n    \n    {if !spiral_mode}\n        M993 A3 B3 C3\n    {endif}\nM623\n; SKIPPABLE_END\n
; timelapse_type = 0
; top_area_threshold = 200%
; top_color_penetration_layers = 5
; top_one_wall_type = all top
; top_shell_layers = 3
; top_shell_thickness = 1
; top_solid_infill_flow_ratio = 1,1
; top_surface_acceleration = 2000,2000
; top_surface_density = 100%
; top_surface_jerk = 9
; top_surface_line_width = 0.42
; top_surface_pattern = monotonicline
; top_surface_speed = 200,200
; top_z_overrides_xy_distance = 0
; travel_acceleration = 10000,10000
; travel_jerk = 9
; travel_short_distance_acceleration = 250,250
; travel_speed = 1000,1000
; travel_speed_z = 0,0
; tree_support_branch_angle = 45
; tree_support_branch_diameter = 2
; tree_support_branch_diameter_angle = 5
; tree_support_branch_distance = 5
; tree_support_wall_count = -1
; upward_compatible_machine = "Bambu Lab H2S 0.4 nozzle";"Bambu Lab H2D 0.4 nozzle";"Bambu Lab H2D Pro 0.4 nozzle";"Bambu Lab A2L 0.4 nozzle"
; use_firmware_retraction = 0
; use_relative_e_distances = 1
; vertical_shell_speed = 80%,80%
; volumetric_speed_coefficients = "0 0 0 0 0 0"
; wall_distribution_count = 1
; wall_filament = 0
; wall_generator = classic
; wall_loops = 2
; wall_sequence = inner wall/outer wall
; wall_transition_angle = 10
; wall_transition_filter_deviation = 25%
; wall_transition_length = 100%
; wipe = 1,1
; wipe_distance = 2,2
; wipe_speed = 80%
; wipe_tower_no_sparse_layers = 0
; wipe_tower_rotation_angle = 0
; wipe_tower_x = 15
; wipe_tower_y = 220
; wrapping_detection_gcode = ;===== machine: H2C =========================\n;===== date: 20251104 =====================\n\n{if !spiral_mode}\n    {if layer_num == 3 || layer_num == 10 || layer_num == 19}\n        M993 A2 B2 C2 ; nozzle cam detection allow status save.\n        M993 A0 B0 C0 ; nozzle cam detection not allowed.\n\n        M400 P100\n\n        G39\n\n        G90\n        G1 Y295 F30000\n        G1 Y265 F18000\n        \n        M993 A3 B3 C3 ; nozzle cam detection allow status restore.\n    {endif}\n{endif}\n
; wrapping_detection_layers = 20
; wrapping_exclude_area = 145x310,251x310,251x326,145x326
; xy_contour_compensation = 0
; xy_hole_compensation = 0
; z_direction_outwall_speed_continuous = 1
; z_hop = 0.4,0.4
; z_hop_types = Auto Lift,Auto Lift
; CONFIG_BLOCK_END

; EXECUTABLE_BLOCK_START
M73 P0 R14
M201 X20000 Y20000 Z500 E5000
M203 X1000 Y1000 Z30 E50
M204 P20000 R5000 T20000
M205 X9.00 Y9.00 Z3.00 E2.50
M106 S0
M106 P2 S0
; FEATURE: Custom
;===== machine: H2C =========================
;===== date: 20260422 =====================

;M1002 set_flag extrude_cali_flag=1
;M1002 set_flag g29_before_print_flag=1
;M1002 set_flag auto_cali_toolhead_offset_flag=1
;M1002 set_flag build_plate_detect_flag=1

M993 A0 B0 C0 ; nozzle cam detection not allowed.

M400
;M73 P99

M960 S10 P1 ; ext fan led

;=====printer start sound ===================
M17
M400 S1
M1006 S1
M1006 A53 B9 L99 C53 D9 M99 E53 F9 N99 
M1006 A56 B9 L99 C56 D9 M99 E56 F9 N99 
M1006 A61 B9 L99 C61 D9 M99 E61 F9 N99 
M1006 A53 B9 L99 C53 D9 M99 E53 F9 N99 
M1006 A56 B9 L99 C56 D9 M99 E56 F9 N99 
M1006 A61 B18 L99 C61 D18 M99 E61 F18 N99 
M1006 W
;=====printer start sound ===================

;===== reset machine status =================
M204 S10000
M630 S0 P0

G90
M17 D ; reset motor current to default
M960 S5 P1 ; turn on logo lamp
G90
M1002 set_gcode_claim_speed_level 5 ;Reset speed level
M220 S100 ;Reset Feedrate
M221 S100 ;Reset Flowrate
M73.2   R1.0 ;Reset left time magnitude
G29.1 Z0 ; clear z-trim value first
M983.1 M1 
M901 D4
M481 S0 ; turn off cutter pos comp
G28.140 D0; reset pre-extrude z pos
;===== reset machine status =================

M620 M ;enable remap
M620 N ;enable hotend remap
M620 T0 ;print tmpr
M620 T1 ;sn -> pos
M620 T2 ;filament_id

;===== start to heat heatbed & hotend==========

    M104 O-80 A
    M140 D55

;===== start to heat heatbead & hotend==========

;===== avoid end stop =================
G91
G380 S2 Z42 F1200
G380 S2 Z-12 F1200
G90
;===== avoid end stop =================

;==== set airduct mode ==== 


    M145 P0 ; set airduct mode to cooling mode for cooling
    M106 P2 S178 ; turn on auxiliary fan for cooling
    M106 P3 S127 ; turn on chamber fan for cooling

    M1002 gcode_claim_action : 29
    M191 S0 ; wait for chamber temp
    M106 P2 S0 ; turn off auxiliary fan
    
        
            M142 P1 R30 S40 T45 U0.3 V0.5 W0.8 O45; set PLA/TPU ND0.4 chamber autocooling
        
    

M145.2 P0 F1


;==== set airduct mode ==== 


;====== cog noise reduction=================
M982.2 S1 ; turn on cog noise reduction

;===== first homing start =====
M1002 gcode_claim_action : 13

M640 S
M640.1 R
M641
G28 X T300
T1000

G150.3
M972 S24 P0 T2000 ; live-view camera foolproof
M972 S46 P0 T5000 ; vortek anti-collision
M640.1 S
M640.4

M640 S
M640.8 T A0 H-1
M640.7 L
M641




    M620.14 X95.5 Y336



G150.1 F18000 ; wipe mouth to avoid filament stick to heatbed
G150.3 F18000
M400 P200

M1002 gcode_claim_action : 74 ; Heatbed surface foreign object detection
M104 S0

M972 S26 P0 C0

M972 S35 P0 C0

M972 S41 P0 T5000 ; trash can anti-collision

M1009 Q1 L1
G91
G380 S2 Z30 F1200 ; lower heatbed to move toolhead
G90
G1 X175 Y160 F30000
G28 Z P0 T250
M1009 Q1 L0


;===== first homing end =====

;===== detection start =====
    
M1002 judge_flag build_plate_detect_flag
M104 S0
M622 S1
    ;M1002 gcode_claim_action : 11 ; Indentifying build plate type
    M972 S19 P0 C0    ; heatbed presence detection
    M972 S31 P0 T5000 ; toolhead camera dirty detection
    ;M1002 gcode_claim_action : 73 ; Build plate alignment detection
    M972 S34 P0 T5000 ; heatbed plate offset detection
M623

M1002 gcode_claim_action : 72 ; Hotend Type Detection
T1001
M972 S14 P0 T5000 ; nozzle type detection

M104 S220 T0 ; rise temp in advance

G151 P0 M ; plug the heat nozzle



;===== detection end =====

M400
;M73 P99

;===== prepare print temperature and material ==========
M400
M211 X0 Y0 Z0 ;turn off soft endstop
M975 S1 ; turn on input shaping

G29.2 S0 ; avoid invalid abl data


M620.10 A0 F498.898 H0.4 T240 P220 S1
M620.10 A1 F498.898 H0.4 T240 P220 S1


M620.11 P1 I0 B-1 E0


M620.11 K1 I0 B-1 R10 F623.623


M628 S1


    M620.11 S1 L0 I0 B-1 R10 D8 E-14 F623.623


M629

M620 S0A H-1 ; switch material if AMS exist
M1002 gcode_claim_action : 4
M1002 set_filament_type:UNKNOWN
M400
T0 H-1
M400
M628 S0
M629
M400
M1002 set_filament_type:PLA
M621 S0A

M104 S220
M400
M106 P1 S0

G91
G1 Y-16 F60000
G90

G29.2 S1
;===== prepare print temperature and material ==========


M400
;M73 P99

;===== xy ofst cali start =====

M1002 judge_flag auto_cali_toolhead_offset_flag

M622 J2
    M1002 gcode_claim_action : 54
    M190 D55
    
    M1002 gcode_claim_action : 39
    M620 D-1
    G383.3 U140 L0
M623

M622 J1
    M1002 gcode_claim_action : 54
    M190 D55

    M1002 gcode_claim_action : 39
    M620 D-1
    G383 O2 U140 L0
M623

;===== xy ofst cali end =====

;===== start to heat heatbed & hotend==========

    M1002 set_filament_type:PLA
    G150.3
    M104 S220
    M140 S55

    ;===== set chamber temperature ==========
    
    ;===== set chamber temperature ==========

;===== start to heat heatbead & hotend==========



M400
;M73 P99

;===== auto extrude cali start =========================
M975 S1
M1002 judge_flag extrude_cali_flag

M622 J0
    M983.3 F10.4167 A0.4 ; cali dynamic extrusion compensation
M623

M622 J1
    M1002 set_filament_type:PLA
    M1002 gcode_claim_action : 8

    M109 S220

    G90
    M83
    M983.3 F10.4167 A0.4 ; cali dynamic extrusion compensation

    M400
    M106 P1 S255
    M400 S5
    M106 P1 S0
    G150.3
M623

M622 J2
    M1002 set_filament_type:PLA
    M1002 gcode_claim_action : 8

    M109 S220

    G90
    M83
    M983.3 F10.4167 A0.4 ; cali dynamic extrusion compensation

    M400
    M106 P1 S255
    M400 S5
    M106 P1 S0
    G150.3
M623

;===== auto extrude cali end =========================


    G150.3
    M106 P1 S0
    M400 S2
    M109 S220 ; wait tmpr to extrude
    M83
    
        G1 E45 F623.623
    
M73 P1 R14
    G1 E-3 F1800
    M400 P500
    G150.2
    G150.1


G91
M73 P3 R14
G1 Y-16 F12000 ; move away from the trash bin
G90

M400
;M73 P99

;===== wipe right nozzle start =====

M1002 gcode_claim_action : 14
    G150 T220
    
M106 S255 ; turn on fan to cool the nozzle

;===== wipe left nozzle end =====

M400
;M73 P99

M1002 judge_flag auto_cali_toolhead_offset_flag
M622 J0
    G91
    G1 Z5 F1200
    G90
    M1012.7
    G383.7 U140 J0
M623



M400
;M73 P99

;===== bed leveling ==================================

M1002 judge_flag g29_before_print_flag

M190 S55; ensure bed temp
M109 S140 A
M106 S0 ; turn off fan , too noisy

G91
G1 Z10 F1200

M640 S
M83
M73 P33 R9
G1 E-3 F1500
M640.7 U
M640.7 L
M640.2 R1
M641

G90
G1 X175 Y160 F30000

M622 J1
    M1002 gcode_claim_action : 1
    G29.20 A3
    G29 A1 O X160 Y149.18 I34.451 J21.6394 R 
    M400
M623
    
M622 J2
    M1002 gcode_claim_action : 1
    
        G29.20 A4
        G29 A2 O X160 Y149.18 I34.451 J21.6394 R
    
    M400
M623

M622 J0
    G28 R
M623

;===== bed leveling end ================================

G39.1 ; cali nozzle wrapped detection pos

G90
G1 Z5 F1200
G1 X270 Y-0.5 F60000
G28.140 S0 ; cali pre-extrude z pos

;============switch again==================
M211 X0 Y0 Z0 ;turn off soft endstop
G91
G1 Z6 F1200
G90
M1002 set_filament_type:PLA
M620 S0A H-1
M400
T0 H-1
M400
M628 S0
M629
M400
M621 S0A

;============switch again==================

M400
;M73 P99

M141 S0

;===== mech mode sweep start =====
    M1002 gcode_claim_action : 3

    G90
    G1 Z5 F1200
    G1 X165 Y160 F20000
    M400 P200

    M970.3 Q1 A5 K0 O1
    M974 Q1 S2 P0

    M970.3 Q0 A5 K0 O1
    M974 Q0 S2 P0

    M970.2 Q2 K0 W38 Z0.01
    M974 Q2 S2 P0

    M975 S1
;===== mech mode sweep end =====

;===== wait temperature reaching the reference value =======

M140 S55 
M190 S55 

    ;========turn off light and fans =============
    M960 S1 P0 ; turn off laser
    M960 S2 P0 ; turn off laser
    M106 S0 ; turn off fan
    M106 P2 S0 ; turn off big fan
    ;==== set ext toodhead cooling fan ==== 
    
    M106 P9 S255
    
    ;============set motor current==================
    M400 S1

;===== wait temperature reaching the reference value =======

M400
;M73 P99

;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==
    
        
            G29.1 Z-0.02 ; for Textured PEI Plate
        
    
G150.1

M975 S1 ; turn on mech mode supression
M983.4 S1 ; turn on deformation compensation 
G29.2 S1 ; turn on pos comp
G29.7 S1

G90
G1 Z5 F1200
G1 Y295 F30000
G1 Y265 F18000

;===== nozzle load line ===============================
    G29.2 S1 ; ensure z comp turn on
    G90
    M83
    G1 Z5 F1200
    G1 X270 Y-0.5 F60000
    G28.14 R0
    G29.2 S0
    G91
M73 P34 R9
    G1 Z0.8 F1200
    G90
    G1 X250 F60000
    M104 S220
    
    ========== record data ==========
    M1026
    M1012.8
    M1012.9
    G29.9
    ========== record data ==========
    
    M400 P50
    M500 D1
    M400 S3
    M109 S220
    M83


    G1 E5 F623.623
    G1 X290 E10 F623.623
    G91
    G3 Z0.4 I1.217 J0 P1 F60000
    G90
    M83
    G29.2 S1 ; ensure z comp turn on
;===== noozle load line end ===========================

M400
;M73 P99

M993 A1 B1 C1 ; nozzle cam detection allowed.


M1015.3 S0;disable tpu clog detect



M1015.4 S1 K1 H0.4 ;enable E air printing detect


M620.6 I0 H-1 W1 ;enable ams air printing detect
M620 O1

M211 Z1
G29.99
M1002 gcode_claim_action : 0
M400
; MACHINE_START_GCODE_END
; filament start gcode
;VT0 H-1
G90
G21
M83 ; use relative distances for extrusion
M981 S1 P20000 ;open spaghetti detector
; CHANGE_LAYER
; Z_HEIGHT: 0.2
; LAYER_HEIGHT: 0.2
G1 E-.4 F1800
; layer num/total_layer_count: 1/133
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
M106 P2 S0
; OBJECT_ID: 15
G1 X164.843 Y149.636 F60000
M204 S6000
G1 Z.4
G1 Z.2
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.5
M73 P35 R9
G1 F3000
M204 S500
G1 X164.843 Y153.139 E.13179
G1 X165.351 Y153.139 E.01911
G1 X165.351 Y149.842 E.12405
G1 X165.859 Y149.842 E.01911
G1 X165.859 Y153.139 E.12405
G1 X166.366 Y153.139 E.01911
G1 X166.366 Y149.842 E.12405
G1 X166.874 Y149.842 E.01911
G1 X166.874 Y153.139 E.12405
G1 X167.382 Y153.139 E.01911
G1 X167.382 Y149.842 E.12405
G1 X167.89 Y149.842 E.01911
G1 X167.89 Y153.139 E.12405
G1 X168.357 Y153.139 E.01757
G1 X168.398 Y153.18 E.00218
G1 X168.398 Y149.842 E.1256
G1 X168.906 Y149.842 E.01911
G1 X168.906 Y170.158 E.76444
G1 X169.414 Y170.158 E.01911
G1 X169.414 Y149.842 E.76444
G1 X169.921 Y149.842 E.01911
G1 X169.921 Y170.158 E.76444
G1 X170.429 Y170.158 E.01911
G1 X170.429 Y149.842 E.76444
G1 X170.937 Y149.842 E.01911
G1 X170.937 Y170.158 E.76444
G1 X171.445 Y170.158 E.01911
G1 X171.445 Y149.842 E.76444
G1 X171.953 Y149.842 E.01911
G1 X171.953 Y170.158 E.76444
G1 X172.461 Y170.158 E.01911
G1 X172.461 Y149.842 E.76444
G1 X172.969 Y149.842 E.01911
G1 X172.969 Y170.158 E.76444
G1 X173.476 Y170.158 E.01911
G1 X173.476 Y149.842 E.76444
G1 X173.984 Y149.842 E.01911
G1 X173.984 Y170.158 E.76444
G1 X174.492 Y170.158 E.01911
G1 X174.492 Y149.842 E.76444
G1 X175 Y149.842 E.01911
G1 X175 Y170.158 E.76444
G1 X175.508 Y170.158 E.01911
G1 X175.508 Y149.842 E.76444
G1 X176.016 Y149.842 E.01911
G1 X176.016 Y170.158 E.76444
G1 X176.524 Y170.158 E.01911
M73 P36 R9
G1 X176.524 Y149.842 E.76444
G1 X177.031 Y149.842 E.01911
G1 X177.031 Y170.158 E.76444
G1 X177.539 Y170.158 E.01911
G1 X177.539 Y149.842 E.76444
G1 X178.047 Y149.842 E.01911
G1 X178.047 Y170.158 E.76444
G1 X178.555 Y170.158 E.01911
G1 X178.555 Y149.842 E.76444
G1 X179.063 Y149.842 E.01911
G1 X179.063 Y170.158 E.76444
G1 X179.571 Y170.158 E.01911
G1 X179.571 Y149.842 E.76444
G1 X180.079 Y149.842 E.01911
G1 X180.079 Y170.158 E.76444
G1 X180.586 Y170.158 E.01911
G1 X180.586 Y149.842 E.76444
G1 X181.094 Y149.842 E.01911
G1 X181.094 Y170.158 E.76444
G1 X181.602 Y170.158 E.01911
G1 X181.602 Y149.842 E.76444
G1 X182.11 Y149.842 E.01911
G1 X182.11 Y170.158 E.76444
G1 X182.618 Y170.158 E.01911
G1 X182.618 Y149.842 E.76444
G1 X183.126 Y149.842 E.01911
G1 X183.126 Y170.158 E.76444
G1 X183.634 Y170.158 E.01911
G1 X183.634 Y149.842 E.76444
G1 X184.141 Y149.842 E.01911
G1 X184.141 Y170.158 E.76444
G1 X184.649 Y170.158 E.01911
G1 X184.649 Y149.842 E.76444
G1 X185.157 Y149.842 E.01911
G1 X185.157 Y170.158 E.76444
G1 X185.665 Y170.158 E.01911
M73 P37 R9
G1 X185.665 Y149.842 E.76444
G1 X186.173 Y149.842 E.01911
G1 X186.173 Y170.158 E.76444
G1 X186.681 Y170.158 E.01911
G1 X186.681 Y149.842 E.76444
G1 X187.189 Y149.842 E.01911
G1 X187.189 Y170.158 E.76444
G1 X187.696 Y170.158 E.01911
G1 X187.696 Y149.842 E.76444
G1 X188.204 Y149.842 E.01911
G1 X188.204 Y170.158 E.76444
G1 X188.712 Y170.158 E.01911
G1 X188.712 Y149.842 E.76444
G1 X189.22 Y149.842 E.01911
G1 X189.22 Y170.158 E.76444
G1 X189.728 Y170.158 E.01911
G1 X189.728 Y149.842 E.76444
G1 X190.236 Y149.842 E.01911
G1 X190.236 Y170.158 E.76444
G1 X190.744 Y170.158 E.01911
G1 X190.744 Y149.842 E.76444
G1 X191.252 Y149.842 E.01911
G1 X191.252 Y170.158 E.76444
G1 X191.759 Y170.158 E.01911
G1 X191.759 Y149.842 E.76444
G1 X192.267 Y149.842 E.01911
G1 X192.267 Y170.158 E.76444
G1 X192.775 Y170.158 E.01911
G1 X192.775 Y149.842 E.76444
G1 X193.283 Y149.842 E.01911
G1 X193.283 Y170.364 E.77218
M204 S6000
G1 X194.201 Y170.501 F60000
G1 F3000
M204 S500
G1 X194.201 Y149.43 E.79282
M73 P38 R9
G1 X164.43 Y149.43 E1.12016
G1 X164.43 Y153.55 E.15501
G1 X168.186 Y153.55 E.14133
G1 X168.45 Y153.814 E.01403
G1 X168.45 Y166.186 E.46554
G1 X168.186 Y166.45 E.01403
G1 X164.43 Y166.45 E.14133
G1 X164.43 Y170.57 E.15501
G1 X194.201 Y170.57 E1.12016
M204 S6000
G1 X168.398 Y170.364 F60000
G1 F3000
M204 S500
G1 X168.398 Y166.82 E.13334
G1 X168.357 Y166.861 E.00218
G1 X167.89 Y166.861 E.01757
G1 X167.89 Y170.158 E.12406
G1 X167.382 Y170.158 E.01911
G1 X167.382 Y166.861 E.12406
G1 X166.874 Y166.861 E.01911
G1 X166.874 Y170.158 E.12406
G1 X166.366 Y170.158 E.01911
G1 X166.366 Y166.861 E.12406
G1 X165.859 Y166.861 E.01911
G1 X165.859 Y170.158 E.12406
G1 X165.351 Y170.158 E.01911
G1 X165.351 Y166.861 E.12406
G1 X164.843 Y166.861 E.01911
G1 X164.843 Y170.364 E.13179
; WIPE_START
G1 X164.843 Y169.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.069 J.582 P1  F60000
G1 X167.143 Y165.143 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
M73 P38 R8
G1 F3000
M204 S500
G1 X160.857 Y165.143 E.23651
G1 X160.857 Y154.857 E.38702
G1 X167.143 Y154.857 E.23651
G1 X167.143 Y165.083 E.38476
M204 S6000
G1 X167.6 Y165.6 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X160.4 Y165.6 E.27091
G1 X160.4 Y154.4 E.42141
G1 X167.6 Y154.4 E.27091
G1 X167.6 Y165.54 E.41916
; WIPE_START
G1 X166.6 Y165.548 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.215 J-.068 P1  F60000
G1 X166.01 Y155.04 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51231
G1 F6300
M204 S500
G1 X166.754 Y155.784 E.04068
G1 X166.754 Y156.448 E.02565
G1 X165.552 Y155.246 E.06571
G1 X164.888 Y155.246 E.02565
G1 X166.754 Y157.112 E.10199
G1 X166.754 Y157.776 E.02565
G1 X164.224 Y155.246 E.13826
G1 X163.56 Y155.246 E.02565
G1 X166.754 Y158.44 E.17453
G1 X166.754 Y159.103 E.02565
G1 X162.897 Y155.246 E.21081
G1 X162.233 Y155.246 E.02565
G1 X166.754 Y159.767 E.24708
G1 X166.754 Y160.431 E.02565
G1 X161.569 Y155.246 E.28336
G1 X161.246 Y155.246 E.0125
G1 X161.246 Y155.586 E.01315
G1 X166.754 Y161.095 E.30103
G1 X166.754 Y161.759 E.02565
G1 X161.246 Y156.25 E.30103
G1 X161.246 Y156.914 E.02565
G1 X166.754 Y162.422 E.30103
M73 P39 R8
G1 X166.754 Y163.086 E.02565
G1 X161.246 Y157.577 E.30103
G1 X161.246 Y158.241 E.02565
G1 X166.754 Y163.75 E.30103
G1 X166.754 Y164.414 E.02565
G1 X161.246 Y158.905 E.30103
G1 X161.246 Y159.569 E.02565
G1 X166.431 Y164.754 E.28336
G1 X165.767 Y164.754 E.02565
G1 X161.246 Y160.233 E.24709
G1 X161.246 Y160.897 E.02565
G1 X165.103 Y164.754 E.21081
G1 X164.44 Y164.754 E.02565
G1 X161.246 Y161.56 E.17454
G1 X161.246 Y162.224 E.02565
G1 X163.776 Y164.754 E.13826
G1 X163.112 Y164.754 E.02565
G1 X161.246 Y162.888 E.10199
G1 X161.246 Y163.552 E.02565
G1 X162.448 Y164.754 E.06572
G1 X161.784 Y164.754 E.02565
G1 X161.04 Y164.01 E.04068
; WIPE_START
G1 X161.747 Y164.717 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z0.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 2/133
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
M106 S201.45
M106 P2 S191
; open powerlost recovery
M1003 S1
; OBJECT_ID: 15
M204 S10000
G1 X167.398 Y165.398 F60000
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3810
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3810
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I1.007 J-.683 P1  F60000
G1 X166.449 Y165.234 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.43098
G1 F3810
M204 S8000
G1 X167.065 Y164.618 E.02782
G1 X167.065 Y164.07 E.01753
G1 X166.07 Y165.065 E.04495
G1 X165.521 Y165.065 E.01753
G1 X167.065 Y163.521 E.06974
G1 X167.065 Y162.972 E.01753
G1 X164.972 Y165.065 E.09454
G1 X164.423 Y165.065 E.01753
G1 X167.065 Y162.423 E.11933
G1 X167.065 Y161.874 E.01753
G1 X163.874 Y165.065 E.14412
G1 X163.326 Y165.065 E.01753
G1 X167.065 Y161.326 E.16892
G1 X167.065 Y160.777 E.01753
G1 X162.777 Y165.065 E.19371
G1 X162.228 Y165.065 E.01753
G1 X167.065 Y160.228 E.2185
G1 X167.065 Y159.679 E.01753
G1 X161.679 Y165.065 E.24329
G1 X161.13 Y165.065 E.01753
G1 X167.065 Y159.13 E.26809
G1 X167.065 Y158.582 E.01753
G1 X160.935 Y164.711 E.2769
G1 X160.935 Y164.162 E.01753
G1 X167.065 Y158.033 E.2769
G1 X167.065 Y157.484 E.01753
G1 X160.935 Y163.613 E.2769
G1 X160.935 Y163.065 E.01753
G1 X167.065 Y156.935 E.2769
G1 X167.065 Y156.386 E.01753
G1 X160.935 Y162.516 E.2769
G1 X160.935 Y161.967 E.01753
G1 X167.065 Y155.838 E.2769
G1 X167.065 Y155.289 E.01753
G1 X160.935 Y161.418 E.2769
G1 X160.935 Y160.869 E.01753
G1 X166.869 Y154.935 E.26808
G1 X166.321 Y154.935 E.01753
G1 X160.935 Y160.321 E.24329
G1 X160.935 Y159.772 E.01753
G1 X165.772 Y154.935 E.2185
G1 X165.223 Y154.935 E.01753
G1 X160.935 Y159.223 E.1937
G1 X160.935 Y158.674 E.01753
G1 X164.674 Y154.935 E.16891
G1 X164.125 Y154.935 E.01753
G1 X160.935 Y158.125 E.14412
G1 X160.935 Y157.577 E.01753
G1 X163.577 Y154.935 E.11932
G1 X163.028 Y154.935 E.01753
G1 X160.935 Y157.028 E.09453
G1 X160.935 Y156.479 E.01753
G1 X162.479 Y154.935 E.06974
G1 X161.93 Y154.935 E.01753
G1 X160.935 Y155.93 E.04495
G1 X160.935 Y155.381 E.01753
G1 X161.551 Y154.766 E.02782
; WIPE_START
G1 F15000
G1 X160.935 Y155.381 E-.33092
G1 X160.935 Y155.511 E-.04908
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z0.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.477551
; LAYER_HEIGHT: 0.077551
; layer num/total_layer_count: 3/133
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z.478
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F6932
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.878 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z.878
G1 Z.478
G1 E.4 F1800
G1 F6932
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
M73 P40 R8
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.878 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z0.877551 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.122449
; layer num/total_layer_count: 4/133
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F6932
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I.255 J-1.19 P1  F60000
G1 X160.766 Y164.449 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.43098
G1 F6932
M204 S8000
G1 X161.381 Y165.065 E.02782
G1 X161.93 Y165.065 E.01753
G1 X160.935 Y164.07 E.04495
G1 X160.935 Y163.521 E.01753
G1 X162.479 Y165.065 E.06974
G1 X163.028 Y165.065 E.01753
G1 X160.935 Y162.972 E.09453
G1 X160.935 Y162.423 E.01753
G1 X163.577 Y165.065 E.11932
G1 X164.125 Y165.065 E.01753
G1 X160.935 Y161.875 E.14412
G1 X160.935 Y161.326 E.01753
G1 X164.674 Y165.065 E.16891
G1 X165.223 Y165.065 E.01753
G1 X160.935 Y160.777 E.1937
G1 X160.935 Y160.228 E.01753
G1 X165.772 Y165.065 E.2185
G1 X166.321 Y165.065 E.01753
G1 X160.935 Y159.679 E.24329
G1 X160.935 Y159.131 E.01753
G1 X166.869 Y165.065 E.26808
G1 X167.065 Y165.065 E.00624
G1 X167.065 Y164.711 E.01129
G1 X160.935 Y158.582 E.2769
G1 X160.935 Y158.033 E.01753
G1 X167.065 Y164.162 E.2769
G1 X167.065 Y163.614 E.01753
G1 X160.935 Y157.484 E.2769
G1 X160.935 Y156.935 E.01753
G1 X167.065 Y163.065 E.2769
G1 X167.065 Y162.516 E.01753
G1 X160.935 Y156.387 E.2769
G1 X160.935 Y155.838 E.01753
G1 X167.065 Y161.967 E.2769
G1 X167.065 Y161.418 E.01753
G1 X160.935 Y155.289 E.2769
G1 X160.935 Y154.935 E.0113
G1 X161.13 Y154.935 E.00623
G1 X167.065 Y160.87 E.26809
G1 X167.065 Y160.321 E.01753
G1 X161.679 Y154.935 E.24329
G1 X162.228 Y154.935 E.01753
G1 X167.065 Y159.772 E.2185
G1 X167.065 Y159.223 E.01753
G1 X162.777 Y154.935 E.19371
G1 X163.326 Y154.935 E.01753
G1 X167.065 Y158.674 E.16892
G1 X167.065 Y158.126 E.01753
G1 X163.874 Y154.935 E.14412
G1 X164.423 Y154.935 E.01753
G1 X167.065 Y157.577 E.11933
G1 X167.065 Y157.028 E.01753
G1 X164.972 Y154.935 E.09454
G1 X165.521 Y154.935 E.01753
G1 X167.065 Y156.479 E.06974
G1 X167.065 Y155.93 E.01753
G1 X166.07 Y154.935 E.04495
G1 X166.618 Y154.935 E.01753
G1 X167.234 Y155.551 E.02782
; WIPE_START
G1 F15000
G1 X166.618 Y154.935 E-.33098
G1 X166.489 Y154.935 E-.04902
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z1 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.755102
; LAYER_HEIGHT: 0.155102
; layer num/total_layer_count: 5/133
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z.755
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.155 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z1.155
G1 Z.755
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.155 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z1.1551 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.044898
; layer num/total_layer_count: 6/133
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P41 R8
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z1.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 7/133
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z1.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.03265
; LAYER_HEIGHT: 0.0326531
; layer num/total_layer_count: 8/133
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z1.033
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.433 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z1.433
G1 Z1.033
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
M73 P42 R8
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.433 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z1.43265 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.167347
; layer num/total_layer_count: 9/133
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z1.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.3102
; LAYER_HEIGHT: 0.110204
; layer num/total_layer_count: 10/133
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z1.31
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.71 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z1.71
G1 Z1.31
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.71 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z1.7102 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.0897959
; layer num/total_layer_count: 11/133
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P43 R8
G3 Z1.8 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z1.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.58776
; LAYER_HEIGHT: 0.187755
; layer num/total_layer_count: 12/133
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z1.588
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.988 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z1.988
G1 Z1.588
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.988 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z1.98776 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.0122449
; layer num/total_layer_count: 13/133
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 14/133
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
M73 P44 R8
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z2.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.86531
; LAYER_HEIGHT: 0.0653062
; layer num/total_layer_count: 15/133
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z1.865
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.265 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z2.265
G1 Z1.865
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.265 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z2.26531 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.134694
; layer num/total_layer_count: 16/133
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z2.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.14286
; LAYER_HEIGHT: 0.142857
; layer num/total_layer_count: 17/133
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z2.143
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P45 R8
G3 Z2.543 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z2.543
G1 Z2.143
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.543 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z2.54286 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.057143
; layer num/total_layer_count: 18/133
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
M73 P45 R7
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z2.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 19/133
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z2.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
M73 P46 R7
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z2.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.42041
; LAYER_HEIGHT: 0.0204082
; layer num/total_layer_count: 20/133
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z2.42
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.82 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z2.82
G1 Z2.42
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.82 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z2.82041 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.179592
; layer num/total_layer_count: 21/133
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z3 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.69796
; LAYER_HEIGHT: 0.0979593
; layer num/total_layer_count: 22/133
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z2.698
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.098 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z3.098
G1 Z2.698
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
M73 P47 R7
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.098 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z3.09796 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.102041
; layer num/total_layer_count: 23/133
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z2.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z3.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.97551
; LAYER_HEIGHT: 0.17551
; layer num/total_layer_count: 24/133
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z2.976
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.376 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z3.376
G1 Z2.976
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.376 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z3.37551 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.0244899
; layer num/total_layer_count: 25/133
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P48 R7
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z3.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 26/133
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z3.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z3.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.25306
; LAYER_HEIGHT: 0.0530612
; layer num/total_layer_count: 27/133
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z3.253
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.653 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z3.653
G1 Z3.253
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.653 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z3.65306 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.146939
; layer num/total_layer_count: 28/133
; update layer progress
M73 L28
M991 S0 P27 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
M73 P49 R7
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z3.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.53061
; LAYER_HEIGHT: 0.130612
; layer num/total_layer_count: 29/133
; update layer progress
M73 L29
M991 S0 P28 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z3.531
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.931 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z3.931
G1 Z3.531
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.931 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z3.93061 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.0693877
; layer num/total_layer_count: 30/133
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z3.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 31/133
; update layer progress
M73 L31
M991 S0 P30 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
M73 P50 R7
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z4.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.80816
; LAYER_HEIGHT: 0.00816321
; layer num/total_layer_count: 32/133
; update layer progress
M73 L32
M991 S0 P31 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z3.808
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.208 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z4.208
G1 Z3.808
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.208 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z4.20816 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.191837
; layer num/total_layer_count: 33/133
; update layer progress
M73 L33
M991 S0 P32 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
M73 P51 R7
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z4.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.08571
; LAYER_HEIGHT: 0.0857143
; layer num/total_layer_count: 34/133
; update layer progress
M73 L34
M991 S0 P33 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z4.086
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.486 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z4.486
G1 Z4.086
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.486 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z4.48571 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.114285
; layer num/total_layer_count: 35/133
; update layer progress
M73 L35
M991 S0 P34 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z4.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.36327
; LAYER_HEIGHT: 0.163266
; layer num/total_layer_count: 36/133
; update layer progress
M73 L36
M991 S0 P35 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z4.363
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.763 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z4.763
G1 Z4.363
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
M73 P52 R7
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.763 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z4.76327 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.0367346
; layer num/total_layer_count: 37/133
; update layer progress
M73 L37
M991 S0 P36 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z4.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
M73 P52 R6
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z4.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 38/133
; update layer progress
M73 L38
M991 S0 P37 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z5 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.64082
; LAYER_HEIGHT: 0.0408163
; layer num/total_layer_count: 39/133
; update layer progress
M73 L39
M991 S0 P38 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z4.641
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.041 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z5.041
G1 Z4.641
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
M73 P53 R6
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.041 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z5.04082 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.159184
; layer num/total_layer_count: 40/133
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z4.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z5.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.91837
; LAYER_HEIGHT: 0.118367
; layer num/total_layer_count: 41/133
; update layer progress
M73 L41
M991 S0 P40 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z4.918
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.318 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z5.318
G1 Z4.918
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.318 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z5.31837 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.0816326
; layer num/total_layer_count: 42/133
; update layer progress
M73 L42
M991 S0 P41 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
M73 P54 R6
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z5.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.19592
; LAYER_HEIGHT: 0.195919
; layer num/total_layer_count: 43/133
; update layer progress
M73 L43
M991 S0 P42 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z5.196
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.596 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z5.596
G1 Z5.196
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.596 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z5.59592 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.00408125
; layer num/total_layer_count: 44/133
; update layer progress
M73 L44
M991 S0 P43 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z5.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z5.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 45/133
; update layer progress
M73 L45
M991 S0 P44 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
M73 P55 R6
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z5.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.47347
; LAYER_HEIGHT: 0.0734692
; layer num/total_layer_count: 46/133
; update layer progress
M73 L46
M991 S0 P45 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z5.473
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.873 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z5.873
G1 Z5.473
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.873 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z5.87347 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.126531
; layer num/total_layer_count: 47/133
; update layer progress
M73 L47
M991 S0 P46 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z5.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P56 R6
G3 Z6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.75102
; LAYER_HEIGHT: 0.151021
; layer num/total_layer_count: 48/133
; update layer progress
M73 L48
M991 S0 P47 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z5.751
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.151 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z6.151
G1 Z5.751
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.151 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z6.15102 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.0489798
; layer num/total_layer_count: 49/133
; update layer progress
M73 L49
M991 S0 P48 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z6.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 50/133
; update layer progress
M73 L50
M991 S0 P49 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z6.4
M73 P57 R6
G1 Z6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z6.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.02857
; LAYER_HEIGHT: 0.0285716
; layer num/total_layer_count: 51/133
; update layer progress
M73 L51
M991 S0 P50 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z6.029
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.429 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z6.429
G1 Z6.029
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.429 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z6.42857 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.171428
; layer num/total_layer_count: 52/133
; update layer progress
M73 L52
M991 S0 P51 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z6.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.30612
; LAYER_HEIGHT: 0.106122
; layer num/total_layer_count: 53/133
; update layer progress
M73 L53
M991 S0 P52 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z6.306
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.706 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z6.706
G1 Z6.306
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
M73 P58 R6
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.706 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z6.70612 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.0938778
; layer num/total_layer_count: 54/133
; update layer progress
M73 L54
M991 S0 P53 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z6.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z6.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.58367
; LAYER_HEIGHT: 0.183673
; layer num/total_layer_count: 55/133
; update layer progress
M73 L55
M991 S0 P54 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z6.584
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.984 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z6.984
G1 Z6.584
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.984 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z6.98367 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.0163264
; layer num/total_layer_count: 56/133
; update layer progress
M73 L56
M991 S0 P55 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
M73 P59 R6
G1 E-.02 F1800
M204 S10000
G17
M73 P59 R5
G3 Z7 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z7 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 57/133
; update layer progress
M73 L57
M991 S0 P56 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z6.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z7.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.86122
; LAYER_HEIGHT: 0.0612245
; layer num/total_layer_count: 58/133
; update layer progress
M73 L58
M991 S0 P57 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z6.861
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.261 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z7.261
G1 Z6.861
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.261 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z7.26122 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.138775
; layer num/total_layer_count: 59/133
; update layer progress
M73 L59
M991 S0 P58 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
M73 P60 R5
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z7.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.13878
; LAYER_HEIGHT: 0.138775
; layer num/total_layer_count: 60/133
; update layer progress
M73 L60
M991 S0 P59 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z7.139
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.539 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z7.539
G1 Z7.139
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.539 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z7.53878 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.0612245
; layer num/total_layer_count: 61/133
; update layer progress
M73 L61
M991 S0 P60 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z7.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z7.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 62/133
; update layer progress
M73 L62
M991 S0 P61 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z7.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
M73 P61 R5
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z7.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.41633
; LAYER_HEIGHT: 0.0163264
; layer num/total_layer_count: 63/133
; update layer progress
M73 L63
M991 S0 P62 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z7.416
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.816 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z7.816
G1 Z7.416
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.816 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z7.81633 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.183673
; layer num/total_layer_count: 64/133
; update layer progress
M73 L64
M991 S0 P63 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z7.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P62 R5
G3 Z8 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.69388
; LAYER_HEIGHT: 0.0938778
; layer num/total_layer_count: 65/133
; update layer progress
M73 L65
M991 S0 P64 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z7.694
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.094 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z8.094
G1 Z7.694
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.094 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z8.09388 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.106122
; layer num/total_layer_count: 66/133
; update layer progress
M73 L66
M991 S0 P65 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z7.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z8.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.97143
; LAYER_HEIGHT: 0.171428
; layer num/total_layer_count: 67/133
; update layer progress
M73 L67
M991 S0 P66 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z7.971
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.371 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z8.371
G1 Z7.971
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
M73 P63 R5
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.371 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z8.37143 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.0285716
; layer num/total_layer_count: 68/133
; update layer progress
M73 L68
M991 S0 P67 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z8.4
G1 Z8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z8.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 69/133
; update layer progress
M73 L69
M991 S0 P68 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z8.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z8.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8.24898
; LAYER_HEIGHT: 0.0489798
; layer num/total_layer_count: 70/133
; update layer progress
M73 L70
M991 S0 P69 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z8.249
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
M73 P64 R5
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.649 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z8.649
G1 Z8.249
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.649 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z8.64898 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.15102
; layer num/total_layer_count: 71/133
; update layer progress
M73 L71
M991 S0 P70 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z8.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z8.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8.52653
; LAYER_HEIGHT: 0.126531
; layer num/total_layer_count: 72/133
; update layer progress
M73 L72
M991 S0 P71 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z8.527
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.927 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z8.927
G1 Z8.527
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.927 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z8.92653 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8.6
; LAYER_HEIGHT: 0.0734701
; layer num/total_layer_count: 73/133
; update layer progress
M73 L73
M991 S0 P72 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z8.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
M73 P65 R5
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z9 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 74/133
; update layer progress
M73 L74
M991 S0 P73 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z8.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z9.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8.80408
; LAYER_HEIGHT: 0.00408173
; layer num/total_layer_count: 75/133
; update layer progress
M73 L75
M991 S0 P74 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z8.804
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.204 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z9.204
G1 Z8.804
G1 E.4 F1800
M73 P65 R4
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
M73 P66 R4
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.204 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z9.20408 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9
; LAYER_HEIGHT: 0.195918
; layer num/total_layer_count: 76/133
; update layer progress
M73 L76
M991 S0 P75 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z9
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z9.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9.08163
; LAYER_HEIGHT: 0.0816326
; layer num/total_layer_count: 77/133
; update layer progress
M73 L77
M991 S0 P76 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z9.082
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.482 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z9.482
G1 Z9.082
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.482 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z9.48163 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9.2
; LAYER_HEIGHT: 0.118367
; layer num/total_layer_count: 78/133
; update layer progress
M73 L78
M991 S0 P77 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z9.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P67 R4
G3 Z9.6 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z9.6
G1 Z9.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z9.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9.35918
; LAYER_HEIGHT: 0.159184
; layer num/total_layer_count: 79/133
; update layer progress
M73 L79
M991 S0 P78 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z9.359
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.759 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z9.759
G1 Z9.359
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.759 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z9.75918 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9.4
; LAYER_HEIGHT: 0.0408163
; layer num/total_layer_count: 80/133
; update layer progress
M73 L80
M991 S0 P79 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z9.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.8 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z9.8
G1 Z9.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z9.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9.6
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 81/133
; update layer progress
M73 L81
M991 S0 P80 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z9.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
M73 P68 R4
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z10
G1 Z9.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z10 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9.63673
; LAYER_HEIGHT: 0.0367346
; layer num/total_layer_count: 82/133
; update layer progress
M73 L82
M991 S0 P81 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z9.637
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.037 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z10.037
G1 Z9.637
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.037 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z10.0367 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9.8
; LAYER_HEIGHT: 0.163265
; layer num/total_layer_count: 83/133
; update layer progress
M73 L83
M991 S0 P82 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z9.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1655
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.2 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z10.2
G1 Z9.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z10.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9.91429
; LAYER_HEIGHT: 0.114285
; layer num/total_layer_count: 84/133
; update layer progress
M73 L84
M991 S0 P83 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z9.914
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P69 R4
G3 Z10.314 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z10.314
G1 Z9.914
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.314 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z10.3143 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 10
; LAYER_HEIGHT: 0.0857143
; layer num/total_layer_count: 85/133
; update layer progress
M73 L85
M991 S0 P84 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z10
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1655
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.4 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z10.4
G1 Z10
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z10.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 10.1918
; LAYER_HEIGHT: 0.191836
; layer num/total_layer_count: 86/133
; update layer progress
M73 L86
M991 S0 P85 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z10.192
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.592 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z10.592
G1 Z10.192
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.592 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z10.5918 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 10.2
; LAYER_HEIGHT: 0.00816345
; layer num/total_layer_count: 87/133
; update layer progress
M73 L87
M991 S0 P86 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z10.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1655
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
M73 P70 R4
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.6 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z10.6
G1 Z10.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z10.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 10.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 88/133
; update layer progress
M73 L88
M991 S0 P87 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z10.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.8 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z10.8
G1 Z10.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z10.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 10.4694
; LAYER_HEIGHT: 0.0693884
; layer num/total_layer_count: 89/133
; update layer progress
M73 L89
M991 S0 P88 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z10.469
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.869 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z10.869
G1 Z10.469
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
M73 P71 R4
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.869 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z10.8694 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 10.6
; LAYER_HEIGHT: 0.130612
; layer num/total_layer_count: 90/133
; update layer progress
M73 L90
M991 S0 P89 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z10.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1655
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z11
G1 Z10.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z11 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 10.7469
; LAYER_HEIGHT: 0.146938
; layer num/total_layer_count: 91/133
; update layer progress
M73 L91
M991 S0 P90 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z10.747
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.147 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z11.147
G1 Z10.747
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.147 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z11.1469 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 10.8
; LAYER_HEIGHT: 0.0530615
; layer num/total_layer_count: 92/133
; update layer progress
M73 L92
M991 S0 P91 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z10.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1655
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.2 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z11.2
G1 Z10.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
M73 P72 R4
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z11.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 11
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 93/133
; update layer progress
M73 L93
M991 S0 P92 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z11
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.4 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z11.4
G1 Z11
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z11.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 11.0245
; LAYER_HEIGHT: 0.0244894
; layer num/total_layer_count: 94/133
; update layer progress
M73 L94
M991 S0 P93 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z11.024
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.424 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z11.424
G1 Z11.024
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
M73 P72 R3
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.424 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z11.4245 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 11.2
; LAYER_HEIGHT: 0.17551
; layer num/total_layer_count: 95/133
; update layer progress
M73 L95
M991 S0 P94 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z11.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1655
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
M73 P73 R3
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.6 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z11.6
G1 Z11.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z11.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 11.302
; LAYER_HEIGHT: 0.102041
; layer num/total_layer_count: 96/133
; update layer progress
M73 L96
M991 S0 P95 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z11.302
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.702 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z11.702
G1 Z11.302
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.702 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z11.702 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 11.4
; LAYER_HEIGHT: 0.0979586
; layer num/total_layer_count: 97/133
; update layer progress
M73 L97
M991 S0 P96 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z11.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1656
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.8 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z11.8
G1 Z11.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z11.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 11.5796
; LAYER_HEIGHT: 0.179592
; layer num/total_layer_count: 98/133
; update layer progress
M73 L98
M991 S0 P97 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z11.58
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.98 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z11.98
G1 Z11.58
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
M73 P74 R3
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.98 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z11.9796 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 11.6
; LAYER_HEIGHT: 0.0204086
; layer num/total_layer_count: 99/133
; update layer progress
M73 L99
M991 S0 P98 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z11.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1656
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z12
G1 Z11.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z12 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 11.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 100/133
; update layer progress
M73 L100
M991 S0 P99 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z11.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.2 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z12.2
G1 Z11.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
M73 P75 R3
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z12.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 11.8571
; LAYER_HEIGHT: 0.0571423
; layer num/total_layer_count: 101/133
; update layer progress
M73 L101
M991 S0 P100 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z11.857
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.257 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z12.257
G1 Z11.857
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.257 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z12.2571 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 12
; LAYER_HEIGHT: 0.142858
; layer num/total_layer_count: 102/133
; update layer progress
M73 L102
M991 S0 P101 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z12
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1659
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.4 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z12.4
G1 Z12
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z12.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 12.1347
; LAYER_HEIGHT: 0.134694
; layer num/total_layer_count: 103/133
; update layer progress
M73 L103
M991 S0 P102 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z12.135
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.535 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z12.535
G1 Z12.135
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P76 R3
G3 Z12.535 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z12.5347 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 12.2
; LAYER_HEIGHT: 0.0653057
; layer num/total_layer_count: 104/133
; update layer progress
M73 L104
M991 S0 P103 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z12.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1661
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.6 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z12.6
G1 Z12.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z12.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 12.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 105/133
; update layer progress
M73 L105
M991 S0 P104 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z12.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.8 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z12.8
G1 Z12.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z12.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 12.4122
; LAYER_HEIGHT: 0.0122452
; layer num/total_layer_count: 106/133
; update layer progress
M73 L106
M991 S0 P105 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z12.412
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.812 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z12.812
G1 Z12.412
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
M73 P77 R3
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.812 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z12.8122 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 12.6
; LAYER_HEIGHT: 0.187756
; layer num/total_layer_count: 107/133
; update layer progress
M73 L107
M991 S0 P106 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z12.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1669
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z13
G1 Z12.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z13 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 12.6898
; LAYER_HEIGHT: 0.0897951
; layer num/total_layer_count: 108/133
; update layer progress
M73 L108
M991 S0 P107 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z12.69
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4704
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.09 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z13.09
G1 Z12.69
G1 E.4 F1800
G1 F4704
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.09 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z13.0898 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 12.8
; LAYER_HEIGHT: 0.110205
; layer num/total_layer_count: 109/133
; update layer progress
M73 L109
M991 S0 P108 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z12.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4704
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1676
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
M73 P78 R3
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.2 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z13.2
G1 Z12.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4704
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z13.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 12.9673
; LAYER_HEIGHT: 0.167347
; layer num/total_layer_count: 110/133
; update layer progress
M73 L110
M991 S0 P109 ;notify layer change
; OBJECT_ID: 15
G1 X166.369 Y153.461 F60000
G1 Z12.967
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4711
M204 S8000
G1 X168.223 Y153.461 E.07635
G1 X168.539 Y153.777 E.01837
G1 X168.539 Y154.246 E.01931
G1 X192.263 Y154.246 E.97685
G1 X192.263 Y151.369 E.11847
G1 X166.369 Y151.369 E1.0662
; WIPE_START
G1 F9000
G1 X167.369 Y151.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.367 I-1.137 J.434 P1  F60000
G1 X168.539 Y154.434 Z13.367
G1 Z12.967
G1 E.4 F1800
G1 F4711
M204 S8000
G1 X168.539 Y157.123 E.1107
G1 X192.263 Y157.123 E.97685
G1 X192.263 Y160 E.11847
G1 X168.539 Y160 E.97685
G1 X168.539 Y162.877 E.11847
G1 X192.263 Y162.877 E.97685
G1 X192.263 Y165.754 E.11847
G1 X168.539 Y165.754 E.97685
G1 X168.539 Y166.223 E.01931
G1 X168.223 Y166.539 E.01837
G1 X166.369 Y166.539 E.07635
G1 X166.369 Y168.631 E.08617
G1 X192.263 Y168.631 E1.0662
; WIPE_START
G1 F9000
G1 X191.263 Y168.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.367 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z13.3673 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 13
; LAYER_HEIGHT: 0.0326529
; layer num/total_layer_count: 111/133
; update layer progress
M73 L111
M991 S0 P110 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z13
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F4711
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1685
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.4 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z13.4
G1 Z13
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4711
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 F18423.913
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z13.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 13.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 112/133
; update layer progress
M73 L112
M991 S0 P111 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z13.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
M73 P79 R3
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.6 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z13.6
G1 Z13.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z13.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 13.2449
; LAYER_HEIGHT: 0.044898
; layer num/total_layer_count: 113/133
; update layer progress
M73 L113
M991 S0 P112 ;notify layer change
M106 S198.9
; OBJECT_ID: 15
G1 X166.918 Y151.369 F60000
G1 Z13.245
G1 E.4 F1800
; FEATURE: Support transition
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F3000
M204 S8000
G1 X166.369 Y151.369 E.02261
G1 X166.369 Y153.462 E.08618
G1 X167.106 Y153.462 E.03038
G1 X167.106 Y151.369 E.08618
G1 X167.983 Y151.369 E.03611
G1 X167.983 Y153.462 E.08618
G1 X168.223 Y153.462 E.00987
G1 X168.538 Y153.777 E.01837
G1 X168.538 Y166.223 E.51247
G1 X168.223 Y166.538 E.01837
G1 X167.983 Y166.538 E.00987
G1 X167.983 Y168.631 E.08618
G1 X168.861 Y168.631 E.03611
G1 X168.861 Y151.369 E.71081
G1 X169.738 Y151.369 E.03611
G1 X169.738 Y168.631 E.71081
G1 X170.615 Y168.631 E.03611
G1 X170.615 Y151.369 E.71081
G1 X171.492 Y151.369 E.03611
G1 X171.492 Y168.631 E.71081
G1 X172.369 Y168.631 E.03611
G1 X172.369 Y151.369 E.71081
G1 X173.246 Y151.369 E.03611
M73 P79 R2
G1 X173.246 Y168.631 E.71081
G1 X174.123 Y168.631 E.03611
G1 X174.123 Y151.369 E.71081
G1 X175 Y151.369 E.03611
G1 X175 Y168.631 E.71081
G1 X175.877 Y168.631 E.03611
G1 X175.877 Y151.369 E.71081
G1 X176.754 Y151.369 E.03611
G1 X176.754 Y168.631 E.71081
G1 X177.631 Y168.631 E.03611
G1 X177.631 Y151.369 E.71081
G1 X178.508 Y151.369 E.03611
G1 X178.508 Y168.631 E.71081
G1 X179.385 Y168.631 E.03611
G1 X179.385 Y151.369 E.71081
G1 X180.262 Y151.369 E.03611
G1 X180.262 Y168.631 E.71081
G1 X181.139 Y168.631 E.03611
G1 X181.139 Y151.369 E.71081
G1 X182.017 Y151.369 E.03611
G1 X182.017 Y168.631 E.71081
M73 P80 R2
G1 X182.894 Y168.631 E.03611
G1 X182.894 Y151.369 E.71081
G1 X183.771 Y151.369 E.03611
G1 X183.771 Y168.631 E.71081
G1 X184.648 Y168.631 E.03611
G1 X184.648 Y151.369 E.71081
G1 X185.525 Y151.369 E.03611
G1 X185.525 Y168.631 E.71081
G1 X186.402 Y168.631 E.03611
G1 X186.402 Y151.369 E.71081
G1 X187.279 Y151.369 E.03611
G1 X187.279 Y168.631 E.71081
G1 X188.156 Y168.631 E.03611
G1 X188.156 Y151.369 E.71081
G1 X189.033 Y151.369 E.03611
G1 X189.033 Y168.631 E.71081
G1 X189.91 Y168.631 E.03611
G1 X189.91 Y151.369 E.71081
G1 X190.787 Y151.369 E.03611
G1 X190.787 Y168.631 E.71081
G1 X191.664 Y168.631 E.03611
G1 X191.664 Y151.369 E.71081
G1 X192.263 Y151.369 E.02464
G1 X192.263 Y168.631 E.71081
G1 X191.853 Y168.631 E.01687
M204 S10000
G1 X167.795 Y166.538 F60000
G1 F3000
M204 S8000
G1 X167.106 Y166.538 E.02835
G1 X167.106 Y168.631 E.08618
G1 X166.369 Y168.631 E.03038
G1 X166.369 Y166.538 E.08618
G1 X166.918 Y166.538 E.02261
; WIPE_START
G1 X166.369 Y166.538 E-.20869
G1 X166.369 Y166.989 E-.17131
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.645 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z13.6449 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 13.4
; LAYER_HEIGHT: 0.155102
; layer num/total_layer_count: 114/133
; update layer progress
M73 L114
M991 S0 P113 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z13.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F18000
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1720
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.8 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z13.8
G1 Z13.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z13.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 13.5224
; LAYER_HEIGHT: 0.122449
; layer num/total_layer_count: 115/133
; update layer progress
M73 L115
M991 S0 P114 ;notify layer change
M106 S201.45
; OBJECT_ID: 15
G1 X166.199 Y167.894 F60000
G1 Z13.522
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4800
M204 S8000
G1 X192.263 Y167.894 E1.07319
G1 X192.263 Y167.017 E.03611
G1 X166.369 Y167.017 E1.06621
G1 X166.369 Y166.538 E.01969
G1 X168.223 Y166.538 E.07636
G1 X168.538 Y166.223 E.01837
G1 X168.538 Y166.139 E.00344
G1 X192.263 Y166.139 E.97686
G1 X192.263 Y165.262 E.03611
G1 X168.538 Y165.262 E.97686
G1 X168.538 Y164.385 E.03611
M73 P81 R2
G1 X192.263 Y164.385 E.97686
G1 X192.263 Y163.508 E.03611
G1 X168.538 Y163.508 E.97686
G1 X168.538 Y162.631 E.03611
G1 X192.263 Y162.631 E.97686
G1 X192.263 Y161.754 E.03611
G1 X168.538 Y161.754 E.97686
G1 X168.538 Y160.877 E.03611
G1 X192.263 Y160.877 E.97686
G1 X192.263 Y160 E.03611
G1 X168.538 Y160 E.97686
G1 X168.538 Y159.123 E.03611
G1 X192.263 Y159.123 E.97686
G1 X192.263 Y158.246 E.03611
G1 X168.538 Y158.246 E.97686
G1 X168.538 Y157.369 E.03611
G1 X192.263 Y157.369 E.97686
G1 X192.263 Y156.492 E.03611
G1 X168.538 Y156.492 E.97686
G1 X168.538 Y155.615 E.03611
G1 X192.263 Y155.615 E.97686
G1 X192.263 Y154.738 E.03611
G1 X168.538 Y154.738 E.97686
G1 X168.538 Y153.861 E.03611
G1 X192.263 Y153.861 E.97686
G1 X192.263 Y152.983 E.03611
G1 X166.369 Y152.983 E1.06621
G1 X166.369 Y152.106 E.03611
G1 X192.432 Y152.106 E1.07319
; WIPE_START
G1 X191.432 Y152.106 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z13.922 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z13.9224 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 13.6
; LAYER_HEIGHT: 0.0775518
; layer num/total_layer_count: 116/133
; update layer progress
M73 L116
M991 S0 P115 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398
G1 Z13.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F18000
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1750
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z14
G1 Z13.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z14 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 13.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 117/133
; update layer progress
M73 L117
M991 S0 P116 ;notify layer change
; OBJECT_ID: 15
G1 X167.106 Y151.199 F60000
G1 Z13.8
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
; LAYER_HEIGHT: 0.277551
G1 F4800
M204 S8000
G1 X167.106 Y153.462 E.09316
G1 X167.983 Y153.462 E.03611
G1 X167.983 Y151.369 E.08618
G1 X168.861 Y151.369 E.03611
G1 X168.861 Y168.631 E.71081
G1 X169.738 Y168.631 E.03611
G1 X169.738 Y151.369 E.71081
G1 X170.615 Y151.369 E.03611
G1 X170.615 Y168.631 E.71081
G1 X171.492 Y168.631 E.03611
G1 X171.492 Y151.369 E.71081
G1 X172.369 Y151.369 E.03611
M73 P82 R2
G1 X172.369 Y168.631 E.71081
G1 X173.246 Y168.631 E.03611
G1 X173.246 Y151.369 E.71081
G1 X174.123 Y151.369 E.03611
G1 X174.123 Y168.631 E.71081
G1 X175 Y168.631 E.03611
G1 X175 Y151.369 E.71081
G1 X175.877 Y151.369 E.03611
G1 X175.877 Y168.631 E.71081
G1 X176.754 Y168.631 E.03611
G1 X176.754 Y151.369 E.71081
G1 X177.631 Y151.369 E.03611
G1 X177.631 Y168.631 E.71081
G1 X178.508 Y168.631 E.03611
G1 X178.508 Y151.369 E.71081
G1 X179.385 Y151.369 E.03611
G1 X179.385 Y168.631 E.71081
G1 X180.262 Y168.631 E.03611
G1 X180.262 Y151.369 E.71081
G1 X181.139 Y151.369 E.03611
G1 X181.139 Y168.631 E.71081
G1 X182.017 Y168.631 E.03611
G1 X182.017 Y151.369 E.71081
G1 X182.894 Y151.369 E.03611
G1 X182.894 Y168.631 E.71081
G1 X183.771 Y168.631 E.03611
G1 X183.771 Y151.369 E.71081
G1 X184.648 Y151.369 E.03611
G1 X184.648 Y168.631 E.71081
G1 X185.525 Y168.631 E.03611
G1 X185.525 Y151.369 E.71081
G1 X186.402 Y151.369 E.03611
G1 X186.402 Y168.631 E.71081
G1 X187.279 Y168.631 E.03611
G1 X187.279 Y151.369 E.71081
G1 X188.156 Y151.369 E.03611
G1 X188.156 Y168.631 E.71081
G1 X189.033 Y168.631 E.03611
G1 X189.033 Y151.369 E.71081
G1 X189.91 Y151.369 E.03611
G1 X189.91 Y168.631 E.71081
G1 X190.787 Y168.631 E.03611
G1 X190.787 Y151.369 E.71081
G1 X191.664 Y151.369 E.03611
G1 X191.664 Y168.801 E.71779
; WIPE_START
G1 X191.664 Y167.801 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14.2 I-.051 J-1.216 P1  F60000
G1 X167.983 Y168.801 Z14.2
G1 Z13.8
G1 E.4 F1800
G1 F4800
M204 S8000
G1 X167.983 Y166.538 E.09317
G1 X167.106 Y166.538 E.03611
G1 X167.106 Y168.801 E.09317
; COOLING_NODE: 0
; WIPE_START
G1 X167.106 Y167.801 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14.2 I1.208 J.147 P1  F60000
G1 X167.398 Y165.398 Z14.2
G1 Z13.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F18000
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1794
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14.2 I.311 J-1.176 P1  F60000
G1 X164.881 Y165.233 Z14.2
G1 Z13.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.05 Y163.564 E.28905
G1 X167.05 Y159.726 E.12861
G1 X162.274 Y154.95 E.22631
G1 X166.112 Y154.95 E.12861
G1 X167.233 Y156.071 E.0531
; WIPE_START
G1 X166.526 Y155.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z14.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 14
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 118/133
; update layer progress
M73 L118
M991 S0 P117 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X167.398 Y165.398 F60000
G1 Z14
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1654
M204 S8000
G1 X160.602 Y165.398 E.22773
G1 X160.602 Y154.602 E.36177
G1 X167.398 Y154.602 E.22773
G1 X167.398 Y165.338 E.35976
; COOLING_NODE: 0
M204 S250
M73 P83 R2
G1 X167.79 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1654
M204 S5000
G1 X160.21 Y165.79 E.23529
G1 X160.21 Y154.21 E.35945
G1 X167.79 Y154.21 E.23529
G1 X167.79 Y165.73 E.35759
; WIPE_START
G1 F12000
M204 S8000
G1 X166.79 Y165.738 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14.4 I.616 J-1.05 P1  F60000
G1 X165.929 Y165.233 Z14.4
G1 Z14
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F1654
M204 S8000
G1 X167.05 Y164.112 E.0531
G1 X167.05 Y160.274 E.12861
G1 X162.274 Y165.05 E.22631
G1 X160.95 Y165.05 E.04437
G1 X160.95 Y162.536 E.08424
G1 X167.05 Y156.436 E.28905
G1 X167.05 Y154.95 E.0498
G1 X164.698 Y154.95 E.07881
G1 X160.767 Y158.881 E.18628
; WIPE_START
G1 F18423.913
G1 X161.474 Y158.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z14.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 14.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 119/133
; update layer progress
M73 L119
M991 S0 P118 ;notify layer change
M106 S255
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X160.602 Y165.398 F60000
G1 Z14.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X160.602 Y154.602 E.36177
G1 X161.018 Y154.602 E.01392
G1 X161.418 Y154.602 E.0134
G1 F16788.109
G1 X161.818 Y154.602 E.0134
G1 F15220.69
G1 X162.218 Y154.602 E.0134
G1 F13730.072
G1 X162.618 Y154.602 E.0134
G1 F12316.253
G1 X163.018 Y154.602 E.0134
G1 F10979.234
G1 X163.418 Y154.602 E.0134
G1 F9719.016
G1 X163.818 Y154.602 E.0134
G1 F8535.597
G1 X164.218 Y154.602 E.0134
G1 F7428.978
G1 X164.618 Y154.602 E.0134
G1 F6399.16
G1 X165.018 Y154.602 E.0134
G1 F5446.141
G1 X165.418 Y154.602 E.0134
G1 F4569.923
G1 X165.818 Y154.602 E.0134
G1 F3770.504
G1 X166.218 Y154.602 E.0134
G1 F3047.885
G1 X166.618 Y154.602 E.0134
G1 F2402.067
G1 X167.018 Y154.602 E.0134
G1 F1833.048
G1 X167.418 Y154.602 E.0134
G1 F1340.829
G1 X167.818 Y154.602 E.0134
G1 F925.411
G1 X168.2 Y154.602 E.01282
M106 S193.8
M106 S255
; FEATURE: Overhang wall
G1 F600
M204 S5000
G1 X189.398 Y154.602 E.71035
G1 X189.398 Y165.398 E.36177
M106 S193.8
M106 S255
G1 F3000
G1 X168.2 Y165.398 E.71035
M106 S193.8
M106 S255
; FEATURE: Inner wall
G1 F1800
M204 S8000
G1 X167.818 Y165.398 E.01282
M106 S193.8
M106 S255
G1 F2364.214
G1 X167.418 Y165.398 E.0134
G1 F3005.227
G1 X167.018 Y165.398 E.0134
G1 F3723.041
G1 X166.618 Y165.398 E.0134
G1 F4517.655
G1 X166.218 Y165.398 E.0134
G1 F5389.068
G1 X165.818 Y165.398 E.0134
G1 F6337.282
G1 X165.418 Y165.398 E.0134
G1 F7362.296
G1 X165.018 Y165.398 E.0134
G1 F8464.109
G1 X164.618 Y165.398 E.0134
G1 F9642.723
G1 X164.218 Y165.398 E.0134
G1 F10898.137
G1 X163.818 Y165.398 E.0134
G1 F12230.35
G1 X163.418 Y165.398 E.0134
G1 F13639.364
G1 X163.018 Y165.398 E.0134
G1 F15125.178
G1 X162.618 Y165.398 E.0134
G1 F16687.791
G1 X162.218 Y165.398 E.0134
G1 F18000
G1 X161.818 Y165.398 E.0134
G1 X160.662 Y165.398 E.03872
; COOLING_NODE: 0
M204 S250
G1 X160.21 Y165.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1953
M204 S5000
G1 X160.21 Y154.21 E.35945
G1 X162.631 Y154.21 E.07515
G1 X163.031 Y154.21 E.01242
G1 X163.431 Y154.21 E.01242
G1 X163.831 Y154.21 E.01242
G1 X164.231 Y154.21 E.01242
G1 X164.631 Y154.21 E.01242
G1 X165.031 Y154.21 E.01242
G1 X165.431 Y154.21 E.01242
G1 X165.831 Y154.21 E.01242
G1 X166.231 Y154.21 E.01242
G1 X166.631 Y154.21 E.01242
M73 P84 R2
G1 X167.031 Y154.21 E.01242
G1 F1815.183
G1 X167.431 Y154.21 E.01242
G1 F1325.557
G1 X167.831 Y154.21 E.01242
G1 F912.73
G1 X168.2 Y154.21 E.01145
M106 S193.8
M106 S255
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F600
G1 X189.79 Y154.21 E.72349
G1 X189.79 Y165.79 E.38805
M106 S193.8
M106 S255
G1 F3000
G1 X168.2 Y165.79 E.72349
M106 S193.8
M106 S255
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X167.831 Y165.79 E.01145
M106 S193.8
M106 S255
G1 F1953
G1 X167.431 Y165.79 E.01242
G1 X167.031 Y165.79 E.01242
G1 X166.631 Y165.79 E.01242
G1 X166.231 Y165.79 E.01242
G1 X165.831 Y165.79 E.01242
G1 X165.431 Y165.79 E.01242
G1 X165.031 Y165.79 E.01242
G1 X164.631 Y165.79 E.01242
G1 X164.231 Y165.79 E.01242
G1 X163.831 Y165.79 E.01242
G1 X163.431 Y165.79 E.01242
G1 X160.27 Y165.79 E.09812
; WIPE_START
G1 F12000
M204 S8000
G1 X160.265 Y164.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14.6 I-.116 J1.211 P1  F60000
G1 X164.881 Y165.233 Z14.6
G1 Z14.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X166.97 Y163.484 E.28529
G1 X166.97 Y159.646 E.12861
G1 X162.274 Y154.95 E.22255
G1 X166.112 Y154.95 E.12861
G1 X167.154 Y155.992 E.04934
M204 S10000
G1 X167.193 Y165.059 F60000
; FEATURE: Bridge
; LINE_WIDTH: 0.43204
G1 F3000
M204 S8000
G1 X189.065 Y165.059 E.7006
G1 X189.065 Y164.669 E.01246
G1 X167.363 Y164.669 E.69516
G1 X167.363 Y164.28 E.01246
G1 X189.065 Y164.28 E.69516
G1 X189.065 Y163.891 E.01246
G1 X167.363 Y163.891 E.69516
G1 X167.363 Y163.502 E.01246
G1 X189.065 Y163.502 E.69516
G1 X189.065 Y163.113 E.01246
G1 X167.363 Y163.113 E.69516
G1 X167.363 Y162.724 E.01246
G1 X189.065 Y162.724 E.69516
G1 X189.065 Y162.335 E.01246
G1 X167.363 Y162.335 E.69516
G1 X167.363 Y161.946 E.01246
G1 X189.065 Y161.946 E.69516
G1 X189.065 Y161.556 E.01246
G1 X167.363 Y161.556 E.69516
G1 X167.363 Y161.167 E.01246
G1 X189.065 Y161.167 E.69516
G1 X189.065 Y160.778 E.01246
M73 P85 R2
G1 X167.363 Y160.778 E.69516
G1 X167.363 Y160.389 E.01246
G1 X189.065 Y160.389 E.69516
G1 X189.065 Y160 E.01246
G1 X167.363 Y160 E.69516
G1 X167.363 Y159.611 E.01246
G1 X189.065 Y159.611 E.69516
G1 X189.065 Y159.222 E.01246
G1 X167.363 Y159.222 E.69516
G1 X167.363 Y158.833 E.01246
G1 X189.065 Y158.833 E.69516
G1 X189.065 Y158.443 E.01246
G1 X167.363 Y158.443 E.69516
G1 X167.363 Y158.054 E.01246
G1 X189.065 Y158.054 E.69516
G1 X189.065 Y157.665 E.01246
G1 X167.363 Y157.665 E.69516
G1 X167.363 Y157.276 E.01246
G1 X189.065 Y157.276 E.69516
G1 X189.065 Y156.887 E.01246
G1 X167.363 Y156.887 E.69516
G1 X167.363 Y156.498 E.01246
G1 X189.065 Y156.498 E.69516
G1 X189.065 Y156.109 E.01246
G1 X167.363 Y156.109 E.69516
G1 X167.363 Y155.72 E.01246
G1 X189.065 Y155.72 E.69516
G1 X189.065 Y155.331 E.01246
G1 X167.363 Y155.331 E.69516
G1 X167.363 Y154.941 E.01246
G1 X189.234 Y154.941 E.7006
M106 S193.8
; WIPE_START
G1 X188.234 Y154.941 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z14.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 14.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 120/133
; update layer progress
M73 L120
M991 S0 P119 ;notify layer change
M106 S201.45
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z14.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F12439
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2064
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
M73 P86 R2
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14.8 I-1.207 J-.152 P1  F60000
G1 X188.472 Y165.234 Z14.8
G1 Z14.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42015
G1 F12439
M204 S8000
G1 X189.065 Y164.641 E.02604
G1 X189.065 Y164.108 E.01657
G1 X188.108 Y165.065 E.04201
G1 X187.574 Y165.065 E.01657
G1 X189.065 Y163.574 E.06544
G1 X189.065 Y163.041 E.01657
G1 X187.041 Y165.065 E.08887
G1 X186.508 Y165.065 E.01657
G1 X189.065 Y162.508 E.1123
G1 X189.065 Y161.974 E.01657
G1 X185.974 Y165.065 E.13573
G1 X185.441 Y165.065 E.01657
G1 X189.065 Y161.441 E.15916
G1 X189.065 Y160.907 E.01657
G1 X184.907 Y165.065 E.18259
G1 X184.374 Y165.065 E.01657
G1 X189.065 Y160.374 E.20601
G1 X189.065 Y159.84 E.01657
G1 X183.84 Y165.065 E.22944
G1 X183.307 Y165.065 E.01657
G1 X189.065 Y159.307 E.25287
G1 X189.065 Y158.773 E.01657
G1 X182.773 Y165.065 E.2763
G1 X182.24 Y165.065 E.01657
G1 X189.065 Y158.24 E.29973
G1 X189.065 Y157.706 E.01657
G1 X181.706 Y165.065 E.32316
G1 X181.173 Y165.065 E.01657
G1 X189.065 Y157.173 E.34658
G1 X189.065 Y156.639 E.01657
M73 P86 R1
G1 X180.639 Y165.065 E.37001
G1 X180.106 Y165.065 E.01657
G1 X189.065 Y156.106 E.39344
G1 X189.065 Y155.572 E.01657
G1 X179.572 Y165.065 E.41687
G1 X179.039 Y165.065 E.01657
G1 X189.065 Y155.039 E.4403
G1 X189.065 Y154.935 E.00321
G1 X188.635 Y154.935 E.01335
G1 X178.505 Y165.065 E.44484
G1 X177.972 Y165.065 E.01657
G1 X188.101 Y154.935 E.44484
G1 X187.568 Y154.935 E.01657
G1 X177.438 Y165.065 E.44484
G1 X176.905 Y165.065 E.01657
G1 X187.034 Y154.935 E.44484
G1 X186.501 Y154.935 E.01657
G1 X176.371 Y165.065 E.44484
G1 X175.838 Y165.065 E.01657
G1 X185.967 Y154.935 E.44484
G1 X185.434 Y154.935 E.01657
G1 X175.304 Y165.065 E.44484
G1 X174.771 Y165.065 E.01657
G1 X184.9 Y154.935 E.44484
G1 X184.367 Y154.935 E.01657
G1 X174.237 Y165.065 E.44484
G1 X173.704 Y165.065 E.01657
G1 X183.833 Y154.935 E.44484
G1 X183.3 Y154.935 E.01657
G1 X173.17 Y165.065 E.44484
G1 X172.637 Y165.065 E.01657
G1 X182.766 Y154.935 E.44484
G1 X182.233 Y154.935 E.01657
G1 X172.103 Y165.065 E.44484
G1 X171.57 Y165.065 E.01657
G1 X181.699 Y154.935 E.44484
G1 X181.166 Y154.935 E.01657
G1 X171.036 Y165.065 E.44484
G1 X170.503 Y165.065 E.01657
G1 X180.632 Y154.935 E.44484
G1 X180.099 Y154.935 E.01657
G1 X169.97 Y165.065 E.44484
G1 X169.436 Y165.065 E.01657
G1 X179.565 Y154.935 E.44484
G1 X179.032 Y154.935 E.01657
G1 X168.903 Y165.065 E.44484
G1 X168.369 Y165.065 E.01657
G1 X178.498 Y154.935 E.44484
G1 X177.965 Y154.935 E.01657
G1 X167.836 Y165.065 E.44484
G1 X167.363 Y165.065 E.01469
G1 X167.363 Y165.004 E.00188
G1 X177.431 Y154.935 E.44218
G1 X176.898 Y154.935 E.01657
G1 X167.363 Y164.471 E.41876
G1 X167.363 Y163.937 E.01657
G1 X176.364 Y154.935 E.39533
G1 X175.831 Y154.935 E.01657
G1 X167.363 Y163.404 E.3719
G1 X167.363 Y162.87 E.01657
G1 X175.298 Y154.935 E.34847
G1 X174.764 Y154.935 E.01657
G1 X167.363 Y162.337 E.32504
G1 X167.363 Y161.803 E.01657
G1 X174.231 Y154.935 E.30161
G1 X173.697 Y154.935 E.01657
G1 X167.363 Y161.27 E.27819
G1 X167.363 Y160.736 E.01657
G1 X173.164 Y154.935 E.25476
G1 X172.63 Y154.935 E.01657
G1 X167.363 Y160.203 E.23133
G1 X167.363 Y159.669 E.01657
G1 X172.097 Y154.935 E.2079
G1 X171.563 Y154.935 E.01657
G1 X167.363 Y159.136 E.18447
G1 X167.363 Y158.602 E.01657
G1 X171.03 Y154.935 E.16104
G1 X170.496 Y154.935 E.01657
G1 X167.363 Y158.069 E.13762
G1 X167.363 Y157.535 E.01657
G1 X169.963 Y154.935 E.11419
G1 X169.429 Y154.935 E.01657
G1 X167.363 Y157.002 E.09076
G1 X167.363 Y156.468 E.01657
G1 X168.896 Y154.935 E.06733
G1 X168.362 Y154.935 E.01657
G1 X167.363 Y155.935 E.0439
G1 X167.363 Y155.402 E.01657
G1 X167.998 Y154.766 E.02793
M204 S10000
G1 X160.767 Y158.881 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F12439
M204 S8000
G1 X164.698 Y154.95 E.18627
G1 X166.97 Y154.95 E.07616
G1 X166.97 Y156.516 E.05246
G1 X160.95 Y162.536 E.2853
G1 X160.95 Y165.05 E.08424
G1 X162.274 Y165.05 E.04437
G1 X166.97 Y160.354 E.22255
G1 X166.97 Y164.192 E.12861
G1 X165.929 Y165.233 E.04935
; WIPE_START
G1 F18423.913
G1 X166.636 Y164.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z14.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z14.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 14.6
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 121/133
; update layer progress
M73 L121
M991 S0 P120 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z14.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F12075
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2183
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
M73 P87 R1
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z15 I-.665 J-1.019 P1  F60000
G1 X189.234 Y155.537 Z15
G1 Z14.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42421
G1 F12075
M204 S8000
G1 X188.633 Y154.935 E.0267
G1 X188.094 Y154.935 E.01693
G1 X189.065 Y155.906 E.0431
G1 X189.065 Y156.446 E.01692
G1 X187.554 Y154.935 E.06704
G1 X187.015 Y154.935 E.01693
G1 X189.065 Y156.985 E.09097
G1 X189.065 Y157.524 E.01693
G1 X186.476 Y154.935 E.11491
G1 X185.937 Y154.935 E.01693
G1 X189.065 Y158.063 E.13885
G1 X189.065 Y158.603 E.01693
G1 X185.397 Y154.935 E.16278
G1 X184.858 Y154.935 E.01693
G1 X189.065 Y159.142 E.18672
G1 X189.065 Y159.681 E.01693
G1 X184.319 Y154.935 E.21065
G1 X183.78 Y154.935 E.01693
G1 X189.065 Y160.22 E.23459
G1 X189.065 Y160.759 E.01693
G1 X183.241 Y154.935 E.25852
G1 X182.701 Y154.935 E.01692
G1 X189.065 Y161.299 E.28246
G1 X189.065 Y161.838 E.01693
G1 X182.162 Y154.935 E.30639
G1 X181.623 Y154.935 E.01692
G1 X189.065 Y162.377 E.33033
G1 X189.065 Y162.916 E.01692
G1 X181.084 Y154.935 E.35426
G1 X180.544 Y154.935 E.01692
G1 X189.065 Y163.456 E.3782
G1 X189.065 Y163.995 E.01692
G1 X180.005 Y154.935 E.40213
G1 X179.466 Y154.935 E.01692
G1 X189.065 Y164.534 E.42607
G1 X189.065 Y165.065 E.01666
G1 X178.927 Y154.935 E.44982
G1 X178.388 Y154.935 E.01693
G1 X188.517 Y165.065 E.44963
G1 X187.978 Y165.065 E.01693
G1 X177.848 Y154.935 E.44963
G1 X177.309 Y154.935 E.01693
G1 X187.438 Y165.065 E.44963
G1 X186.899 Y165.065 E.01692
G1 X176.77 Y154.935 E.44963
G1 X176.231 Y154.935 E.01693
G1 X186.36 Y165.065 E.44963
G1 X185.821 Y165.065 E.01692
G1 X175.691 Y154.935 E.44963
G1 X175.152 Y154.935 E.01693
G1 X185.282 Y165.065 E.44963
G1 X184.742 Y165.065 E.01692
G1 X174.613 Y154.935 E.44963
G1 X174.074 Y154.935 E.01693
G1 X184.203 Y165.065 E.44963
G1 X183.664 Y165.065 E.01692
G1 X173.535 Y154.935 E.44963
G1 X172.995 Y154.935 E.01693
G1 X183.125 Y165.065 E.44963
G1 X182.585 Y165.065 E.01692
G1 X172.456 Y154.935 E.44963
G1 X171.917 Y154.935 E.01692
G1 X182.046 Y165.065 E.44963
G1 X181.507 Y165.065 E.01693
G1 X171.378 Y154.935 E.44963
G1 X170.838 Y154.935 E.01692
G1 X180.968 Y165.065 E.44963
G1 X180.429 Y165.065 E.01693
G1 X170.299 Y154.935 E.44963
G1 X169.76 Y154.935 E.01692
G1 X179.889 Y165.065 E.44963
G1 X179.35 Y165.065 E.01693
G1 X169.221 Y154.935 E.44963
G1 X168.682 Y154.935 E.01692
G1 X178.811 Y165.065 E.44963
G1 X178.272 Y165.065 E.01693
G1 X168.142 Y154.935 E.44963
G1 X168.091 Y154.935 E.00162
G1 X168.091 Y155.423 E.0153
G1 X177.732 Y165.065 E.42798
G1 X177.193 Y165.065 E.01693
G1 X168.091 Y155.962 E.40405
G1 X168.091 Y156.501 E.01693
G1 X176.654 Y165.065 E.38011
G1 X176.115 Y165.065 E.01693
G1 X168.091 Y157.041 E.35618
G1 X168.091 Y157.58 E.01692
G1 X175.576 Y165.065 E.33224
G1 X175.036 Y165.065 E.01692
G1 X168.091 Y158.119 E.30831
G1 X168.091 Y158.658 E.01692
G1 X174.497 Y165.065 E.28437
G1 X173.958 Y165.065 E.01692
G1 X168.091 Y159.197 E.26044
G1 X168.091 Y159.737 E.01692
G1 X173.419 Y165.065 E.2365
G1 X172.879 Y165.065 E.01692
G1 X168.091 Y160.276 E.21257
G1 X168.091 Y160.815 E.01692
G1 X172.34 Y165.065 E.18863
G1 X171.801 Y165.065 E.01692
G1 X168.091 Y161.354 E.1647
G1 X168.091 Y161.894 E.01693
G1 X171.262 Y165.065 E.14076
G1 X170.722 Y165.065 E.01693
G1 X168.091 Y162.433 E.11682
G1 X168.091 Y162.972 E.01693
G1 X170.183 Y165.065 E.09289
G1 X169.644 Y165.065 E.01693
G1 X168.091 Y163.511 E.06895
G1 X168.091 Y164.05 E.01693
G1 X169.105 Y165.065 E.04502
G1 X168.566 Y165.065 E.01693
G1 X167.921 Y164.42 E.02861
M204 S10000
G1 X164.881 Y165.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F12075
M204 S8000
G1 X160.95 Y161.302 E.18627
G1 X160.95 Y157.464 E.12861
G1 X167.698 Y164.212 E.3198
G1 X167.698 Y160.374 E.12861
G1 X162.274 Y154.95 E.25705
G1 X166.112 Y154.95 E.12861
G1 X167.882 Y156.72 E.08385
; WIPE_START
G1 F18423.913
G1 X167.175 Y156.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z15 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z15 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 14.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 122/133
; update layer progress
M73 L122
M991 S0 P121 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z14.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F4567
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2301
M204 S5000
G1 X189.79 Y165.79 E.35945
M73 P88 R1
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z15.2 I-1.105 J-.509 P1  F60000
G1 X185.119 Y165.233 Z15.2
G1 Z14.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4567
M204 S8000
G1 X189.05 Y161.302 E.18628
G1 X189.05 Y157.464 E.12861
G1 X181.464 Y165.05 E.35948
G1 X177.626 Y165.05 E.12861
G1 X187.726 Y154.95 E.47862
G1 X183.888 Y154.95 E.12861
G1 X173.788 Y165.05 E.47862
G1 X169.95 Y165.05 E.12861
G1 X180.05 Y154.95 E.47862
G1 X176.212 Y154.95 E.12861
G1 X166.112 Y165.05 E.47862
G1 X162.274 Y165.05 E.12861
G1 X172.374 Y154.95 E.47862
G1 X168.536 Y154.95 E.12861
G1 X160.95 Y162.536 E.35948
G1 X160.95 Y158.698 E.12861
G1 X164.881 Y154.767 E.18627
; WIPE_START
G1 F18423.913
G1 X164.174 Y155.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z15.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z15.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 15
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 123/133
; update layer progress
M73 L123
M991 S0 P122 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z15
G1 E.4 F1800
; FEATURE: Inner wall
G1 F4562
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2415
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z15.4 I-1.206 J-.165 P1  F60000
G1 X189.233 Y158.881 Z15.4
G1 Z15
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4562
M204 S8000
G1 X185.302 Y154.95 E.18628
G1 X181.464 Y154.95 E.12861
G1 X189.05 Y162.536 E.35948
G1 X189.05 Y165.05 E.08424
G1 X187.726 Y165.05 E.04437
G1 X177.626 Y154.95 E.47862
G1 X173.788 Y154.95 E.12861
G1 X183.888 Y165.05 E.47862
G1 X180.05 Y165.05 E.12861
G1 X169.95 Y154.95 E.47862
G1 X166.112 Y154.95 E.12861
M73 P89 R1
G1 X176.212 Y165.05 E.47862
G1 X172.374 Y165.05 E.12861
G1 X162.274 Y154.95 E.47862
G1 X160.95 Y154.95 E.04437
G1 X160.95 Y157.464 E.08424
G1 X168.536 Y165.05 E.35948
G1 X164.698 Y165.05 E.12861
G1 X160.767 Y161.119 E.18627
; WIPE_START
G1 F18423.913
G1 X161.474 Y161.826 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z15.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z15.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 15.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 124/133
; update layer progress
M73 L124
M991 S0 P123 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z15.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F4575
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2521
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z15.6 I-1.105 J-.509 P1  F60000
G1 X185.119 Y165.233 Z15.6
G1 Z15.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4575
M204 S8000
G1 X189.05 Y161.302 E.18628
G1 X189.05 Y157.464 E.12861
G1 X181.464 Y165.05 E.35948
G1 X177.626 Y165.05 E.12861
G1 X187.726 Y154.95 E.47862
G1 X183.888 Y154.95 E.12861
G1 X173.788 Y165.05 E.47862
G1 X169.95 Y165.05 E.12861
G1 X180.05 Y154.95 E.47862
G1 X176.212 Y154.95 E.12861
G1 X166.112 Y165.05 E.47862
G1 X162.274 Y165.05 E.12861
G1 X172.374 Y154.95 E.47862
G1 X168.536 Y154.95 E.12861
G1 X160.95 Y162.536 E.35948
G1 X160.95 Y158.698 E.12861
G1 X164.881 Y154.767 E.18627
; WIPE_START
G1 F18423.913
G1 X164.174 Y155.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z15.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z15.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 15.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 125/133
; update layer progress
M73 L125
M991 S0 P124 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z15.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F4562
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2620
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
M73 P90 R1
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z15.8 I-1.206 J-.165 P1  F60000
G1 X189.233 Y158.881 Z15.8
G1 Z15.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4562
M204 S8000
G1 X185.302 Y154.95 E.18628
G1 X181.464 Y154.95 E.12861
G1 X189.05 Y162.536 E.35948
G1 X189.05 Y165.05 E.08424
G1 X187.726 Y165.05 E.04437
G1 X177.626 Y154.95 E.47862
G1 X173.788 Y154.95 E.12861
G1 X183.888 Y165.05 E.47862
G1 X180.05 Y165.05 E.12861
G1 X169.95 Y154.95 E.47862
G1 X166.112 Y154.95 E.12861
G1 X176.212 Y165.05 E.47862
G1 X172.374 Y165.05 E.12861
G1 X162.274 Y154.95 E.47862
G1 X160.95 Y154.95 E.04437
G1 X160.95 Y157.464 E.08424
G1 X168.536 Y165.05 E.35948
G1 X164.698 Y165.05 E.12861
G1 X160.767 Y161.119 E.18627
; WIPE_START
G1 F18423.913
G1 X161.474 Y161.826 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z15.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z15.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 15.6
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 126/133
; update layer progress
M73 L126
M991 S0 P125 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z15.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F4575
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2709
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z16 I-1.105 J-.509 P1  F60000
G1 X185.119 Y165.233 Z16
G1 Z15.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4575
M204 S8000
G1 X189.05 Y161.302 E.18628
G1 X189.05 Y157.464 E.12861
G1 X181.464 Y165.05 E.35948
G1 X177.626 Y165.05 E.12861
G1 X187.726 Y154.95 E.47862
G1 X183.888 Y154.95 E.12861
G1 X173.788 Y165.05 E.47862
G1 X169.95 Y165.05 E.12861
G1 X180.05 Y154.95 E.47862
G1 X176.212 Y154.95 E.12861
G1 X166.112 Y165.05 E.47862
G1 X162.274 Y165.05 E.12861
G1 X172.374 Y154.95 E.47862
G1 X168.536 Y154.95 E.12861
G1 X160.95 Y162.536 E.35948
G1 X160.95 Y158.698 E.12861
G1 X164.881 Y154.767 E.18627
; WIPE_START
G1 F18423.913
G1 X164.174 Y155.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z16 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z16 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 15.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 127/133
; update layer progress
M73 L127
M991 S0 P126 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z15.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F4562
M204 S8000
G1 X189.398 Y165.398 E.36177
M73 P91 R1
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2790
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z16.2 I-1.206 J-.165 P1  F60000
G1 X189.233 Y158.881 Z16.2
G1 Z15.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F4562
M204 S8000
G1 X185.302 Y154.95 E.18628
G1 X181.464 Y154.95 E.12861
G1 X189.05 Y162.536 E.35948
G1 X189.05 Y165.05 E.08424
G1 X187.726 Y165.05 E.04437
G1 X177.626 Y154.95 E.47862
G1 X173.788 Y154.95 E.12861
G1 X183.888 Y165.05 E.47862
G1 X180.05 Y165.05 E.12861
G1 X169.95 Y154.95 E.47862
G1 X166.112 Y154.95 E.12861
G1 X176.212 Y165.05 E.47862
G1 X172.374 Y165.05 E.12861
G1 X162.274 Y154.95 E.47862
G1 X160.95 Y154.95 E.04437
G1 X160.95 Y157.464 E.08424
G1 X168.536 Y165.05 E.35948
G1 X164.698 Y165.05 E.12861
G1 X160.767 Y161.119 E.18627
; WIPE_START
G1 F18423.913
G1 X161.474 Y161.826 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z16.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z16.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 16
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 128/133
; update layer progress
M73 L128
M991 S0 P127 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z16
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7277
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2862
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z16.4 I-1.214 J-.088 P1  F60000
G1 X189.035 Y164.876 Z16.4
G1 Z16
G1 E.4 F1800
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.397224
G1 F3000;_EXTRUDE_SET_SPEED
M204 S8000
G1 X189.008 Y165.008 E.00393
G1 X188.876 Y165.035 E.00393
G1 X161.124 Y165.035 E.80941
G1 X160.992 Y165.008 E.00393
G1 X160.965 Y164.876 E.00393
G1 X160.965 Y155.124 E.28443
G1 X160.992 Y154.992 E.00393
G1 X161.124 Y154.965 E.00393
G1 X188.876 Y154.965 E.80941
G1 X189.008 Y154.992 E.00393
G1 X189.035 Y155.124 E.00393
G1 X189.035 Y164.816 E.28268
; Slow Down End
M204 S10000
M73 P92 R1
G1 X185.496 Y164.856 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F7277
M204 S8000
G1 X188.673 Y161.679 E.15053
G1 X188.673 Y157.841 E.12861
G1 X181.841 Y164.673 E.32373
G1 X178.003 Y164.673 E.12861
G1 X187.348 Y155.327 E.44287
G1 X183.51 Y155.327 E.12861
G1 X174.165 Y164.673 E.44287
G1 X170.327 Y164.673 E.12861
G1 X179.673 Y155.327 E.44287
G1 X175.835 Y155.327 E.12861
G1 X166.49 Y164.673 E.44287
G1 X162.652 Y164.673 E.12861
G1 X171.997 Y155.327 E.44287
G1 X168.159 Y155.327 E.12861
G1 X161.327 Y162.159 E.32373
G1 X161.327 Y158.321 E.12861
G1 X164.504 Y155.144 E.15053
; WIPE_START
G1 F18423.913
G1 X163.797 Y155.851 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z16.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z16.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 16.2
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 129/133
; update layer progress
M73 L129
M991 S0 P128 ;notify layer change
M106 S196.35
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z16.2
G1 E.4 F1800
M106 S255
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2923
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z16.6 I-.833 J-.887 P1  F60000
G1 X189.231 Y155.684 Z16.6
G1 Z16.2
G1 E.4 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40223
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S8000
G1 X188.519 Y154.972 E.05267
G1 X187.879 Y154.972 E.03345
G1 X189.028 Y156.121 E.08499
G1 X189.028 Y156.76 E.03345
G1 X187.24 Y154.972 E.1323
G1 X186.6 Y154.972 E.03345
G1 X189.028 Y157.4 E.1796
G1 X189.028 Y158.04 E.03345
G1 X185.96 Y154.972 E.22691
G1 X185.321 Y154.972 E.03345
G1 X189.028 Y158.679 E.27421
G1 X189.028 Y159.319 E.03345
G1 X184.681 Y154.972 E.32151
G1 X184.042 Y154.972 E.03345
G1 X189.028 Y159.958 E.36882
G1 X189.028 Y160.598 E.03345
G1 X183.402 Y154.972 E.41612
G1 X182.763 Y154.972 E.03345
G1 X189.028 Y161.237 E.46343
G1 X189.028 Y161.877 E.03345
G1 X182.123 Y154.972 E.51073
G1 X181.484 Y154.972 E.03345
G1 X189.028 Y162.516 E.55803
G1 X189.028 Y163.156 E.03345
G1 X180.844 Y154.972 E.60534
G1 X180.205 Y154.972 E.03345
G1 X189.028 Y163.796 E.65264
G1 X189.028 Y164.435 E.03345
G1 X179.565 Y154.972 E.69995
G1 X178.925 Y154.972 E.03345
G1 X188.982 Y165.028 E.74382
G1 X188.342 Y165.028 E.03345
G1 X178.286 Y154.972 E.74382
G1 X177.646 Y154.972 E.03345
G1 X187.703 Y165.028 E.74382
G1 X187.063 Y165.028 E.03345
G1 X177.007 Y154.972 E.74382
G1 X176.367 Y154.972 E.03345
G1 X186.424 Y165.028 E.74382
G1 X185.784 Y165.028 E.03345
G1 X175.728 Y154.972 E.74382
G1 X175.088 Y154.972 E.03345
G1 X185.145 Y165.028 E.74382
G1 X184.505 Y165.028 E.03345
M73 P93 R1
G1 X174.449 Y154.972 E.74382
G1 X173.809 Y154.972 E.03345
G1 X183.865 Y165.028 E.74382
G1 X183.226 Y165.028 E.03345
G1 X173.169 Y154.972 E.74382
G1 X172.53 Y154.972 E.03345
G1 X182.586 Y165.028 E.74382
G1 X181.947 Y165.028 E.03345
G1 X171.89 Y154.972 E.74382
G1 X171.251 Y154.972 E.03345
G1 X181.307 Y165.028 E.74382
G1 X180.668 Y165.028 E.03345
G1 X170.611 Y154.972 E.74382
M73 P93 R0
G1 X169.972 Y154.972 E.03345
G1 X180.028 Y165.028 E.74382
G1 X179.389 Y165.028 E.03345
G1 X169.332 Y154.972 E.74382
G1 X168.693 Y154.972 E.03345
G1 X178.749 Y165.028 E.74382
G1 X178.109 Y165.028 E.03345
G1 X168.053 Y154.972 E.74382
G1 X167.414 Y154.972 E.03345
G1 X177.47 Y165.028 E.74382
G1 X176.83 Y165.028 E.03345
G1 X166.774 Y154.972 E.74382
G1 X166.134 Y154.972 E.03345
G1 X176.191 Y165.028 E.74382
G1 X175.551 Y165.028 E.03345
G1 X165.495 Y154.972 E.74382
G1 X164.855 Y154.972 E.03345
G1 X174.912 Y165.028 E.74382
G1 X174.272 Y165.028 E.03345
G1 X164.216 Y154.972 E.74382
G1 X163.576 Y154.972 E.03345
G1 X173.633 Y165.028 E.74382
G1 X172.993 Y165.028 E.03345
G1 X162.937 Y154.972 E.74382
G1 X162.297 Y154.972 E.03345
G1 X172.354 Y165.028 E.74382
G1 X171.714 Y165.028 E.03345
G1 X161.658 Y154.972 E.74382
G1 X161.018 Y154.972 E.03345
G1 X171.074 Y165.028 E.74382
G1 X170.435 Y165.028 E.03345
G1 X160.972 Y155.565 E.69993
G1 X160.972 Y156.205 E.03345
G1 X169.795 Y165.028 E.65263
G1 X169.156 Y165.028 E.03345
G1 X160.972 Y156.844 E.60532
G1 X160.972 Y157.484 E.03345
G1 X168.516 Y165.028 E.55802
G1 X167.877 Y165.028 E.03345
G1 X160.972 Y158.123 E.51072
G1 X160.972 Y158.763 E.03345
G1 X167.237 Y165.028 E.46341
G1 X166.598 Y165.028 E.03345
G1 X160.972 Y159.402 E.41611
G1 X160.972 Y160.042 E.03345
G1 X165.958 Y165.028 E.3688
G1 X165.318 Y165.028 E.03345
G1 X160.972 Y160.682 E.3215
M73 P94 R0
G1 X160.972 Y161.321 E.03345
G1 X164.679 Y165.028 E.2742
G1 X164.039 Y165.028 E.03345
G1 X160.972 Y161.961 E.22689
G1 X160.972 Y162.6 E.03345
G1 X163.4 Y165.028 E.17959
G1 X162.76 Y165.028 E.03345
G1 X160.972 Y163.24 E.13228
G1 X160.972 Y163.879 E.03345
G1 X162.121 Y165.028 E.08498
G1 X161.481 Y165.028 E.03345
G1 X160.769 Y164.316 E.05265
M106 S196.35
; WIPE_START
G1 X161.476 Y165.023 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z16.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z16.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 16.4
; LAYER_HEIGHT: 0.199999
; layer num/total_layer_count: 130/133
; update layer progress
M73 L130
M991 S0 P129 ;notify layer change
M106 S201.45
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z16.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14990
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2974
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z16.8 I-1.207 J-.152 P1  F60000
G1 X188.47 Y165.234 Z16.8
G1 Z16.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42081
G1 F14990
M204 S8000
G1 X189.065 Y164.64 E.02615
G1 X189.065 Y164.106 E.01662
G1 X188.106 Y165.065 E.04219
G1 X187.571 Y165.065 E.01662
G1 X189.065 Y163.571 E.0657
G1 X189.065 Y163.037 E.01662
G1 X187.037 Y165.065 E.08921
G1 X186.502 Y165.065 E.01662
G1 X189.065 Y162.502 E.11272
G1 X189.065 Y161.968 E.01662
G1 X185.968 Y165.065 E.13623
G1 X185.434 Y165.065 E.01662
G1 X189.065 Y161.434 E.15974
G1 X189.065 Y160.899 E.01662
G1 X184.899 Y165.065 E.18325
G1 X184.365 Y165.065 E.01662
G1 X189.065 Y160.365 E.20676
G1 X189.065 Y159.83 E.01662
G1 X183.83 Y165.065 E.23027
G1 X183.296 Y165.065 E.01662
G1 X189.065 Y159.296 E.25378
G1 X189.065 Y158.761 E.01662
G1 X182.761 Y165.065 E.2773
G1 X182.227 Y165.065 E.01662
G1 X189.065 Y158.227 E.30081
G1 X189.065 Y157.693 E.01662
G1 X181.693 Y165.065 E.32432
G1 X181.158 Y165.065 E.01662
G1 X189.065 Y157.158 E.34783
G1 X189.065 Y156.624 E.01662
G1 X180.624 Y165.065 E.37134
G1 X180.089 Y165.065 E.01662
G1 X189.065 Y156.089 E.39485
G1 X189.065 Y155.555 E.01662
G1 X179.555 Y165.065 E.41836
G1 X179.021 Y165.065 E.01662
G1 X189.065 Y155.021 E.44187
G1 X189.065 Y154.935 E.00265
G1 X188.615 Y154.935 E.01397
G1 X178.486 Y165.065 E.44562
G1 X177.952 Y165.065 E.01662
G1 X188.081 Y154.935 E.44562
G1 X187.547 Y154.935 E.01662
G1 X177.417 Y165.065 E.44562
G1 X176.883 Y165.065 E.01662
G1 X187.012 Y154.935 E.44562
G1 X186.478 Y154.935 E.01662
G1 X176.348 Y165.065 E.44562
G1 X175.814 Y165.065 E.01662
G1 X185.943 Y154.935 E.44562
G1 X185.409 Y154.935 E.01662
G1 X175.28 Y165.065 E.44562
G1 X174.745 Y165.065 E.01662
G1 X184.875 Y154.935 E.44562
G1 X184.34 Y154.935 E.01662
G1 X174.211 Y165.065 E.44562
G1 X173.676 Y165.065 E.01662
G1 X183.806 Y154.935 E.44562
G1 X183.271 Y154.935 E.01662
G1 X173.142 Y165.065 E.44562
G1 X172.608 Y165.065 E.01662
G1 X182.737 Y154.935 E.44562
G1 X182.202 Y154.935 E.01662
G1 X172.073 Y165.065 E.44562
G1 X171.539 Y165.065 E.01662
G1 X181.668 Y154.935 E.44562
G1 X181.134 Y154.935 E.01662
G1 X171.004 Y165.065 E.44562
G1 X170.47 Y165.065 E.01662
G1 X180.599 Y154.935 E.44562
G1 X180.065 Y154.935 E.01662
G1 X169.935 Y165.065 E.44562
G1 X169.401 Y165.065 E.01662
G1 X179.53 Y154.935 E.44562
G1 X178.996 Y154.935 E.01662
G1 X168.867 Y165.065 E.44562
G1 X168.332 Y165.065 E.01662
G1 X178.462 Y154.935 E.44562
G1 X177.927 Y154.935 E.01662
G1 X167.798 Y165.065 E.44562
G1 X167.263 Y165.065 E.01662
G1 X177.393 Y154.935 E.44562
G1 X176.858 Y154.935 E.01662
G1 X166.729 Y165.065 E.44562
G1 X166.195 Y165.065 E.01662
G1 X176.324 Y154.935 E.44562
G1 X175.789 Y154.935 E.01662
G1 X165.66 Y165.065 E.44562
G1 X165.126 Y165.065 E.01662
G1 X175.255 Y154.935 E.44562
G1 X174.721 Y154.935 E.01662
G1 X164.591 Y165.065 E.44562
G1 X164.057 Y165.065 E.01662
G1 X174.186 Y154.935 E.44562
G1 X173.652 Y154.935 E.01662
G1 X163.522 Y165.065 E.44562
G1 X162.988 Y165.065 E.01662
G1 X173.117 Y154.935 E.44562
G1 X172.583 Y154.935 E.01662
G1 X162.454 Y165.065 E.44562
G1 X161.919 Y165.065 E.01662
G1 X172.049 Y154.935 E.44562
G1 X171.514 Y154.935 E.01662
G1 X161.385 Y165.065 E.44562
G1 X160.935 Y165.065 E.01398
G1 X160.935 Y164.98 E.00264
G1 X170.98 Y154.935 E.44188
G1 X170.445 Y154.935 E.01662
G1 X160.935 Y164.445 E.41837
G1 X160.935 Y163.911 E.01662
G1 X169.911 Y154.935 E.39486
G1 X169.376 Y154.935 E.01662
G1 X160.935 Y163.376 E.37135
G1 X160.935 Y162.842 E.01662
G1 X168.842 Y154.935 E.34784
G1 X168.308 Y154.935 E.01662
G1 X160.935 Y162.308 E.32433
G1 X160.935 Y161.773 E.01662
G1 X167.773 Y154.935 E.30082
G1 X167.239 Y154.935 E.01662
G1 X160.935 Y161.239 E.27731
G1 X160.935 Y160.704 E.01662
G1 X166.704 Y154.935 E.2538
G1 X166.17 Y154.935 E.01662
M73 P95 R0
G1 X160.935 Y160.17 E.23029
G1 X160.935 Y159.636 E.01662
G1 X165.636 Y154.935 E.20678
G1 X165.101 Y154.935 E.01662
G1 X160.935 Y159.101 E.18326
G1 X160.935 Y158.567 E.01662
G1 X164.567 Y154.935 E.15975
G1 X164.032 Y154.935 E.01662
G1 X160.935 Y158.032 E.13624
G1 X160.935 Y157.498 E.01662
G1 X163.498 Y154.935 E.11273
G1 X162.963 Y154.935 E.01662
G1 X160.935 Y156.963 E.08922
G1 X160.935 Y156.429 E.01662
G1 X162.429 Y154.935 E.06571
G1 X161.895 Y154.935 E.01662
G1 X160.935 Y155.895 E.0422
G1 X160.935 Y155.36 E.01662
G1 X161.53 Y154.766 E.02616
; WIPE_START
G1 F15000
G1 X160.935 Y155.36 E-.31952
G1 X160.935 Y155.519 E-.06048
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z16.8 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z16.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 16.6
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 131/133
; update layer progress
M73 L131
M991 S0 P130 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z16.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14944
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3014
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z17 I-.655 J-1.026 P1  F60000
G1 X189.234 Y155.53 Z17
G1 Z16.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42081
G1 F14944
M204 S8000
G1 X188.64 Y154.935 E.02615
G1 X188.106 Y154.935 E.01662
G1 X189.065 Y155.894 E.04219
G1 X189.065 Y156.429 E.01662
G1 X187.571 Y154.935 E.0657
G1 X187.037 Y154.935 E.01662
G1 X189.065 Y156.963 E.08921
G1 X189.065 Y157.498 E.01662
G1 X186.502 Y154.935 E.11272
G1 X185.968 Y154.935 E.01662
G1 X189.065 Y158.032 E.13623
G1 X189.065 Y158.566 E.01662
G1 X185.434 Y154.935 E.15974
G1 X184.899 Y154.935 E.01662
G1 X189.065 Y159.101 E.18325
G1 X189.065 Y159.635 E.01662
G1 X184.365 Y154.935 E.20676
G1 X183.83 Y154.935 E.01662
G1 X189.065 Y160.17 E.23027
G1 X189.065 Y160.704 E.01662
G1 X183.296 Y154.935 E.25378
G1 X182.761 Y154.935 E.01662
G1 X189.065 Y161.239 E.2773
G1 X189.065 Y161.773 E.01662
G1 X182.227 Y154.935 E.30081
G1 X181.693 Y154.935 E.01662
G1 X189.065 Y162.307 E.32432
G1 X189.065 Y162.842 E.01662
G1 X181.158 Y154.935 E.34783
G1 X180.624 Y154.935 E.01662
G1 X189.065 Y163.376 E.37134
G1 X189.065 Y163.911 E.01662
G1 X180.089 Y154.935 E.39485
G1 X179.555 Y154.935 E.01662
G1 X189.065 Y164.445 E.41836
G1 X189.065 Y164.979 E.01662
G1 X179.021 Y154.935 E.44187
G1 X178.486 Y154.935 E.01662
G1 X188.615 Y165.065 E.44562
G1 X188.081 Y165.065 E.01662
G1 X177.952 Y154.935 E.44562
G1 X177.417 Y154.935 E.01662
G1 X187.547 Y165.065 E.44562
G1 X187.012 Y165.065 E.01662
G1 X176.883 Y154.935 E.44562
G1 X176.348 Y154.935 E.01662
G1 X186.478 Y165.065 E.44562
G1 X185.943 Y165.065 E.01662
G1 X175.814 Y154.935 E.44562
G1 X175.28 Y154.935 E.01662
G1 X185.409 Y165.065 E.44562
G1 X184.875 Y165.065 E.01662
G1 X174.745 Y154.935 E.44562
G1 X174.211 Y154.935 E.01662
G1 X184.34 Y165.065 E.44562
G1 X183.806 Y165.065 E.01662
G1 X173.676 Y154.935 E.44562
G1 X173.142 Y154.935 E.01662
G1 X183.271 Y165.065 E.44562
G1 X182.737 Y165.065 E.01662
G1 X172.608 Y154.935 E.44562
G1 X172.073 Y154.935 E.01662
G1 X182.202 Y165.065 E.44562
G1 X181.668 Y165.065 E.01662
G1 X171.539 Y154.935 E.44562
G1 X171.004 Y154.935 E.01662
G1 X181.134 Y165.065 E.44562
G1 X180.599 Y165.065 E.01662
G1 X170.47 Y154.935 E.44562
G1 X169.935 Y154.935 E.01662
G1 X180.065 Y165.065 E.44562
G1 X179.53 Y165.065 E.01662
G1 X169.401 Y154.935 E.44562
G1 X168.867 Y154.935 E.01662
G1 X178.996 Y165.065 E.44562
G1 X178.462 Y165.065 E.01662
G1 X168.332 Y154.935 E.44562
G1 X167.798 Y154.935 E.01662
G1 X177.927 Y165.065 E.44562
G1 X177.393 Y165.065 E.01662
G1 X167.263 Y154.935 E.44562
G1 X166.729 Y154.935 E.01662
G1 X176.858 Y165.065 E.44562
G1 X176.324 Y165.065 E.01662
G1 X166.195 Y154.935 E.44562
G1 X165.66 Y154.935 E.01662
G1 X175.789 Y165.065 E.44562
G1 X175.255 Y165.065 E.01662
G1 X165.126 Y154.935 E.44562
G1 X164.591 Y154.935 E.01662
G1 X174.721 Y165.065 E.44562
G1 X174.186 Y165.065 E.01662
G1 X164.057 Y154.935 E.44562
G1 X163.522 Y154.935 E.01662
G1 X173.652 Y165.065 E.44562
G1 X173.117 Y165.065 E.01662
G1 X162.988 Y154.935 E.44562
G1 X162.454 Y154.935 E.01662
G1 X172.583 Y165.065 E.44562
G1 X172.049 Y165.065 E.01662
G1 X161.919 Y154.935 E.44562
G1 X161.385 Y154.935 E.01662
G1 X171.514 Y165.065 E.44562
G1 X170.98 Y165.065 E.01662
G1 X160.935 Y155.02 E.44188
G1 X160.935 Y155.555 E.01662
G1 X170.445 Y165.065 E.41837
G1 X169.911 Y165.065 E.01662
G1 X160.935 Y156.089 E.39486
G1 X160.935 Y156.624 E.01662
G1 X169.376 Y165.065 E.37135
G1 X168.842 Y165.065 E.01662
G1 X160.935 Y157.158 E.34784
G1 X160.935 Y157.692 E.01662
G1 X168.308 Y165.065 E.32433
G1 X167.773 Y165.065 E.01662
G1 X160.935 Y158.227 E.30082
G1 X160.935 Y158.761 E.01662
G1 X167.239 Y165.065 E.27731
G1 X166.704 Y165.065 E.01662
G1 X160.935 Y159.296 E.2538
G1 X160.935 Y159.83 E.01662
G1 X166.17 Y165.065 E.23029
G1 X165.636 Y165.065 E.01662
G1 X160.935 Y160.364 E.20678
G1 X160.935 Y160.899 E.01662
G1 X165.101 Y165.065 E.18326
G1 X164.567 Y165.065 E.01662
M73 P96 R0
G1 X160.935 Y161.433 E.15975
G1 X160.935 Y161.968 E.01662
G1 X164.032 Y165.065 E.13624
G1 X163.498 Y165.065 E.01662
G1 X160.935 Y162.502 E.11273
G1 X160.935 Y163.037 E.01662
G1 X162.963 Y165.065 E.08922
G1 X162.429 Y165.065 E.01662
G1 X160.935 Y163.571 E.06571
G1 X160.935 Y164.105 E.01662
G1 X161.895 Y165.065 E.0422
G1 X161.36 Y165.065 E.01662
G1 X160.766 Y164.47 E.02616
; WIPE_START
G1 F15000
G1 X161.36 Y165.065 E-.31952
G1 X161.519 Y165.065 E-.06048
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z17 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z17 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 16.8
; LAYER_HEIGHT: 0.199999
; layer num/total_layer_count: 132/133
; update layer progress
M73 L132
M991 S0 P131 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.398 Y154.602 F60000
G1 Z16.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14990
M204 S8000
G1 X189.398 Y165.398 E.36177
G1 X160.602 Y165.398 E.96496
G1 X160.602 Y154.602 E.36177
G1 X189.338 Y154.602 E.96295
; COOLING_NODE: 0
M204 S250
G1 X189.79 Y154.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3044
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
; WIPE_START
G1 F12000
M204 S8000
G1 X189.735 Y155.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z17.2 I-1.207 J-.152 P1  F60000
G1 X188.47 Y165.234 Z17.2
G1 Z16.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42081
G1 F14990
M204 S8000
G1 X189.065 Y164.64 E.02615
G1 X189.065 Y164.106 E.01662
G1 X188.106 Y165.065 E.04219
G1 X187.571 Y165.065 E.01662
G1 X189.065 Y163.571 E.0657
G1 X189.065 Y163.037 E.01662
G1 X187.037 Y165.065 E.08921
G1 X186.502 Y165.065 E.01662
G1 X189.065 Y162.502 E.11272
G1 X189.065 Y161.968 E.01662
G1 X185.968 Y165.065 E.13623
G1 X185.434 Y165.065 E.01662
G1 X189.065 Y161.434 E.15974
G1 X189.065 Y160.899 E.01662
G1 X184.899 Y165.065 E.18325
G1 X184.365 Y165.065 E.01662
G1 X189.065 Y160.365 E.20676
G1 X189.065 Y159.83 E.01662
G1 X183.83 Y165.065 E.23027
G1 X183.296 Y165.065 E.01662
G1 X189.065 Y159.296 E.25378
G1 X189.065 Y158.761 E.01662
G1 X182.761 Y165.065 E.2773
G1 X182.227 Y165.065 E.01662
G1 X189.065 Y158.227 E.30081
G1 X189.065 Y157.693 E.01662
G1 X181.693 Y165.065 E.32432
G1 X181.158 Y165.065 E.01662
G1 X189.065 Y157.158 E.34783
G1 X189.065 Y156.624 E.01662
G1 X180.624 Y165.065 E.37134
G1 X180.089 Y165.065 E.01662
G1 X189.065 Y156.089 E.39485
G1 X189.065 Y155.555 E.01662
G1 X179.555 Y165.065 E.41836
G1 X179.021 Y165.065 E.01662
G1 X189.065 Y155.021 E.44187
G1 X189.065 Y154.935 E.00265
G1 X188.615 Y154.935 E.01397
G1 X178.486 Y165.065 E.44562
G1 X177.952 Y165.065 E.01662
G1 X188.081 Y154.935 E.44562
G1 X187.547 Y154.935 E.01662
G1 X177.417 Y165.065 E.44562
G1 X176.883 Y165.065 E.01662
G1 X187.012 Y154.935 E.44562
G1 X186.478 Y154.935 E.01662
G1 X176.348 Y165.065 E.44562
G1 X175.814 Y165.065 E.01662
G1 X185.943 Y154.935 E.44562
G1 X185.409 Y154.935 E.01662
G1 X175.28 Y165.065 E.44562
G1 X174.745 Y165.065 E.01662
G1 X184.875 Y154.935 E.44562
G1 X184.34 Y154.935 E.01662
G1 X174.211 Y165.065 E.44562
G1 X173.676 Y165.065 E.01662
G1 X183.806 Y154.935 E.44562
G1 X183.271 Y154.935 E.01662
G1 X173.142 Y165.065 E.44562
G1 X172.608 Y165.065 E.01662
G1 X182.737 Y154.935 E.44562
G1 X182.202 Y154.935 E.01662
G1 X172.073 Y165.065 E.44562
G1 X171.539 Y165.065 E.01662
G1 X181.668 Y154.935 E.44562
G1 X181.134 Y154.935 E.01662
G1 X171.004 Y165.065 E.44562
G1 X170.47 Y165.065 E.01662
G1 X180.599 Y154.935 E.44562
G1 X180.065 Y154.935 E.01662
G1 X169.935 Y165.065 E.44562
G1 X169.401 Y165.065 E.01662
G1 X179.53 Y154.935 E.44562
G1 X178.996 Y154.935 E.01662
G1 X168.867 Y165.065 E.44562
G1 X168.332 Y165.065 E.01662
G1 X178.462 Y154.935 E.44562
G1 X177.927 Y154.935 E.01662
G1 X167.798 Y165.065 E.44562
G1 X167.263 Y165.065 E.01662
G1 X177.393 Y154.935 E.44562
G1 X176.858 Y154.935 E.01662
G1 X166.729 Y165.065 E.44562
G1 X166.195 Y165.065 E.01662
G1 X176.324 Y154.935 E.44562
G1 X175.789 Y154.935 E.01662
G1 X165.66 Y165.065 E.44562
G1 X165.126 Y165.065 E.01662
G1 X175.255 Y154.935 E.44562
G1 X174.721 Y154.935 E.01662
G1 X164.591 Y165.065 E.44562
G1 X164.057 Y165.065 E.01662
G1 X174.186 Y154.935 E.44562
G1 X173.652 Y154.935 E.01662
G1 X163.522 Y165.065 E.44562
G1 X162.988 Y165.065 E.01662
G1 X173.117 Y154.935 E.44562
G1 X172.583 Y154.935 E.01662
G1 X162.454 Y165.065 E.44562
G1 X161.919 Y165.065 E.01662
G1 X172.049 Y154.935 E.44562
G1 X171.514 Y154.935 E.01662
G1 X161.385 Y165.065 E.44562
G1 X160.935 Y165.065 E.01398
G1 X160.935 Y164.98 E.00264
G1 X170.98 Y154.935 E.44188
G1 X170.445 Y154.935 E.01662
G1 X160.935 Y164.445 E.41837
G1 X160.935 Y163.911 E.01662
G1 X169.911 Y154.935 E.39486
G1 X169.376 Y154.935 E.01662
G1 X160.935 Y163.376 E.37135
G1 X160.935 Y162.842 E.01662
G1 X168.842 Y154.935 E.34784
G1 X168.308 Y154.935 E.01662
G1 X160.935 Y162.308 E.32433
G1 X160.935 Y161.773 E.01662
G1 X167.773 Y154.935 E.30082
G1 X167.239 Y154.935 E.01662
G1 X160.935 Y161.239 E.27731
G1 X160.935 Y160.704 E.01662
G1 X166.704 Y154.935 E.2538
G1 X166.17 Y154.935 E.01662
G1 X160.935 Y160.17 E.23029
G1 X160.935 Y159.636 E.01662
G1 X165.636 Y154.935 E.20678
G1 X165.101 Y154.935 E.01662
G1 X160.935 Y159.101 E.18326
G1 X160.935 Y158.567 E.01662
G1 X164.567 Y154.935 E.15975
G1 X164.032 Y154.935 E.01662
G1 X160.935 Y158.032 E.13624
G1 X160.935 Y157.498 E.01662
G1 X163.498 Y154.935 E.11273
G1 X162.963 Y154.935 E.01662
M73 P97 R0
G1 X160.935 Y156.963 E.08922
G1 X160.935 Y156.429 E.01662
G1 X162.429 Y154.935 E.06571
G1 X161.895 Y154.935 E.01662
G1 X160.935 Y155.895 E.0422
G1 X160.935 Y155.36 E.01662
G1 X161.53 Y154.766 E.02616
; WIPE_START
G1 F15000
G1 X160.935 Y155.36 E-.31952
G1 X160.935 Y155.519 E-.06048
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z17.2 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z17.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 17
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 133/133
; update layer progress
M73 L133
M991 S0 P132 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X189.79 Y154.21 F60000
G1 Z17
G1 E.4 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3064
M204 S5000
G1 X189.79 Y165.79 E.35945
G1 X160.21 Y165.79 E.91819
G1 X160.21 Y154.21 E.35945
G1 X189.73 Y154.21 E.91632
M204 S10000
G1 X189.583 Y155.119 F60000
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X188.881 Y154.417 E.03079
G1 X188.748 Y154.284
G1 X188.214 Y154.284
G1 X188.348 Y154.417
G1 X189.583 Y155.652 E.0542
G1 X189.716 Y155.786
G1 X189.716 Y156.319
G1 X189.583 Y156.185
G1 X187.815 Y154.417 E.07761
G1 X187.681 Y154.284
G1 X187.148 Y154.284
G1 X187.281 Y154.417
G1 X189.583 Y156.719 E.10102
G1 X189.716 Y156.852
G1 X189.716 Y157.385
G1 X189.583 Y157.252
G1 X186.748 Y154.417 E.12443
G1 X186.615 Y154.284
G1 X186.081 Y154.284
G1 X186.215 Y154.417
G1 X189.583 Y157.785 E.14784
G1 X189.716 Y157.919
G1 X189.716 Y158.452
G1 X189.583 Y158.318
G1 X185.682 Y154.417 E.17125
G1 X185.548 Y154.284
G1 X185.015 Y154.284
G1 X185.148 Y154.417
G1 X189.583 Y158.852 E.19466
G1 X189.716 Y158.985
G1 X189.716 Y159.519
G1 X189.583 Y159.385
G1 X184.615 Y154.417 E.21806
G1 X184.482 Y154.284
G1 X183.948 Y154.284
G1 X184.082 Y154.417
G1 X189.583 Y159.918 E.24147
G1 X189.716 Y160.052
G1 X189.716 Y160.585
G1 X189.583 Y160.451
G1 X183.549 Y154.417 E.26488
G1 X183.415 Y154.284
G1 X182.882 Y154.284
G1 X183.015 Y154.417
G1 X189.583 Y160.985 E.28829
G1 X189.716 Y161.118
G1 X189.716 Y161.652
G1 X189.583 Y161.518
G1 X182.482 Y154.417 E.3117
G1 X182.348 Y154.284
G1 X181.815 Y154.284
G1 X181.949 Y154.417
G1 X189.583 Y162.051 E.33511
G1 X189.716 Y162.185
G1 X189.716 Y162.718
G1 X189.583 Y162.584
G1 X181.416 Y154.417 E.35852
G1 X181.282 Y154.284
G1 X180.749 Y154.284
G1 X180.882 Y154.417
G1 X189.583 Y163.118 E.38193
G1 X189.716 Y163.251
G1 X189.716 Y163.785
G1 X189.583 Y163.651
G1 X180.349 Y154.417 E.40534
G1 X180.215 Y154.284
G1 X179.682 Y154.284
G1 X179.816 Y154.417
G1 X189.583 Y164.184 E.42875
G1 X189.716 Y164.318
G1 X189.716 Y164.851
G1 X189.583 Y164.717
G1 X179.283 Y154.417 E.45216
G1 X179.149 Y154.284
G1 X178.616 Y154.284
G1 X178.749 Y154.417
G1 X189.583 Y165.251 E.47556
G1 X189.716 Y165.384
G1 X189.515 Y165.716
G1 X189.381 Y165.583
G1 X178.216 Y154.417 E.49014
G1 X178.082 Y154.284
G1 X177.549 Y154.284
G1 X177.683 Y154.417
G1 X188.848 Y165.583 E.49014
G1 X188.982 Y165.716
G1 X188.448 Y165.716
G1 X188.315 Y165.583
G1 X177.15 Y154.417 E.49014
G1 X177.016 Y154.284
G1 X176.483 Y154.284
G1 X176.616 Y154.417
G1 X187.782 Y165.583 E.49014
G1 X187.915 Y165.716
G1 X187.382 Y165.716
G1 X187.248 Y165.583
G1 X176.083 Y154.417 E.49014
M73 P98 R0
G1 X175.949 Y154.284
G1 X175.416 Y154.284
G1 X175.55 Y154.417
G1 X186.715 Y165.583 E.49014
G1 X186.849 Y165.716
G1 X186.315 Y165.716
G1 X186.182 Y165.583
G1 X175.017 Y154.417 E.49014
G1 X174.883 Y154.284
G1 X174.35 Y154.284
G1 X174.483 Y154.417
G1 X185.649 Y165.583 E.49014
G1 X185.782 Y165.716
G1 X185.249 Y165.716
G1 X185.115 Y165.583
G1 X173.95 Y154.417 E.49014
G1 X173.816 Y154.284
G1 X173.283 Y154.284
G1 X173.417 Y154.417
G1 X184.582 Y165.583 E.49014
G1 X184.716 Y165.716
G1 X184.182 Y165.716
G1 X184.049 Y165.583
G1 X172.883 Y154.417 E.49014
G1 X172.75 Y154.284
G1 X172.217 Y154.284
G1 X172.35 Y154.417
G1 X183.515 Y165.583 E.49014
G1 X183.649 Y165.716
G1 X183.116 Y165.716
G1 X182.982 Y165.583
G1 X171.817 Y154.417 E.49014
G1 X171.683 Y154.284
G1 X171.15 Y154.284
G1 X171.284 Y154.417
G1 X182.449 Y165.583 E.49014
G1 X182.583 Y165.716
G1 X182.049 Y165.716
G1 X181.916 Y165.583
G1 X170.75 Y154.417 E.49014
G1 X170.617 Y154.284
G1 X170.084 Y154.284
G1 X170.217 Y154.417
G1 X181.382 Y165.583 E.49014
G1 X181.516 Y165.716
G1 X180.983 Y165.716
G1 X180.849 Y165.583
G1 X169.684 Y154.417 E.49014
G1 X169.55 Y154.284
G1 X169.017 Y154.284
G1 X169.151 Y154.417
G1 X180.316 Y165.583 E.49014
G1 X180.45 Y165.716
G1 X179.916 Y165.716
G1 X179.783 Y165.583
G1 X168.617 Y154.417 E.49014
G1 X168.484 Y154.284
G1 X167.951 Y154.284
G1 X168.084 Y154.417
G1 X179.249 Y165.583 E.49014
G1 X179.383 Y165.716
G1 X178.85 Y165.716
G1 X178.716 Y165.583
G1 X167.551 Y154.417 E.49014
G1 X167.417 Y154.284
G1 X166.884 Y154.284
G1 X167.018 Y154.417
G1 X178.183 Y165.583 E.49014
G1 X178.317 Y165.716
G1 X177.783 Y165.716
G1 X177.65 Y165.583
G1 X166.484 Y154.417 E.49014
G1 X166.351 Y154.284
G1 X165.817 Y154.284
G1 X165.951 Y154.417
G1 X177.116 Y165.583 E.49014
G1 X177.25 Y165.716
G1 X176.717 Y165.716
G1 X176.583 Y165.583
G1 X165.418 Y154.417 E.49014
G1 X165.284 Y154.284
G1 X164.751 Y154.284
G1 X164.885 Y154.417
G1 X176.05 Y165.583 E.49014
G1 X176.184 Y165.716
G1 X175.65 Y165.716
G1 X175.517 Y165.583
G1 X164.351 Y154.417 E.49014
G1 X164.218 Y154.284
G1 X163.684 Y154.284
G1 X163.818 Y154.417
G1 X174.983 Y165.583 E.49014
G1 X175.117 Y165.716
G1 X174.584 Y165.716
G1 X174.45 Y165.583
G1 X163.285 Y154.417 E.49014
G1 X163.151 Y154.284
G1 X162.618 Y154.284
G1 X162.752 Y154.417
G1 X173.917 Y165.583 E.49014
G1 X174.05 Y165.716
G1 X173.517 Y165.716
G1 X173.384 Y165.583
G1 X162.218 Y154.417 E.49014
G1 X162.085 Y154.284
G1 X161.551 Y154.284
G1 X161.685 Y154.417
G1 X172.85 Y165.583 E.49014
G1 X172.984 Y165.716
G1 X172.451 Y165.716
G1 X172.317 Y165.583
G1 X161.152 Y154.417 E.49014
G1 X161.018 Y154.284
G1 X160.485 Y154.284
G1 X160.619 Y154.417
G1 X171.784 Y165.583 E.49014
G1 X171.917 Y165.716
G1 X171.384 Y165.716
G1 X171.251 Y165.583
G1 X160.417 Y154.749 E.47556
G1 X160.284 Y154.616
G1 X160.284 Y155.149
G1 X160.417 Y155.283
G1 X170.717 Y165.583 E.45215
G1 X170.851 Y165.716
G1 X170.318 Y165.716
G1 X170.184 Y165.583
G1 X160.417 Y155.816 E.42874
G1 X160.284 Y155.682
G1 X160.284 Y156.216
G1 X160.417 Y156.349
G1 X169.651 Y165.583 E.40533
G1 X169.784 Y165.716
G1 X169.251 Y165.716
G1 X169.118 Y165.583
G1 X160.417 Y156.882 E.38192
G1 X160.284 Y156.749
G1 X160.284 Y157.282
G1 X160.417 Y157.416
G1 X168.584 Y165.583 E.35851
G1 X168.718 Y165.716
G1 X168.185 Y165.716
G1 X168.051 Y165.583
G1 X160.417 Y157.949 E.3351
G1 X160.284 Y157.815
G1 X160.284 Y158.349
G1 X160.417 Y158.482
G1 X167.518 Y165.583 E.31169
G1 X167.651 Y165.716
G1 X167.118 Y165.716
G1 X166.984 Y165.583
G1 X160.417 Y159.016 E.28828
G1 X160.284 Y158.882
G1 X160.284 Y159.415
G1 X160.417 Y159.549
G1 X166.451 Y165.583 E.26488
G1 X166.585 Y165.716
G1 X166.052 Y165.716
G1 X165.918 Y165.583
G1 X160.417 Y160.082 E.24147
G1 X160.284 Y159.948
G1 X160.284 Y160.482
G1 X160.417 Y160.615
G1 X165.385 Y165.583 E.21806
G1 X165.518 Y165.716
G1 X164.985 Y165.716
G1 X164.851 Y165.583
G1 X160.417 Y161.149 E.19465
G1 X160.284 Y161.015
G1 X160.284 Y161.548
G1 X160.417 Y161.682
G1 X164.318 Y165.583 E.17124
G1 X164.452 Y165.716
G1 X163.919 Y165.716
G1 X163.785 Y165.583
G1 X160.417 Y162.215 E.14783
G1 X160.284 Y162.081
G1 X160.284 Y162.615
G1 X160.417 Y162.748
G1 X163.252 Y165.583 E.12442
G1 X163.385 Y165.716
G1 X162.852 Y165.716
G1 X162.718 Y165.583
G1 X160.417 Y163.282 E.10101
G1 X160.284 Y163.148
G1 X160.284 Y163.681
G1 X160.417 Y163.815
G1 X162.185 Y165.583 E.0776
G1 X162.319 Y165.716
G1 X161.786 Y165.716
G1 X161.652 Y165.583
G1 X160.417 Y164.348 E.05419
G1 X160.284 Y164.214
G1 X160.284 Y164.748
G1 X160.417 Y164.881
G1 X161.119 Y165.583 E.03078
; WIPE_START
M204 S8000
G1 X160.417 Y164.881 E-.37687
G1 X160.412 Y164.876 E-.00313
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z17.4 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U177 V234 Z17.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; close powerlost recovery
M1003 S0
M106 S0
M106 P2 S0
M981 S0 P20000 ; close spaghetti detector
; FEATURE: Custom
; MACHINE_END_GCODE_START
; filament end gcode 
;===== machine: H2C end =====
;====== date: 20260313 ======

G392 S0 ;turn off nozzle clog detect
M993 A0 B0 C0 ; nozzle cam detection not allowed.

M400 ; wait for buffer to clear
G92 E0 ; zero the extruder
M211 Z1
M640.2 R0

G90
G1 Z17.4 F900 ; lower z a little
M1002 judge_flag timelapse_record_flag
M622 J1
    G150.3
    M400 ; wait all motion done
    M991 S0 P-1 ;end smooth timelapse at safe pos
    M400 S5 ;wait for last picture to be taken
M623  ;end of "timelapse_record_flag"

G90
G1 Z27 F900 ; lower z a little

G90
M141 S0 ; turn off chamber heating
M140 S0 ; turn off bed
M106 S0 ; turn off fan
M106 P2 S0 ; turn off remote part cooling fan
M106 P3 S0 ; turn off chamber cooling fan
M106 P9 S0 ; turn off ext toodhead cooling fan

; pull back filament to AMS
M620 S65535

M620.11 P1 I0 B-1 E-14 F623.623



M620.11 K1 I0 B-1 R10 F623.623


M620.11 P1 I0 B-1 E-14
T65535
G150.2
M621 S65535

M620 S65279
T65279
G150.2
M621 S65279

G150.3

M104 S0 T0; turn off hotend
M104 S0 T1; turn off hotend

M400 ; wait all motion done
M17 S
M17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom

    
        G1 Z108.5 F600
        G1 Z106.5
    

M400 P100
M17 R ; restore z current

M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0

M1015.4 S0 K0 ;disable air printing detect


;=====printer finish air purification=========
M622.1 S0
M1002 judge_flag print_finish_air_filt_flag

M622 J1
M1002 gcode_claim_action : 66
M145 P1
M106 P6 S255
M400 S180
M106 P6 S0
M623

M622 J2
M1002 gcode_claim_action : 66
M145 P0
M106 P3 S127
M400 S180
M106 P3 S0
M623
;=====printer finish air purification=========

;=====printer finish  sound=========
M17
M400 S1
M1006 S1
M1006 A53 B10 L99 C53 D10 M99 E53 F10 N99 
M1006 A57 B10 L99 C57 D10 M99 E57 F10 N99 
M1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 
M1006 A53 B10 L99 C53 D10 M99 E53 F10 N99 
M1006 A57 B10 L99 C57 D10 M99 E57 F10 N99 
M1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 
M1006 A48 B10 L99 C48 D10 M99 E48 F10 N99 
M1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 
M1006 A60 B10 L99 C60 D10 M99 E60 F10 N99 
M1006 W
;=====printer finish  sound=========
M400
M18

M73 P100 R0
; EXECUTABLE_BLOCK_END

