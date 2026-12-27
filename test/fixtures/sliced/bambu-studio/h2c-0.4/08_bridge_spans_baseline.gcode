; HEADER_BLOCK_START
; BambuStudio 02.07.01.57
; model printing time: 7m 12s; total estimated time: 12m 19s
; total layer number: 45
; total filament length [mm] : 792.64
; total filament volume [cm^3] : 1906.52
; total filament weight [g] : 2.40
; filament_density: 1.26
; filament_diameter: 1.75
; max_z_height: 9.00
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
; enable_support = 0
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
; support_type = tree(auto)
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
M73 P0 R12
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
    
M73 P2 R12
    G1 E-3 F1800
    M400 P500
    G150.2
    G150.1


G91
M73 P3 R11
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
M73 P4 R11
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
M73 P39 R7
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
    G29 A1 O X159 Y144 I32 J32 R 
    M400
M623
    
M622 J2
    M1002 gcode_claim_action : 1
    
        G29.20 A4
        G29 A2 O X159 Y144 I32 J32 R
    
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
M73 P40 R7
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
; layer num/total_layer_count: 1/45
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
M106 P2 S0
; OBJECT_ID: 15
G1 X187.857 Y168.857 F60000
M204 S6000
M73 P41 R7
G1 Z.4
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X190.143 Y168.857 E.08601
G1 X190.143 Y175.143 E.23651
G1 X187.857 Y175.143 E.08601
G1 X187.857 Y168.917 E.23426
M204 S6000
G1 X187.4 Y168.4 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X190.6 Y168.4 E.1204
G1 X190.6 Y175.6 E.27091
G1 X187.4 Y175.6 E.1204
G1 X187.4 Y168.46 E.26865
; WIPE_START
G1 X188.4 Y168.441 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I-.849 J.872 P1  F60000
G1 X189.014 Y169.04 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51033
G1 F6300
M204 S500
G1 X189.755 Y169.78 E.04028
G1 X189.755 Y170.441 E.02543
G1 X188.559 Y169.245 E.06505
G1 X188.245 Y169.245 E.01206
G1 X188.245 Y169.593 E.01337
G1 X189.755 Y171.102 E.08211
G1 X189.755 Y171.763 E.02543
G1 X188.245 Y170.254 E.08211
G1 X188.245 Y170.915 E.02543
G1 X189.755 Y172.424 E.08211
G1 X189.755 Y173.085 E.02543
G1 X188.245 Y171.576 E.08211
G1 X188.245 Y172.237 E.02543
G1 X189.755 Y173.746 E.08211
G1 X189.755 Y174.407 E.02543
G1 X188.245 Y172.898 E.08211
G1 X188.245 Y173.559 E.02543
G1 X189.441 Y174.755 E.06505
G1 X188.78 Y174.755 E.02543
G1 X188.04 Y174.014 E.04027
; WIPE_START
G1 X188.747 Y174.722 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I.965 J-.741 P1  F60000
G1 X179.857 Y163.143 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X179.857 Y156.857 E.23651
G1 X182.143 Y156.857 E.08601
M73 P42 R7
G1 X182.143 Y163.143 E.23651
G1 X179.917 Y163.143 E.08375
M204 S6000
G1 X179.4 Y163.6 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X179.4 Y156.4 E.27091
G1 X182.6 Y156.4 E.1204
G1 X182.6 Y163.6 E.27091
G1 X179.46 Y163.6 E.11815
; WIPE_START
G1 X179.452 Y162.6 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.172 J.329 P1  F60000
G1 X181.014 Y157.04 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51033
G1 F6300
M204 S500
G1 X181.755 Y157.78 E.04028
G1 X181.755 Y158.441 E.02543
G1 X180.559 Y157.245 E.06505
G1 X180.245 Y157.245 E.01206
G1 X180.245 Y157.593 E.01337
G1 X181.755 Y159.102 E.08211
G1 X181.755 Y159.763 E.02543
G1 X180.245 Y158.254 E.08211
G1 X180.245 Y158.915 E.02543
G1 X181.755 Y160.424 E.08211
G1 X181.755 Y161.085 E.02543
G1 X180.245 Y159.576 E.08211
G1 X180.245 Y160.237 E.02543
G1 X181.755 Y161.746 E.08211
G1 X181.755 Y162.407 E.02543
G1 X180.245 Y160.898 E.08211
G1 X180.245 Y161.559 E.02543
G1 X181.441 Y162.755 E.06505
G1 X180.78 Y162.755 E.02543
G1 X180.04 Y162.014 E.04027
; WIPE_START
G1 X180.747 Y162.722 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I.965 J-.741 P1  F60000
G1 X171.857 Y151.143 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X171.857 Y144.857 E.23651
G1 X174.143 Y144.857 E.08601
G1 X174.143 Y151.143 E.23651
G1 X171.917 Y151.143 E.08375
M204 S6000
G1 X171.4 Y151.6 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X171.4 Y144.4 E.27091
G1 X174.6 Y144.4 E.1204
G1 X174.6 Y151.6 E.27091
G1 X171.46 Y151.6 E.11815
; WIPE_START
G1 X171.452 Y150.6 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.172 J.329 P1  F60000
G1 X173.014 Y145.04 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51033
G1 F6300
M204 S500
G1 X173.755 Y145.78 E.04028
G1 X173.755 Y146.441 E.02543
G1 X172.559 Y145.245 E.06505
G1 X172.245 Y145.245 E.01206
G1 X172.245 Y145.593 E.01337
G1 X173.755 Y147.102 E.08211
G1 X173.755 Y147.763 E.02543
G1 X172.245 Y146.254 E.08211
G1 X172.245 Y146.915 E.02543
G1 X173.755 Y148.424 E.08211
G1 X173.755 Y149.085 E.02543
G1 X172.245 Y147.576 E.08211
G1 X172.245 Y148.237 E.02543
G1 X173.755 Y149.746 E.08211
G1 X173.755 Y150.407 E.02543
G1 X172.245 Y148.898 E.08211
G1 X172.245 Y149.559 E.02543
G1 X173.441 Y150.755 E.06505
G1 X172.78 Y150.755 E.02543
G1 X172.04 Y150.014 E.04027
; WIPE_START
G1 X172.747 Y150.722 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I-.048 J-1.216 P1  F60000
G1 X162.143 Y151.143 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X159.857 Y151.143 E.08601
G1 X159.857 Y144.857 E.23651
G1 X162.143 Y144.857 E.08601
G1 X162.143 Y151.083 E.23426
M204 S6000
G1 X162.6 Y151.6 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X159.4 Y151.6 E.1204
G1 X159.4 Y144.4 E.27091
G1 X162.6 Y144.4 E.1204
G1 X162.6 Y151.54 E.26865
; WIPE_START
G1 X161.6 Y151.559 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.212 J-.109 P1  F60000
M73 P43 R7
G1 X161.014 Y145.04 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51033
G1 F6300
M204 S500
G1 X161.755 Y145.78 E.04028
G1 X161.755 Y146.441 E.02543
G1 X160.559 Y145.245 E.06505
G1 X160.245 Y145.245 E.01206
G1 X160.245 Y145.593 E.01337
G1 X161.755 Y147.102 E.08211
G1 X161.755 Y147.763 E.02543
G1 X160.245 Y146.254 E.08211
G1 X160.245 Y146.915 E.02543
G1 X161.755 Y148.424 E.08211
G1 X161.755 Y149.085 E.02543
G1 X160.245 Y147.576 E.08211
G1 X160.245 Y148.237 E.02543
G1 X161.755 Y149.746 E.08211
G1 X161.755 Y150.407 E.02543
G1 X160.245 Y148.898 E.08211
G1 X160.245 Y149.559 E.02543
G1 X161.441 Y150.755 E.06505
G1 X160.78 Y150.755 E.02543
G1 X160.04 Y150.014 E.04027
; WIPE_START
G1 X160.747 Y150.722 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I-1.187 J.27 P1  F60000
G1 X162.143 Y156.857 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X162.143 Y163.143 E.23651
G1 X159.857 Y163.143 E.08601
G1 X159.857 Y156.857 E.23651
G1 X162.083 Y156.857 E.08375
M204 S6000
M73 P43 R6
G1 X162.6 Y156.4 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X162.6 Y163.6 E.27091
G1 X159.4 Y163.6 E.1204
G1 X159.4 Y156.4 E.27091
G1 X162.54 Y156.4 E.11815
; WIPE_START
G1 X162.548 Y157.4 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I.278 J-1.185 P1  F60000
G1 X161.014 Y157.04 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51033
G1 F6300
M204 S500
G1 X161.755 Y157.78 E.04028
G1 X161.755 Y158.441 E.02543
G1 X160.559 Y157.245 E.06505
G1 X160.245 Y157.245 E.01206
G1 X160.245 Y157.593 E.01337
G1 X161.755 Y159.102 E.08211
G1 X161.755 Y159.763 E.02543
G1 X160.245 Y158.254 E.08211
G1 X160.245 Y158.915 E.02543
G1 X161.755 Y160.424 E.08211
G1 X161.755 Y161.085 E.02543
G1 X160.245 Y159.576 E.08211
G1 X160.245 Y160.237 E.02543
G1 X161.755 Y161.746 E.08211
G1 X161.755 Y162.407 E.02543
G1 X160.245 Y160.898 E.08211
G1 X160.245 Y161.559 E.02543
G1 X161.441 Y162.755 E.06505
G1 X160.78 Y162.755 E.02543
G1 X160.04 Y162.014 E.04027
; WIPE_START
G1 X160.747 Y162.722 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I-1.187 J.27 P1  F60000
G1 X162.143 Y168.857 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X162.143 Y175.143 E.23651
G1 X159.857 Y175.143 E.08601
G1 X159.857 Y168.857 E.23651
G1 X162.083 Y168.857 E.08375
M204 S6000
G1 X162.6 Y168.4 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X162.6 Y175.6 E.27091
G1 X159.4 Y175.6 E.1204
G1 X159.4 Y168.4 E.27091
G1 X162.54 Y168.4 E.11815
; WIPE_START
G1 X162.548 Y169.4 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I.278 J-1.185 P1  F60000
G1 X161.014 Y169.04 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51033
G1 F6300
M204 S500
G1 X161.755 Y169.78 E.04028
G1 X161.755 Y170.441 E.02543
G1 X160.559 Y169.246 E.06505
G1 X160.245 Y169.246 E.01206
G1 X160.245 Y169.593 E.01337
G1 X161.755 Y171.102 E.08211
G1 X161.755 Y171.763 E.02543
G1 X160.245 Y170.254 E.08211
G1 X160.245 Y170.915 E.02543
G1 X161.755 Y172.424 E.08211
G1 X161.755 Y173.085 E.02543
G1 X160.245 Y171.576 E.08211
G1 X160.245 Y172.237 E.02543
G1 X161.755 Y173.746 E.08211
G1 X161.755 Y174.407 E.02543
M73 P44 R6
G1 X160.245 Y172.898 E.08211
G1 X160.245 Y173.559 E.02543
G1 X161.441 Y174.755 E.06505
G1 X160.78 Y174.755 E.02543
G1 X160.04 Y174.014 E.04027
; WIPE_START
G1 X160.747 Y174.722 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z0.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 2/45
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
M106 S201.45
M106 P2 S191
; open powerlost recovery
M1003 S1
; OBJECT_ID: 15
M204 S10000
G1 X187.602 Y168.602 F60000
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8159
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8159
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I-1.14 J.426 P1  F60000
G1 X188.78 Y169.78 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48318
G1 F8159
M204 S8000
G1 X188.78 Y174.22 E.16092
G1 X189.22 Y174.22 E.01596
G1 X189.22 Y169.78 E.16092
G1 X188.84 Y169.78 E.01378
M204 S10000
G1 X188.371 Y169.371 F60000
; LINE_WIDTH: 0.41999
G1 F8159
M204 S8000
G1 X188.371 Y174.629 E.1632
G1 X189.629 Y174.629 E.03904
G1 X189.629 Y169.371 E.1632
G1 X188.431 Y169.371 E.03717
M204 S10000
G1 X187.994 Y168.994 F60000
G1 F8159
M204 S8000
G1 X187.994 Y175.006 E.1866
G1 X190.006 Y175.006 E.06244
G1 X190.006 Y168.994 E.1866
G1 X188.054 Y168.994 E.06058
; WIPE_START
G1 F15000
G1 X189.054 Y168.994 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I.62 J-1.047 P1  F60000
G1 X179.602 Y163.398 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8159
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8159
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I1.165 J.353 P1  F60000
G1 X180.78 Y157.78 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48318
G1 F8159
M204 S8000
G1 X180.78 Y162.22 E.16092
G1 X181.22 Y162.22 E.01596
G1 X181.22 Y157.78 E.16092
G1 X180.84 Y157.78 E.01378
M204 S10000
G1 X180.371 Y157.371 F60000
; LINE_WIDTH: 0.41999
G1 F8159
M204 S8000
G1 X180.371 Y162.629 E.1632
G1 X181.629 Y162.629 E.03904
G1 X181.629 Y157.371 E.1632
G1 X180.431 Y157.371 E.03717
M204 S10000
G1 X179.994 Y156.994 F60000
G1 F8159
M204 S8000
G1 X179.994 Y163.006 E.1866
G1 X182.006 Y163.006 E.06244
G1 X182.006 Y156.994 E.1866
G1 X180.054 Y156.994 E.06058
; WIPE_START
G1 F15000
G1 X181.054 Y156.994 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I.62 J-1.047 P1  F60000
G1 X171.602 Y151.398 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8159
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8159
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I.34 J1.168 P1  F60000
G1 X173.22 Y150.22 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48319
G1 F8159
M204 S8000
G1 X173.22 Y145.78 E.16093
G1 X172.78 Y145.78 E.01596
G1 X172.78 Y150.22 E.16093
G1 X173.16 Y150.22 E.01378
M204 S10000
G1 X173.629 Y150.629 F60000
; LINE_WIDTH: 0.41999
G1 F8159
M204 S8000
G1 X173.629 Y145.371 E.1632
G1 X172.371 Y145.371 E.03904
G1 X172.371 Y150.629 E.1632
G1 X173.569 Y150.629 E.03717
M204 S10000
G1 X174.006 Y151.006 F60000
G1 F8159
M204 S8000
G1 X174.006 Y144.994 E.1866
G1 X171.994 Y144.994 E.06244
G1 X171.994 Y151.006 E.1866
G1 X173.946 Y151.006 E.06058
; WIPE_START
G1 F15000
G1 X172.946 Y151.006 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I-.045 J-1.216 P1  F60000
G1 X162.398 Y151.398 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8159
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8159
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I1.14 J-.426 P1  F60000
G1 X161.22 Y150.22 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48319
G1 F8159
M204 S8000
G1 X161.22 Y145.78 E.16093
G1 X160.78 Y145.78 E.01596
G1 X160.78 Y150.22 E.16093
G1 X161.16 Y150.22 E.01378
M204 S10000
G1 X161.629 Y150.629 F60000
; LINE_WIDTH: 0.41999
G1 F8159
M204 S8000
G1 X161.629 Y145.371 E.1632
G1 X160.371 Y145.371 E.03904
G1 X160.371 Y150.629 E.1632
G1 X161.569 Y150.629 E.03717
M204 S10000
G1 X162.006 Y151.006 F60000
G1 F8159
M204 S8000
G1 X162.006 Y144.994 E.1866
G1 X159.994 Y144.994 E.06244
G1 X159.994 Y151.006 E.1866
G1 X161.946 Y151.006 E.06058
; WIPE_START
G1 F15000
G1 X160.946 Y151.006 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I-1.178 J.306 P1  F60000
G1 X162.398 Y156.602 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8159
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8159
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I-.562 J-1.079 P1  F60000
G1 X161.22 Y158 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48319
G1 F8159
M204 S8000
G1 X161.22 Y157.78 E.00798
G1 X160.78 Y157.78 E.01596
G1 X160.78 Y162.22 E.16093
G1 X161.22 Y162.22 E.01596
G1 X161.22 Y158.06 E.15077
M204 S10000
G1 X161.629 Y158 F60000
; LINE_WIDTH: 0.41999
G1 F8159
M204 S8000
G1 X161.629 Y157.371 E.01952
G1 X160.371 Y157.371 E.03904
G1 X160.371 Y162.629 E.1632
G1 X161.629 Y162.629 E.03904
G1 X161.629 Y158.06 E.14182
M204 S10000
G1 X162.006 Y158 F60000
G1 F8159
M204 S8000
G1 X162.006 Y156.994 E.03122
G1 X159.994 Y156.994 E.06244
G1 X159.994 Y163.006 E.1866
G1 X162.006 Y163.006 E.06244
G1 X162.006 Y158.06 E.15352
; WIPE_START
M73 P45 R6
G1 F15000
G1 X162.006 Y159.06 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I-1.216 J.05 P1  F60000
G1 X162.398 Y168.602 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8159
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8159
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I-.428 J-1.139 P1  F60000
G1 X161.22 Y169.78 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48319
G1 F8159
M204 S8000
G1 X160.78 Y169.78 E.01596
G1 X160.78 Y174.22 E.16093
G1 X161.22 Y174.22 E.01596
G1 X161.22 Y169.84 E.15875
M204 S10000
G1 X161.629 Y169.371 F60000
; LINE_WIDTH: 0.41999
G1 F8159
M204 S8000
G1 X160.371 Y169.371 E.03904
G1 X160.371 Y174.629 E.1632
G1 X161.629 Y174.629 E.03904
G1 X161.629 Y169.431 E.16133
M204 S10000
G1 X162.006 Y168.994 F60000
G1 F8159
M204 S8000
G1 X159.994 Y168.994 E.06244
G1 X159.994 Y175.006 E.1866
G1 X162.006 Y175.006 E.06244
G1 X162.006 Y169.054 E.18474
; WIPE_START
G1 F15000
G1 X162.006 Y170.054 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z0.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 3/45
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8155
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I-1.14 J.426 P1  F60000
G1 X188.78 Y169.78 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48318
G1 F8155
M204 S8000
G1 X188.78 Y174.22 E.16092
G1 X189.22 Y174.22 E.01596
G1 X189.22 Y169.78 E.16092
G1 X188.84 Y169.78 E.01378
M204 S10000
G1 X188.371 Y169.371 F60000
; LINE_WIDTH: 0.41999
G1 F8155
M204 S8000
G1 X188.371 Y174.629 E.1632
G1 X189.629 Y174.629 E.03904
G1 X189.629 Y169.371 E.1632
G1 X188.431 Y169.371 E.03717
M204 S10000
G1 X187.994 Y168.994 F60000
G1 F8155
M204 S8000
G1 X187.994 Y175.006 E.1866
G1 X190.006 Y175.006 E.06244
G1 X190.006 Y168.994 E.1866
G1 X188.054 Y168.994 E.06058
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X189.054 Y168.994 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I.62 J-1.047 P1  F60000
G1 X179.602 Y163.398 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8155
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I1.165 J.353 P1  F60000
G1 X180.78 Y157.78 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48318
G1 F8155
M204 S8000
G1 X180.78 Y162.22 E.16092
G1 X181.22 Y162.22 E.01596
G1 X181.22 Y157.78 E.16092
G1 X180.84 Y157.78 E.01378
M204 S10000
G1 X180.371 Y157.371 F60000
; LINE_WIDTH: 0.41999
G1 F8155
M204 S8000
G1 X180.371 Y162.629 E.1632
G1 X181.629 Y162.629 E.03904
G1 X181.629 Y157.371 E.1632
G1 X180.431 Y157.371 E.03717
M204 S10000
G1 X179.994 Y156.994 F60000
G1 F8155
M204 S8000
G1 X179.994 Y163.006 E.1866
G1 X182.006 Y163.006 E.06244
G1 X182.006 Y156.994 E.1866
G1 X180.054 Y156.994 E.06058
; COOLING_NODE: 2
; WIPE_START
G1 F15000
G1 X181.054 Y156.994 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I.62 J-1.047 P1  F60000
G1 X171.602 Y151.398 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8155
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I.34 J1.168 P1  F60000
G1 X173.22 Y150.22 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48319
G1 F8155
M204 S8000
G1 X173.22 Y145.78 E.16093
G1 X172.78 Y145.78 E.01596
G1 X172.78 Y150.22 E.16093
G1 X173.16 Y150.22 E.01378
M204 S10000
G1 X173.629 Y150.629 F60000
; LINE_WIDTH: 0.41999
G1 F8155
M204 S8000
G1 X173.629 Y145.371 E.1632
G1 X172.371 Y145.371 E.03904
G1 X172.371 Y150.629 E.1632
G1 X173.569 Y150.629 E.03717
M204 S10000
G1 X174.006 Y151.006 F60000
G1 F8155
M204 S8000
G1 X174.006 Y144.994 E.1866
G1 X171.994 Y144.994 E.06244
G1 X171.994 Y151.006 E.1866
G1 X173.946 Y151.006 E.06058
; COOLING_NODE: 2
; WIPE_START
G1 F15000
G1 X172.946 Y151.006 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I-.045 J-1.216 P1  F60000
G1 X162.398 Y151.398 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8155
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I1.14 J-.426 P1  F60000
G1 X161.22 Y150.22 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48319
G1 F8155
M204 S8000
G1 X161.22 Y145.78 E.16093
G1 X160.78 Y145.78 E.01596
G1 X160.78 Y150.22 E.16093
G1 X161.16 Y150.22 E.01378
M204 S10000
G1 X161.629 Y150.629 F60000
; LINE_WIDTH: 0.41999
G1 F8155
M204 S8000
G1 X161.629 Y145.371 E.1632
G1 X160.371 Y145.371 E.03904
G1 X160.371 Y150.629 E.1632
G1 X161.569 Y150.629 E.03717
M204 S10000
G1 X162.006 Y151.006 F60000
G1 F8155
M204 S8000
G1 X162.006 Y144.994 E.1866
G1 X159.994 Y144.994 E.06244
G1 X159.994 Y151.006 E.1866
G1 X161.946 Y151.006 E.06058
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X160.946 Y151.006 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I-1.178 J.306 P1  F60000
G1 X162.398 Y156.602 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8155
M204 S8000
M73 P46 R6
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I-.562 J-1.079 P1  F60000
G1 X161.22 Y158 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48319
G1 F8155
M204 S8000
G1 X161.22 Y157.78 E.00798
G1 X160.78 Y157.78 E.01596
G1 X160.78 Y162.22 E.16093
G1 X161.22 Y162.22 E.01596
G1 X161.22 Y158.06 E.15077
M204 S10000
G1 X161.629 Y158 F60000
; LINE_WIDTH: 0.41999
G1 F8155
M204 S8000
G1 X161.629 Y157.371 E.01952
G1 X160.371 Y157.371 E.03904
G1 X160.371 Y162.629 E.1632
G1 X161.629 Y162.629 E.03904
G1 X161.629 Y158.06 E.14182
M204 S10000
G1 X162.006 Y158 F60000
G1 F8155
M204 S8000
G1 X162.006 Y156.994 E.03122
G1 X159.994 Y156.994 E.06244
G1 X159.994 Y163.006 E.1866
G1 X162.006 Y163.006 E.06244
G1 X162.006 Y158.06 E.15352
; COOLING_NODE: 0
; WIPE_START
G1 F15000
G1 X162.006 Y159.06 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I-1.216 J.05 P1  F60000
G1 X162.398 Y168.602 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8155
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I-.428 J-1.139 P1  F60000
G1 X161.22 Y169.78 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.48319
G1 F8155
M204 S8000
G1 X160.78 Y169.78 E.01596
G1 X160.78 Y174.22 E.16093
G1 X161.22 Y174.22 E.01596
G1 X161.22 Y169.84 E.15875
M204 S10000
G1 X161.629 Y169.371 F60000
; LINE_WIDTH: 0.41999
G1 F8155
M204 S8000
G1 X160.371 Y169.371 E.03904
G1 X160.371 Y174.629 E.1632
G1 X161.629 Y174.629 E.03904
G1 X161.629 Y169.431 E.16133
M204 S10000
G1 X162.006 Y168.994 F60000
G1 F8155
M204 S8000
G1 X159.994 Y168.994 E.06244
G1 X159.994 Y175.006 E.1866
G1 X162.006 Y175.006 E.06244
G1 X162.006 Y169.054 E.18474
; WIPE_START
G1 F15000
G1 X162.006 Y170.054 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z1 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 4/45
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F5202
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5202
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5202
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5202
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5202
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5202
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5202
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5202
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
M73 P47 R6
G1 F5202
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5202
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5202
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5202
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z1.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 5/45
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
M73 P48 R6
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z1.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 6/45
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
M73 P49 R6
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z1.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 7/45
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
M73 P50 R6
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z1.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 8/45
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 9/45
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
M73 P51 R6
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
M73 P51 R5
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z2.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 10/45
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
M73 P52 R5
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z2.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 11/45
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
M73 P53 R5
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z2.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 12/45
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z2.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
M73 P54 R5
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z2.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 13/45
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z3
M73 P55 R5
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z3 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 14/45
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z2.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
M73 P56 R5
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z3.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 15/45
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z3.4
M73 P57 R5
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z3.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 16/45
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z3.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
M73 P58 R5
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z3.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 17/45
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
M73 P59 R5
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z3.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 18/45
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z3.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
M73 P59 R4
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
M73 P60 R4
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 19/45
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
M73 P61 R4
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z4.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 20/45
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
M73 P62 R4
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z4.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 21/45
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z4.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 22/45
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z4.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
M73 P63 R4
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z4.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 23/45
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
M73 P64 R4
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z5 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 24/45
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z4.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
M73 P65 R4
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z5.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 25/45
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
M73 P66 R4
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z5.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 26/45
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z5.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
M73 P67 R4
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z5.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 27/45
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
M73 P67 R3
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
M73 P68 R3
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z5.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 28/45
; update layer progress
M73 L28
M991 S0 P27 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z5.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
M73 P69 R3
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U176 V244 Z6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 29/45
; update layer progress
M73 L29
M991 S0 P28 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P70 R3
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z6.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 30/45
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5198
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5198
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5198
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5198
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
M73 P71 R3
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5198
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5198
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z6.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 31/45
; update layer progress
M73 L31
M991 S0 P30 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z6.6
M73 P72 R3
G1 Z6.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z6.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 32/45
; update layer progress
M73 L32
M991 S0 P31 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z6.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
M73 P73 R3
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z6.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 33/45
; update layer progress
M73 L33
M991 S0 P32 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P74 R3
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z7 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 34/45
; update layer progress
M73 L34
M991 S0 P33 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z6.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X190.398 Y168.602 E.09369
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-1.188 J-.262 P1  F60000
G1 X187.767 Y170.261 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X189.078 Y168.95 E.06211
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.767 Y174.099 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X188.474 Y173.392 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I.91 J-.808 P1  F60000
G1 X179.602 Y163.398 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-.279 J1.185 P1  F60000
G1 X179.767 Y162.909 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X182.05 Y160.626 E.10818
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.767 Y159.071 E.1005
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X180.474 Y158.364 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I.752 J-.957 P1  F60000
G1 X171.602 Y151.398 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-.497 J1.111 P1  F60000
G1 X172.253 Y151.233 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X174.05 Y149.436 E.08515
G1 X174.05 Y145.598 E.12861
G1 X171.767 Y147.881 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X172.474 Y147.174 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-.47 J-1.122 P1  F60000
G1 X162.398 Y151.398 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.79 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I.534 J-1.093 P1  F60000
G1 X160.739 Y151.233 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y149.922 E.06211
G1 X162.05 Y146.084 E.12861
G1 X159.767 Y148.367 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y147.66 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-1.19 J.256 P1  F60000
G1 X162.398 Y156.602 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-.814 J-.905 P1  F60000
G1 X159.767 Y159.881 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y157.598 E.10818
G1 X162.05 Y161.436 E.12861
G1 X160.253 Y163.233 E.08515
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-1.184 J.28 P1  F60000
G1 X162.398 Y168.602 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5204
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5204
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-.721 J-.98 P1  F60000
G1 X159.767 Y171.395 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5204
M204 S8000
G1 X162.05 Y169.112 E.10818
G1 X162.05 Y172.95 E.12861
G1 X159.767 Y175.233 E.10818
; WIPE_START
G1 F18423.913
G1 X160.474 Y174.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z7.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 35/45
; update layer progress
M73 L35
M991 S0 P34 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X187.602 Y168.602 F60000
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X190.398 Y168.602 E.09369
M73 P75 R3
G1 X190.398 Y175.398 E.22773
G1 X187.602 Y175.398 E.09369
G1 X187.602 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X187.21 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X190.79 Y168.21 E.11113
G1 X190.79 Y175.79 E.23529
G1 X187.21 Y175.79 E.11113
G1 X187.21 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X188.21 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I-1.023 J.659 P1  F60000
G1 X190.233 Y171.395 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X187.95 Y169.112 E.10818
G1 X187.95 Y172.95 E.12861
G1 X190.233 Y175.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X189.526 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I.908 J-.81 P1  F60000
G1 X179.602 Y163.398 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X179.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.09369
G1 X182.398 Y163.398 E.22773
G1 X179.662 Y163.398 E.09168
; COOLING_NODE: 1
M204 S250
G1 X179.21 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X179.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.11113
G1 X182.79 Y163.79 E.23529
G1 X179.27 Y163.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X179.262 Y162.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I-.19 J1.202 P1  F60000
G1 X182.071 Y163.233 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X179.95 Y161.112 E.1005
G1 X179.95 Y157.274 E.12861
G1 X182.233 Y159.557 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X181.526 Y158.85 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I.731 J-.973 P1  F60000
G1 X171.602 Y151.398 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X171.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.09369
G1 X174.398 Y151.398 E.22773
G1 X171.662 Y151.398 E.09168
; COOLING_NODE: 2
M204 S250
G1 X171.21 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X171.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.11113
G1 X174.79 Y151.79 E.23529
G1 X171.27 Y151.79 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X171.262 Y150.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I-.201 J1.2 P1  F60000
G1 X173.909 Y151.233 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X171.95 Y149.274 E.09282
G1 X171.95 Y145.436 E.12861
G1 X174.233 Y147.719 E.10818
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X173.526 Y147.012 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I-.446 J-1.132 P1  F60000
G1 X162.398 Y151.398 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X159.602 Y151.398 E.09369
G1 X159.602 Y144.602 E.22773
G1 X162.398 Y144.602 E.09369
G1 X162.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X162.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X159.21 Y151.79 E.11113
G1 X159.21 Y144.21 E.23529
G1 X162.79 Y144.21 E.11113
G1 X162.79 Y151.73 E.23343
M204 S10000
G1 X162.233 Y151.071 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X159.95 Y148.788 E.10818
G1 X159.95 Y144.95 E.12861
G1 X162.233 Y147.233 E.10818
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X161.526 Y146.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I-1.212 J.105 P1  F60000
G1 X162.398 Y156.602 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y163.398 E.22773
G1 X159.602 Y163.398 E.09369
G1 X159.602 Y156.602 E.22773
G1 X162.338 Y156.602 E.09168
; COOLING_NODE: 1
M204 S250
G1 X162.79 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y163.79 E.23529
G1 X159.21 Y163.79 E.11113
G1 X159.21 Y156.21 E.23529
G1 X162.73 Y156.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y157.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I-1.156 J-.38 P1  F60000
G1 X162.233 Y158.747 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.436 Y156.95 E.08515
G1 X159.95 Y156.95 E.01629
G1 X159.95 Y160.302 E.11232
G1 X162.233 Y162.585 E.10818
; COOLING_NODE: 0
; WIPE_START
G1 F18423.913
G1 X161.526 Y161.878 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P75 R2
G3 Z7.4 I-1.207 J.157 P1  F60000
G1 X162.398 Y168.602 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
G1 F5197
M204 S8000
G1 X162.398 Y175.398 E.22773
G1 X159.602 Y175.398 E.09369
G1 X159.602 Y168.602 E.22773
G1 X162.338 Y168.602 E.09168
; COOLING_NODE: 0
M204 S250
G1 X162.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5197
M204 S5000
G1 X162.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.11113
G1 X159.21 Y168.21 E.23529
G1 X162.73 Y168.21 E.10926
; WIPE_START
G1 F12000
M204 S8000
G1 X162.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I-1.097 J-.527 P1  F60000
G1 X162.233 Y170.261 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F5197
M204 S8000
G1 X160.922 Y168.95 E.06211
G1 X159.95 Y168.95 E.03258
G1 X159.95 Y171.816 E.09603
G1 X162.233 Y174.099 E.10818
; WIPE_START
G1 F18423.913
G1 X161.526 Y173.392 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z7.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 36/45
; update layer progress
M73 L36
M991 S0 P35 ;notify layer change
M106 S255
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X162.801 Y168.602 F60000
G1 Z7.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1822.02
M204 S8000
G1 X162.818 Y168.602 E.00056
G1 F1800
G1 X163.2 Y168.602 E.01282
M106 S191.25
M106 S255
; FEATURE: Overhang wall
G1 F3000
M204 S5000
G1 X186.8 Y168.602 E.79084
M106 S191.25
M106 S255
; FEATURE: Inner wall
G1 F1800
M204 S8000
G1 X187.183 Y168.602 E.01282
M106 S191.25
M106 S255
G1 F2364.214
G1 X187.583 Y168.602 E.0134
G1 F3005.227
G1 X187.983 Y168.602 E.0134
G1 F3723.041
G1 X188.383 Y168.602 E.0134
G1 F4517.655
G1 X188.783 Y168.602 E.0134
G1 F5389.068
G1 X189.183 Y168.602 E.0134
G1 F6337.282
G1 X189.583 Y168.602 E.0134
G1 F7362.296
G1 X189.983 Y168.602 E.0134
G1 F8508.179
G1 X190.398 Y168.602 E.01392
G1 F9689.757
G1 X190.398 Y169.002 E.0134
G1 F10948.135
G1 X190.398 Y169.402 E.0134
G1 F12283.313
G1 X190.398 Y169.802 E.0134
G1 F13695.291
G1 X190.398 Y170.202 E.0134
G1 F15184.069
G1 X190.398 Y170.602 E.0134
G1 F16749.648
G1 X190.398 Y171.002 E.0134
G1 F18000
G1 X190.398 Y171.402 E.0134
G1 X190.398 Y172.598 E.04007
G1 X190.398 Y172.998 E.0134
G1 F16749.648
G1 X190.398 Y173.398 E.0134
G1 F15184.069
G1 X190.398 Y173.798 E.0134
G1 F13695.291
G1 X190.398 Y174.198 E.0134
G1 F12283.313
G1 X190.398 Y174.598 E.0134
G1 F10948.135
G1 X190.398 Y174.998 E.0134
G1 F9689.757
G1 X190.398 Y175.398 E.0134
G1 F8508.179
G1 X189.983 Y175.398 E.01392
G1 F7362.296
G1 X189.583 Y175.398 E.0134
G1 F6337.282
G1 X189.183 Y175.398 E.0134
G1 F5389.068
G1 X188.783 Y175.398 E.0134
G1 F4517.655
G1 X188.383 Y175.398 E.0134
G1 F3723.041
G1 X187.983 Y175.398 E.0134
G1 F3005.227
G1 X187.583 Y175.398 E.0134
G1 F2364.214
G1 X187.183 Y175.398 E.0134
G1 F1800
G1 X186.8 Y175.398 E.01282
M106 S191.25
M106 S255
; FEATURE: Overhang wall
G1 F3000
M204 S5000
G1 X163.2 Y175.398 E.79084
M106 S191.25
M106 S255
; FEATURE: Inner wall
G1 F1800
M204 S8000
G1 X162.818 Y175.398 E.01282
M106 S191.25
M106 S255
G1 F2364.214
M73 P76 R2
G1 X162.418 Y175.398 E.0134
G1 F3005.227
G1 X162.018 Y175.398 E.0134
G1 F3723.041
G1 X161.618 Y175.398 E.0134
G1 F4517.655
G1 X161.218 Y175.398 E.0134
G1 F5389.068
G1 X160.818 Y175.398 E.0134
G1 F6337.282
G1 X160.418 Y175.398 E.0134
G1 F7362.296
G1 X160.018 Y175.398 E.0134
G1 F8508.179
G1 X159.602 Y175.398 E.01392
G1 F9689.757
G1 X159.602 Y174.998 E.0134
G1 F10948.135
G1 X159.602 Y174.598 E.0134
G1 F12283.313
G1 X159.602 Y174.198 E.0134
G1 F13695.291
G1 X159.602 Y173.798 E.0134
G1 F15184.069
G1 X159.602 Y173.398 E.0134
G1 F16749.648
G1 X159.602 Y172.998 E.0134
G1 F18000
G1 X159.602 Y172.598 E.0134
G1 X159.602 Y168.602 E.1339
G1 X162.741 Y168.602 E.10518
; COOLING_NODE: 0
M204 S250
G1 X162.801 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1839.918
M204 S5000
G1 X162.831 Y168.21 E.00094
G1 F1800
G1 X163.2 Y168.21 E.01145
M106 S191.25
M106 S255
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X186.8 Y168.21 E.79084
M106 S191.25
M106 S255
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X187.169 Y168.21 E.01145
M106 S191.25
M106 S255
G1 F2364.214
G1 X187.569 Y168.21 E.01242
G1 F3005.227
G1 X187.969 Y168.21 E.01242
G1 F3723.041
G1 X188.369 Y168.21 E.01242
G1 F4517.655
G1 X188.769 Y168.21 E.01242
G1 F5389.068
G1 X189.169 Y168.21 E.01242
G1 F5496
G1 X189.569 Y168.21 E.01242
G1 X189.969 Y168.21 E.01242
G1 X190.369 Y168.21 E.01242
G1 X190.79 Y168.21 E.01307
G1 X190.79 Y168.61 E.01242
G1 X190.79 Y169.01 E.01242
G1 X190.79 Y174.99 E.18562
G1 X190.79 Y175.39 E.01242
G1 X190.79 Y175.79 E.01242
G1 X190.369 Y175.79 E.01307
G1 X189.969 Y175.79 E.01242
G1 X189.569 Y175.79 E.01242
G1 X189.169 Y175.79 E.01242
G1 F5389.068
G1 X188.769 Y175.79 E.01242
G1 F4517.655
G1 X188.369 Y175.79 E.01242
G1 F3723.041
G1 X187.969 Y175.79 E.01242
G1 F3005.227
G1 X187.569 Y175.79 E.01242
G1 F2364.214
G1 X187.169 Y175.79 E.01242
G1 F1800
G1 X186.8 Y175.79 E.01145
M106 S191.25
M106 S255
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X163.2 Y175.79 E.79084
M106 S191.25
M106 S255
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X162.831 Y175.79 E.01145
M106 S191.25
M106 S255
G1 F2364.214
G1 X162.431 Y175.79 E.01242
G1 F3005.227
G1 X162.031 Y175.79 E.01242
G1 F3723.041
G1 X161.631 Y175.79 E.01242
G1 F4517.655
G1 X161.231 Y175.79 E.01242
G1 F5389.068
G1 X160.831 Y175.79 E.01242
G1 F5496
G1 X160.431 Y175.79 E.01242
G1 X160.031 Y175.79 E.01242
G1 X159.631 Y175.79 E.01242
G1 X159.21 Y175.79 E.01307
G1 X159.21 Y175.39 E.01242
G1 X159.21 Y174.99 E.01242
G1 X159.21 Y168.21 E.21046
G1 X162.741 Y168.21 E.1096
; WIPE_START
G1 F12000
M204 S8000
G1 X162.831 Y168.21 E-.03428
G1 X163.2 Y168.21 E-.14022
G1 X163.741 Y168.21 E-.2055
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I-.761 J-.95 P1  F60000
G1 X159.767 Y171.395 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.97 Y169.192 E.10441
G1 X161.97 Y173.03 E.12861
G1 X159.767 Y175.233 E.10441
M204 S10000
G1 X162.193 Y175.062 F60000
; FEATURE: Bridge
; LINE_WIDTH: 0.42566
G1 F3000
M204 S8000
G1 X187.638 Y175.062 E.80168
G1 X187.638 Y174.679 E.01206
G1 X162.362 Y174.679 E.79634
G1 X162.362 Y174.296 E.01206
G1 X187.638 Y174.296 E.79634
G1 X187.638 Y173.914 E.01206
G1 X162.362 Y173.914 E.79634
G1 X162.362 Y173.531 E.01206
G1 X187.638 Y173.531 E.79634
G1 X187.638 Y173.148 E.01206
G1 X162.362 Y173.148 E.79634
G1 X162.362 Y172.765 E.01206
G1 X187.638 Y172.765 E.79634
G1 X187.638 Y172.383 E.01206
G1 X162.362 Y172.383 E.79634
G1 X162.362 Y172 E.01206
G1 X187.638 Y172 E.79634
G1 X187.638 Y171.617 E.01206
G1 X162.362 Y171.617 E.79634
G1 X162.362 Y171.235 E.01206
G1 X187.638 Y171.235 E.79634
G1 X187.638 Y170.852 E.01206
M73 P77 R2
G1 X162.362 Y170.852 E.79634
G1 X162.362 Y170.469 E.01206
G1 X187.638 Y170.469 E.79634
G1 X187.638 Y170.086 E.01206
G1 X162.362 Y170.086 E.79634
G1 X162.362 Y169.704 E.01206
G1 X187.638 Y169.704 E.79634
G1 X187.638 Y169.321 E.01206
G1 X162.362 Y169.321 E.79634
G1 X162.362 Y168.938 E.01206
G1 X187.807 Y168.938 E.80168
M106 S191.25
M106 S255
M204 S10000
G1 X187.846 Y170.181 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X189.078 Y168.95 E.05834
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.846 Y174.019 E.10441
; COOLING_NODE: 1
; WIPE_START
G1 X188.554 Y173.312 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I.662 J-1.021 P1  F60000
G1 X162.802 Y156.602 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F1820.644
M204 S8000
G1 X162.818 Y156.602 E.00052
G1 F1800
G1 X163.2 Y156.602 E.01282
M106 S191.25
M106 S255
; FEATURE: Overhang wall
G1 F3000
M204 S5000
G1 X178.8 Y156.602 E.52276
M106 S191.25
M106 S255
; FEATURE: Inner wall
G1 F1800
M204 S8000
G1 X179.183 Y156.602 E.01282
M106 S191.25
M106 S255
G1 F2364.214
G1 X179.583 Y156.602 E.0134
G1 F3005.227
G1 X179.983 Y156.602 E.0134
G1 F3723.041
G1 X180.383 Y156.602 E.0134
G1 F4517.655
G1 X180.783 Y156.602 E.0134
G1 F5389.068
G1 X181.183 Y156.602 E.0134
G1 F6337.282
G1 X181.583 Y156.602 E.0134
G1 F7362.296
G1 X181.983 Y156.602 E.0134
G1 F8508.179
G1 X182.398 Y156.602 E.01392
G1 F9689.757
G1 X182.398 Y157.002 E.0134
G1 F10948.135
G1 X182.398 Y157.402 E.0134
G1 F12283.313
G1 X182.398 Y157.802 E.0134
G1 F13695.291
G1 X182.398 Y158.202 E.0134
G1 F15184.069
G1 X182.398 Y158.602 E.0134
G1 F16749.648
G1 X182.398 Y159.002 E.0134
G1 F18000
G1 X182.398 Y159.402 E.0134
G1 X182.398 Y160.598 E.04007
G1 X182.398 Y160.998 E.0134
G1 F16749.648
G1 X182.398 Y161.398 E.0134
G1 F15184.069
G1 X182.398 Y161.798 E.0134
G1 F13695.291
G1 X182.398 Y162.198 E.0134
G1 F12283.313
G1 X182.398 Y162.598 E.0134
G1 F10948.135
G1 X182.398 Y162.998 E.0134
G1 F9689.757
G1 X182.398 Y163.398 E.0134
G1 F8508.179
G1 X181.983 Y163.398 E.01392
G1 F7362.296
G1 X181.583 Y163.398 E.0134
G1 F6337.282
G1 X181.183 Y163.398 E.0134
G1 F5389.068
G1 X180.783 Y163.398 E.0134
G1 F4517.655
G1 X180.383 Y163.398 E.0134
G1 F3723.041
G1 X179.983 Y163.398 E.0134
G1 F3005.227
G1 X179.583 Y163.398 E.0134
G1 F2364.214
G1 X179.183 Y163.398 E.0134
G1 F1800
G1 X178.8 Y163.398 E.01282
M106 S191.25
M106 S255
; FEATURE: Overhang wall
G1 F3000
M204 S5000
G1 X163.2 Y163.398 E.52276
M106 S191.25
M106 S255
; FEATURE: Inner wall
G1 F1800
M204 S8000
G1 X162.818 Y163.398 E.01282
M106 S191.25
M106 S255
G1 F2364.214
G1 X162.418 Y163.398 E.0134
G1 F3005.227
G1 X162.018 Y163.398 E.0134
G1 F3723.041
G1 X161.618 Y163.398 E.0134
G1 F4517.655
G1 X161.218 Y163.398 E.0134
G1 F5389.068
G1 X160.818 Y163.398 E.0134
G1 F6337.282
G1 X160.418 Y163.398 E.0134
G1 F7362.296
G1 X160.018 Y163.398 E.0134
G1 F8508.179
G1 X159.602 Y163.398 E.01392
G1 F9689.757
G1 X159.602 Y162.998 E.0134
G1 F10948.135
G1 X159.602 Y162.598 E.0134
G1 F12283.313
G1 X159.602 Y162.198 E.0134
G1 F13695.291
G1 X159.602 Y161.798 E.0134
G1 F15184.069
G1 X159.602 Y161.398 E.0134
G1 F16749.648
G1 X159.602 Y160.998 E.0134
G1 F18000
G1 X159.602 Y160.598 E.0134
G1 X159.602 Y156.602 E.1339
G1 X162.742 Y156.602 E.10522
; COOLING_NODE: 1
M204 S250
G1 X162.802 Y156.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1838.549
M204 S5000
G1 X162.831 Y156.21 E.00091
G1 F1800
G1 X163.2 Y156.21 E.01145
M106 S191.25
M106 S255
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X178.8 Y156.21 E.52276
M106 S191.25
M106 S255
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X179.169 Y156.21 E.01145
M106 S191.25
M106 S255
G1 F2364.214
G1 X179.569 Y156.21 E.01242
G1 F3005.227
G1 X179.969 Y156.21 E.01242
G1 F3723.041
G1 X180.369 Y156.21 E.01242
G1 F4517.655
G1 X180.769 Y156.21 E.01242
G1 F5389.068
G1 X181.169 Y156.21 E.01242
G1 F5496
G1 X181.569 Y156.21 E.01242
G1 X181.969 Y156.21 E.01242
G1 X182.369 Y156.21 E.01242
G1 X182.79 Y156.21 E.01307
G1 X182.79 Y156.61 E.01242
G1 X182.79 Y157.01 E.01242
G1 X182.79 Y162.99 E.18562
G1 X182.79 Y163.39 E.01242
G1 X182.79 Y163.79 E.01242
G1 X182.369 Y163.79 E.01307
G1 X181.969 Y163.79 E.01242
G1 X181.569 Y163.79 E.01242
G1 X181.169 Y163.79 E.01242
G1 F5389.068
G1 X180.769 Y163.79 E.01242
G1 F4517.655
G1 X180.369 Y163.79 E.01242
G1 F3723.041
G1 X179.969 Y163.79 E.01242
G1 F3005.227
G1 X179.569 Y163.79 E.01242
G1 F2364.214
G1 X179.169 Y163.79 E.01242
G1 F1800
G1 X178.8 Y163.79 E.01145
M106 S191.25
M106 S255
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X163.2 Y163.79 E.52276
M106 S191.25
M106 S255
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X162.831 Y163.79 E.01145
M106 S191.25
M106 S255
G1 F2364.214
G1 X162.431 Y163.79 E.01242
G1 F3005.227
G1 X162.031 Y163.79 E.01242
G1 F3723.041
G1 X161.631 Y163.79 E.01242
G1 F4517.655
G1 X161.231 Y163.79 E.01242
G1 F5389.068
G1 X160.831 Y163.79 E.01242
G1 F5496
G1 X160.431 Y163.79 E.01242
G1 X160.031 Y163.79 E.01242
G1 X159.631 Y163.79 E.01242
G1 X159.21 Y163.79 E.01307
G1 X159.21 Y163.39 E.01242
G1 X159.21 Y162.99 E.01242
G1 X159.21 Y156.21 E.21046
G1 X162.742 Y156.21 E.10963
; WIPE_START
G1 F12000
M204 S8000
G1 X162.831 Y156.21 E-.03388
G1 X163.2 Y156.21 E-.14022
G1 X163.742 Y156.21 E-.2059
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I-.826 J-.894 P1  F60000
G1 X159.767 Y159.881 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.97 Y157.678 E.10441
G1 X161.97 Y161.516 E.12861
G1 X160.253 Y163.233 E.08138
M204 S10000
G1 X162.193 Y163.062 F60000
; FEATURE: Bridge
; LINE_WIDTH: 0.42566
G1 F3000
M204 S8000
G1 X179.638 Y163.062 E.54963
G1 X179.638 Y162.679 E.01206
G1 X162.362 Y162.679 E.54428
G1 X162.362 Y162.296 E.01206
G1 X179.638 Y162.296 E.54428
G1 X179.638 Y161.914 E.01206
G1 X162.362 Y161.914 E.54428
G1 X162.362 Y161.531 E.01206
M73 P78 R2
G1 X179.638 Y161.531 E.54428
G1 X179.638 Y161.148 E.01206
G1 X162.362 Y161.148 E.54428
G1 X162.362 Y160.765 E.01206
G1 X179.638 Y160.765 E.54428
G1 X179.638 Y160.383 E.01206
G1 X162.362 Y160.383 E.54428
G1 X162.362 Y160 E.01206
G1 X179.638 Y160 E.54428
G1 X179.638 Y159.617 E.01206
G1 X162.362 Y159.617 E.54428
G1 X162.362 Y159.235 E.01206
G1 X179.638 Y159.235 E.54428
G1 X179.638 Y158.852 E.01206
G1 X162.362 Y158.852 E.54428
G1 X162.362 Y158.469 E.01206
G1 X179.638 Y158.469 E.54428
G1 X179.638 Y158.086 E.01206
G1 X162.362 Y158.086 E.54428
G1 X162.362 Y157.704 E.01206
G1 X179.638 Y157.704 E.54428
G1 X179.638 Y157.321 E.01206
G1 X162.362 Y157.321 E.54428
G1 X162.362 Y156.938 E.01206
G1 X179.807 Y156.938 E.54963
M106 S191.25
M106 S255
M204 S10000
G1 X179.846 Y158.992 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X181.888 Y156.95 E.09673
G1 X182.05 Y156.95 E.00543
G1 X182.05 Y160.626 E.12318
G1 X179.846 Y162.83 E.10441
; COOLING_NODE: 2
; WIPE_START
G1 X180.554 Y162.122 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I1.055 J-.606 P1  F60000
G1 X174.398 Y151.398 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F8508.15
M204 S8000
G1 X173.983 Y151.398 E.01392
G1 F7362.296
G1 X173.583 Y151.398 E.0134
G1 F6337.282
G1 X173.183 Y151.398 E.0134
G1 F5389.068
G1 X172.783 Y151.398 E.0134
G1 F4517.655
G1 X172.383 Y151.398 E.0134
G1 F3723.041
G1 X171.983 Y151.398 E.0134
G1 F3005.227
G1 X171.583 Y151.398 E.0134
G1 F2364.214
G1 X171.183 Y151.398 E.0134
G1 F1800
G1 X170.8 Y151.398 E.01282
M106 S191.25
M106 S255
; FEATURE: Overhang wall
G1 F3000
M204 S5000
G1 X163.2 Y151.398 E.25468
M106 S191.25
M106 S255
; FEATURE: Inner wall
G1 F1800
M204 S8000
G1 X162.818 Y151.398 E.01282
M106 S191.25
M106 S255
G1 F2364.214
G1 X162.418 Y151.398 E.0134
G1 F3005.227
G1 X162.018 Y151.398 E.0134
G1 F3723.041
G1 X161.618 Y151.398 E.0134
G1 F4517.655
G1 X161.218 Y151.398 E.0134
G1 F5389.068
G1 X160.818 Y151.398 E.0134
G1 F6337.282
G1 X160.418 Y151.398 E.0134
G1 F7362.296
G1 X160.018 Y151.398 E.0134
G1 F8508.179
G1 X159.602 Y151.398 E.01392
G1 F9689.757
G1 X159.602 Y150.998 E.0134
G1 F10948.135
G1 X159.602 Y150.598 E.0134
G1 F12283.313
G1 X159.602 Y150.198 E.0134
G1 F13695.291
G1 X159.602 Y149.798 E.0134
G1 F15184.069
G1 X159.602 Y149.398 E.0134
G1 F16749.648
G1 X159.602 Y148.998 E.0134
G1 F18000
G1 X159.602 Y148.598 E.0134
G1 X159.602 Y147.402 E.04007
G1 X159.602 Y147.002 E.0134
G1 F16749.648
G1 X159.602 Y146.602 E.0134
G1 F15184.069
G1 X159.602 Y146.202 E.0134
G1 F13695.291
G1 X159.602 Y145.802 E.0134
G1 F12283.313
G1 X159.602 Y145.402 E.0134
G1 F10948.135
G1 X159.602 Y145.002 E.0134
G1 F9689.757
G1 X159.602 Y144.602 E.0134
G1 F8508.179
G1 X160.018 Y144.602 E.01392
G1 F7362.296
G1 X160.418 Y144.602 E.0134
G1 F6337.282
G1 X160.818 Y144.602 E.0134
G1 F5389.068
G1 X161.218 Y144.602 E.0134
G1 F4517.655
G1 X161.618 Y144.602 E.0134
G1 F3723.041
G1 X162.018 Y144.602 E.0134
G1 F3005.227
G1 X162.418 Y144.602 E.0134
G1 F2364.214
G1 X162.818 Y144.602 E.0134
G1 F1800
G1 X163.2 Y144.602 E.01282
M106 S191.25
M106 S255
; FEATURE: Overhang wall
G1 F3000
M204 S5000
G1 X170.8 Y144.602 E.25468
M106 S191.25
M106 S255
; FEATURE: Inner wall
G1 F1800
M204 S8000
G1 X171.183 Y144.602 E.01282
M106 S191.25
M106 S255
G1 F2364.214
G1 X171.583 Y144.602 E.0134
G1 F3005.227
G1 X171.983 Y144.602 E.0134
G1 F3723.041
G1 X172.383 Y144.602 E.0134
G1 F4517.655
G1 X172.783 Y144.602 E.0134
G1 F5389.068
G1 X173.183 Y144.602 E.0134
G1 F6337.282
G1 X173.583 Y144.602 E.0134
G1 F7362.296
G1 X173.983 Y144.602 E.0134
G1 F8508.15
G1 X174.398 Y144.602 E.01392
G1 F9689.726
G1 X174.398 Y145.002 E.0134
G1 F10948.103
G1 X174.398 Y145.402 E.0134
G1 F12283.279
G1 X174.398 Y145.802 E.0134
G1 F13695.255
G1 X174.398 Y146.202 E.0134
G1 F15184.031
G1 X174.398 Y146.602 E.0134
G1 F16749.607
G1 X174.398 Y147.002 E.0134
G1 F18000
G1 X174.398 Y147.402 E.0134
G1 X174.398 Y151.338 E.13189
; COOLING_NODE: 2
M204 S250
G1 X174.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5496
M204 S5000
G1 X174.369 Y151.79 E.01307
G1 X173.969 Y151.79 E.01242
G1 X173.569 Y151.79 E.01242
G1 X173.169 Y151.79 E.01242
G1 F5389.068
G1 X172.769 Y151.79 E.01242
G1 F4517.655
G1 X172.369 Y151.79 E.01242
G1 F3723.041
G1 X171.969 Y151.79 E.01242
G1 F3005.227
G1 X171.569 Y151.79 E.01242
G1 F2364.214
G1 X171.169 Y151.79 E.01242
G1 F1800
G1 X170.8 Y151.79 E.01145
M106 S191.25
M106 S255
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X163.2 Y151.79 E.25468
M106 S191.25
M106 S255
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X162.831 Y151.79 E.01145
M106 S191.25
M106 S255
G1 F2364.214
G1 X162.431 Y151.79 E.01242
G1 F3005.227
G1 X162.031 Y151.79 E.01242
G1 F3723.041
G1 X161.631 Y151.79 E.01242
G1 F4517.655
G1 X161.231 Y151.79 E.01242
G1 F5389.068
G1 X160.831 Y151.79 E.01242
G1 F5496
G1 X160.431 Y151.79 E.01242
G1 X160.031 Y151.79 E.01242
G1 X159.631 Y151.79 E.01242
G1 X159.21 Y151.79 E.01307
G1 X159.21 Y151.39 E.01242
G1 X159.21 Y150.99 E.01242
G1 X159.21 Y145.01 E.18562
G1 X159.21 Y144.61 E.01242
G1 X159.21 Y144.21 E.01242
G1 X159.631 Y144.21 E.01307
G1 X160.031 Y144.21 E.01242
G1 X160.431 Y144.21 E.01242
G1 X160.831 Y144.21 E.01242
G1 F5389.068
G1 X161.231 Y144.21 E.01242
G1 F4517.655
G1 X161.631 Y144.21 E.01242
G1 F3723.041
G1 X162.031 Y144.21 E.01242
G1 F3005.227
G1 X162.431 Y144.21 E.01242
G1 F2364.214
G1 X162.831 Y144.21 E.01242
G1 F1800
G1 X163.2 Y144.21 E.01145
M106 S191.25
M106 S255
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X170.8 Y144.21 E.25468
M106 S191.25
M106 S255
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X171.169 Y144.21 E.01145
M106 S191.25
M106 S255
G1 F2364.214
G1 X171.569 Y144.21 E.01242
G1 F3005.227
G1 X171.969 Y144.21 E.01242
G1 F3723.041
G1 X172.369 Y144.21 E.01242
G1 F4517.655
G1 X172.769 Y144.21 E.01242
G1 F5389.068
G1 X173.169 Y144.21 E.01242
G1 F5496
G1 X173.569 Y144.21 E.01242
G1 X173.969 Y144.21 E.01242
G1 X174.369 Y144.21 E.01242
G1 X174.79 Y144.21 E.01307
G1 X174.79 Y144.61 E.01242
G1 X174.79 Y145.01 E.01242
G1 X174.79 Y151.73 E.20859
; WIPE_START
G1 F12000
M204 S8000
G1 X174.369 Y151.79 E-.1616
G1 X173.969 Y151.79 E-.152
G1 X173.794 Y151.79 E-.0664
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I.414 J-1.144 P1  F60000
G1 X172.253 Y151.233 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X174.05 Y149.436 E.08514
M73 P79 R2
G1 X174.05 Y145.598 E.12861
G1 X171.846 Y147.802 E.10441
M204 S10000
G1 X171.807 Y144.938 F60000
; FEATURE: Bridge
; LINE_WIDTH: 0.42566
G1 F3000
M204 S8000
G1 X162.362 Y144.938 E.29757
G1 X162.362 Y145.321 E.01206
G1 X171.638 Y145.321 E.29223
G1 X171.638 Y145.704 E.01206
G1 X162.362 Y145.704 E.29223
G1 X162.362 Y146.086 E.01206
G1 X171.638 Y146.086 E.29223
G1 X171.638 Y146.469 E.01206
G1 X162.362 Y146.469 E.29223
G1 X162.362 Y146.852 E.01206
G1 X171.638 Y146.852 E.29223
G1 X171.638 Y147.234 E.01206
G1 X162.362 Y147.234 E.29223
G1 X162.362 Y147.617 E.01206
G1 X171.638 Y147.617 E.29223
G1 X171.638 Y148 E.01206
G1 X162.362 Y148 E.29223
G1 X162.362 Y148.383 E.01206
G1 X171.638 Y148.383 E.29223
G1 X171.638 Y148.765 E.01206
G1 X162.362 Y148.765 E.29223
G1 X162.362 Y149.148 E.01206
G1 X171.638 Y149.148 E.29223
G1 X171.638 Y149.531 E.01206
G1 X162.362 Y149.531 E.29223
G1 X162.362 Y149.914 E.01206
G1 X171.638 Y149.914 E.29223
G1 X171.638 Y150.296 E.01206
G1 X162.362 Y150.296 E.29223
G1 X162.362 Y150.679 E.01206
G1 X171.638 Y150.679 E.29223
G1 X171.638 Y151.062 E.01206
G1 X162.193 Y151.062 E.29757
M106 S191.25
M204 S10000
G1 X160.739 Y151.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.97 Y150.002 E.05834
G1 X161.97 Y146.164 E.12861
G1 X159.767 Y148.367 E.10441
; WIPE_START
G1 X160.474 Y147.66 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z7.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 37/45
; update layer progress
M73 L37
M991 S0 P36 ;notify layer change
M106 S201.45
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X190.398 Y168.602 F60000
G1 Z7.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X190.398 Y175.398 E.22773
G1 X159.602 Y175.398 E1.03198
G1 X159.602 Y168.602 E.22773
G1 X190.338 Y168.602 E1.02997
; COOLING_NODE: 0
M204 S250
G1 X190.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5631
M204 S5000
G1 X190.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.98027
G1 X159.21 Y168.21 E.23529
G1 X190.73 Y168.21 E.97841
; WIPE_START
G1 F12000
M204 S8000
G1 X190.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I-1.186 J-.274 P1  F60000
G1 X190.233 Y171.395 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X188.03 Y169.192 E.10441
G1 X188.03 Y173.03 E.12861
G1 X190.233 Y175.233 E.10441
M204 S10000
G1 X187.807 Y169.572 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4209
G1 F15000
M204 S8000
G1 X187.17 Y168.935 E.02804
G1 X186.636 Y168.935 E.01663
G1 X187.638 Y169.937 E.04409
G1 X187.638 Y170.472 E.01663
G1 X186.101 Y168.935 E.06761
G1 X185.566 Y168.935 E.01663
G1 X187.638 Y171.006 E.09113
G1 X187.638 Y171.541 E.01663
G1 X185.032 Y168.935 E.11466
G1 X184.497 Y168.935 E.01663
G1 X187.638 Y172.075 E.13818
G1 X187.638 Y172.61 E.01663
G1 X183.963 Y168.935 E.1617
G1 X183.428 Y168.935 E.01663
G1 X187.638 Y173.145 E.18522
G1 X187.638 Y173.679 E.01663
G1 X182.894 Y168.935 E.20874
G1 X182.359 Y168.935 E.01663
G1 X187.638 Y174.214 E.23226
G1 X187.638 Y174.748 E.01663
G1 X181.825 Y168.935 E.25579
G1 X181.29 Y168.935 E.01663
G1 X187.42 Y175.065 E.26972
G1 X186.885 Y175.065 E.01663
G1 X180.756 Y168.935 E.26972
G1 X180.221 Y168.935 E.01663
G1 X186.351 Y175.065 E.26972
G1 X185.816 Y175.065 E.01663
G1 X179.686 Y168.935 E.26972
G1 X179.152 Y168.935 E.01663
G1 X185.281 Y175.065 E.26972
G1 X184.747 Y175.065 E.01663
G1 X178.617 Y168.935 E.26972
G1 X178.083 Y168.935 E.01663
G1 X184.212 Y175.065 E.26972
G1 X183.678 Y175.065 E.01663
G1 X177.548 Y168.935 E.26972
G1 X177.014 Y168.935 E.01663
G1 X183.143 Y175.065 E.26972
G1 X182.609 Y175.065 E.01663
G1 X176.479 Y168.935 E.26972
G1 X175.945 Y168.935 E.01663
G1 X182.074 Y175.065 E.26972
G1 X181.54 Y175.065 E.01663
G1 X175.41 Y168.935 E.26972
G1 X174.876 Y168.935 E.01663
G1 X181.005 Y175.065 E.26972
G1 X180.471 Y175.065 E.01663
G1 X174.341 Y168.935 E.26972
G1 X173.806 Y168.935 E.01663
G1 X179.936 Y175.065 E.26972
G1 X179.401 Y175.065 E.01663
G1 X173.272 Y168.935 E.26972
M73 P80 R2
G1 X172.737 Y168.935 E.01663
G1 X178.867 Y175.065 E.26972
G1 X178.332 Y175.065 E.01663
G1 X172.203 Y168.935 E.26972
G1 X171.668 Y168.935 E.01663
G1 X177.798 Y175.065 E.26972
G1 X177.263 Y175.065 E.01663
G1 X171.134 Y168.935 E.26972
G1 X170.599 Y168.935 E.01663
G1 X176.729 Y175.065 E.26972
G1 X176.194 Y175.065 E.01663
G1 X170.065 Y168.935 E.26972
G1 X169.53 Y168.935 E.01663
G1 X175.66 Y175.065 E.26972
G1 X175.125 Y175.065 E.01663
G1 X168.996 Y168.935 E.26972
G1 X168.461 Y168.935 E.01663
G1 X174.591 Y175.065 E.26972
G1 X174.056 Y175.065 E.01663
G1 X167.926 Y168.935 E.26972
G1 X167.392 Y168.935 E.01663
G1 X173.522 Y175.065 E.26972
G1 X172.987 Y175.065 E.01663
G1 X166.857 Y168.935 E.26972
G1 X166.323 Y168.935 E.01663
G1 X172.452 Y175.065 E.26972
G1 X171.918 Y175.065 E.01663
G1 X165.788 Y168.935 E.26972
G1 X165.254 Y168.935 E.01663
G1 X171.383 Y175.065 E.26972
G1 X170.849 Y175.065 E.01663
G1 X164.719 Y168.935 E.26972
G1 X164.185 Y168.935 E.01663
G1 X170.314 Y175.065 E.26972
G1 X169.78 Y175.065 E.01663
G1 X163.65 Y168.935 E.26972
G1 X163.116 Y168.935 E.01663
G1 X169.245 Y175.065 E.26972
G1 X168.711 Y175.065 E.01663
G1 X162.581 Y168.935 E.26972
G1 X162.362 Y168.935 E.0068
G1 X162.362 Y169.251 E.00983
G1 X168.176 Y175.065 E.25582
G1 X167.642 Y175.065 E.01663
G1 X162.362 Y169.786 E.23229
G1 X162.362 Y170.32 E.01663
G1 X167.107 Y175.065 E.20877
G1 X166.572 Y175.065 E.01663
G1 X162.362 Y170.855 E.18525
G1 X162.362 Y171.389 E.01663
G1 X166.038 Y175.065 E.16173
G1 X165.503 Y175.065 E.01663
G1 X162.362 Y171.924 E.13821
G1 X162.362 Y172.458 E.01663
G1 X164.969 Y175.065 E.11469
G1 X164.434 Y175.065 E.01663
G1 X162.362 Y172.993 E.09117
G1 X162.362 Y173.528 E.01663
G1 X163.9 Y175.065 E.06764
G1 X163.365 Y175.065 E.01663
G1 X162.362 Y174.062 E.04412
G1 X162.362 Y174.597 E.01663
G1 X163 Y175.234 E.02807
M204 S10000
G1 X162.154 Y174.019 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X159.95 Y171.816 E.10441
G1 X159.95 Y168.95 E.09603
G1 X160.922 Y168.95 E.03258
G1 X162.154 Y170.181 E.05834
; COOLING_NODE: 1
; WIPE_START
G1 X161.446 Y169.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I.339 J1.169 P1  F60000
G1 X182.398 Y163.398 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X159.602 Y163.398 E.7639
G1 X159.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.7639
G1 X182.398 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X182.79 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5631
M204 S5000
G1 X159.21 Y163.79 E.73194
G1 X159.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.73194
G1 X182.79 Y163.73 E.23343
M204 S10000
G1 X182.071 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X180.03 Y161.192 E.09673
G1 X180.03 Y157.354 E.12861
G1 X182.233 Y159.557 E.10441
M204 S10000
G1 X179.807 Y157.573 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42119
G1 F15000
M204 S8000
G1 X179.169 Y156.935 E.02808
G1 X178.635 Y156.935 E.01666
G1 X179.638 Y157.938 E.04417
G1 X179.638 Y158.473 E.01666
G1 X178.1 Y156.935 E.06773
G1 X177.565 Y156.935 E.01666
G1 X179.638 Y159.008 E.09129
G1 X179.638 Y159.543 E.01666
G1 X177.03 Y156.935 E.11484
G1 X176.495 Y156.935 E.01666
G1 X179.638 Y160.078 E.1384
G1 X179.638 Y160.613 E.01666
G1 X175.96 Y156.935 E.16196
G1 X175.425 Y156.935 E.01666
G1 X179.638 Y161.148 E.18552
G1 X179.638 Y161.683 E.01666
G1 X174.89 Y156.935 E.20907
G1 X174.355 Y156.935 E.01666
G1 X179.638 Y162.218 E.23263
G1 X179.638 Y162.753 E.01666
G1 X173.82 Y156.935 E.25619
G1 X173.285 Y156.935 E.01666
G1 X179.415 Y163.065 E.26993
G1 X178.88 Y163.065 E.01666
G1 X172.75 Y156.935 E.26993
G1 X172.215 Y156.935 E.01666
G1 X178.345 Y163.065 E.26993
G1 X177.81 Y163.065 E.01666
G1 X171.68 Y156.935 E.26993
G1 X171.145 Y156.935 E.01666
G1 X177.275 Y163.065 E.26993
G1 X176.74 Y163.065 E.01666
G1 X170.61 Y156.935 E.26993
G1 X170.075 Y156.935 E.01666
G1 X176.205 Y163.065 E.26993
G1 X175.67 Y163.065 E.01666
G1 X169.54 Y156.935 E.26993
G1 X169.005 Y156.935 E.01666
G1 X175.135 Y163.065 E.26993
G1 X174.6 Y163.065 E.01666
G1 X168.47 Y156.935 E.26993
G1 X167.935 Y156.935 E.01666
G1 X174.065 Y163.065 E.26993
G1 X173.53 Y163.065 E.01666
G1 X167.4 Y156.935 E.26993
G1 X166.866 Y156.935 E.01666
G1 X172.995 Y163.065 E.26993
G1 X172.46 Y163.065 E.01666
G1 X166.331 Y156.935 E.26993
G1 X165.796 Y156.935 E.01666
G1 X171.925 Y163.065 E.26993
G1 X171.39 Y163.065 E.01666
G1 X165.261 Y156.935 E.26993
G1 X164.726 Y156.935 E.01666
G1 X170.855 Y163.065 E.26993
G1 X170.32 Y163.065 E.01666
G1 X164.191 Y156.935 E.26993
G1 X163.656 Y156.935 E.01666
G1 X169.785 Y163.065 E.26993
G1 X169.25 Y163.065 E.01666
G1 X163.121 Y156.935 E.26993
G1 X162.586 Y156.935 E.01666
G1 X168.715 Y163.065 E.26993
G1 X168.181 Y163.065 E.01666
G1 X162.362 Y157.247 E.25621
G1 X162.362 Y157.782 E.01666
G1 X167.646 Y163.065 E.23265
G1 X167.111 Y163.065 E.01666
G1 X162.362 Y158.317 E.20909
G1 X162.362 Y158.852 E.01666
G1 X166.576 Y163.065 E.18554
G1 X166.041 Y163.065 E.01666
G1 X162.362 Y159.387 E.16198
G1 X162.362 Y159.922 E.01666
G1 X165.506 Y163.065 E.13842
G1 X164.971 Y163.065 E.01666
G1 X162.362 Y160.456 E.11486
G1 X162.362 Y160.991 E.01666
G1 X164.436 Y163.065 E.09131
G1 X163.901 Y163.065 E.01666
G1 X162.362 Y161.526 E.06775
G1 X162.362 Y162.061 E.01666
G1 X163.366 Y163.065 E.04419
G1 X162.831 Y163.065 E.01666
G1 X162.193 Y162.427 E.0281
M204 S10000
G1 X162.154 Y162.505 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X159.95 Y160.302 E.10441
G1 X159.95 Y156.95 E.11232
G1 X160.436 Y156.95 E.01629
G1 X162.154 Y158.668 E.08138
; COOLING_NODE: 2
; WIPE_START
G1 X161.446 Y157.96 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I.55 J1.086 P1  F60000
G1 X174.398 Y151.398 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X159.602 Y151.398 E.49581
G1 X159.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.49581
G1 X174.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5631
M204 S5000
M73 P81 R2
G1 X159.21 Y151.79 E.48362
G1 X159.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.48362
G1 X174.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X173.79 Y151.734 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I1.184 J.281 P1  F60000
G1 X173.909 Y151.233 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X172.03 Y149.354 E.08906
G1 X172.03 Y145.516 E.12861
G1 X174.233 Y147.719 E.10441
M204 S10000
G1 X171.807 Y145.574 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42177
G1 F15000
M204 S8000
G1 X171.168 Y144.935 E.02818
G1 X170.632 Y144.935 E.01671
G1 X171.638 Y145.94 E.04433
G1 X171.638 Y146.476 E.01671
G1 X170.097 Y144.935 E.06796
G1 X169.561 Y144.935 E.01671
G1 X171.638 Y147.012 E.09159
G1 X171.638 Y147.548 E.01671
G1 X169.025 Y144.935 E.11522
G1 X168.489 Y144.935 E.01671
G1 X171.638 Y148.083 E.13885
G1 X171.638 Y148.619 E.01671
G1 X167.954 Y144.935 E.16248
G1 X167.418 Y144.935 E.01671
G1 X171.638 Y149.155 E.18611
G1 X171.638 Y149.691 E.01671
G1 X166.882 Y144.935 E.20974
G1 X166.346 Y144.935 E.01671
G1 X171.638 Y150.227 E.23337
G1 X171.638 Y150.762 E.01671
G1 X165.811 Y144.935 E.257
G1 X165.275 Y144.935 E.01671
G1 X171.404 Y151.065 E.27034
G1 X170.868 Y151.065 E.01671
G1 X164.739 Y144.935 E.27034
G1 X164.203 Y144.935 E.01671
G1 X170.333 Y151.065 E.27034
G1 X169.797 Y151.065 E.01671
G1 X163.667 Y144.935 E.27034
G1 X163.132 Y144.935 E.01671
G1 X169.261 Y151.065 E.27034
G1 X168.725 Y151.065 E.01671
G1 X162.596 Y144.935 E.27034
G1 X162.362 Y144.935 E.00728
G1 X162.362 Y145.238 E.00943
G1 X168.19 Y151.065 E.257
G1 X167.654 Y151.065 E.01671
G1 X162.362 Y145.773 E.23337
G1 X162.362 Y146.309 E.01671
G1 X167.118 Y151.065 E.20974
G1 X166.582 Y151.065 E.01671
G1 X162.362 Y146.845 E.18611
G1 X162.362 Y147.381 E.01671
G1 X166.047 Y151.065 E.16248
G1 X165.511 Y151.065 E.01671
G1 X162.362 Y147.916 E.13885
G1 X162.362 Y148.452 E.01671
G1 X164.975 Y151.065 E.11522
G1 X164.439 Y151.065 E.01671
G1 X162.362 Y148.988 E.09159
G1 X162.362 Y149.524 E.01671
G1 X163.903 Y151.065 E.06796
G1 X163.368 Y151.065 E.01671
G1 X162.362 Y150.06 E.04433
G1 X162.362 Y150.595 E.01671
G1 X163.002 Y151.234 E.02819
M204 S10000
G1 X162.154 Y150.992 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X159.95 Y148.788 E.10441
G1 X159.95 Y144.95 E.12861
G1 X162.154 Y147.154 E.10441
; WIPE_START
G1 X161.446 Y146.446 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z7.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 38/45
; update layer progress
M73 L38
M991 S0 P37 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X190.398 Y168.602 F60000
G1 Z7.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X190.398 Y175.398 E.22773
G1 X159.602 Y175.398 E1.03198
G1 X159.602 Y168.602 E.22773
G1 X190.338 Y168.602 E1.02997
; COOLING_NODE: 0
M204 S250
G1 X190.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5771
M204 S5000
G1 X190.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.98027
G1 X159.21 Y168.21 E.23529
G1 X190.73 Y168.21 E.97841
; WIPE_START
G1 F12000
M204 S8000
G1 X190.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I-.517 J-1.102 P1  F60000
G1 X187.118 Y170.909 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X189.078 Y168.95 E.09284
G1 X190.05 Y168.95 E.03258
G1 X190.05 Y171.816 E.09603
G1 X187.118 Y174.747 E.13892
M204 S10000
G1 X186.269 Y175.234 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42274
G1 F15000
M204 S8000
G1 X186.91 Y174.594 E.02834
G1 X186.91 Y174.056 E.01679
G1 X185.901 Y175.065 E.04459
G1 X185.364 Y175.065 E.01679
G1 X186.91 Y173.519 E.06834
G1 X186.91 Y172.982 E.01679
G1 X184.827 Y175.065 E.09209
G1 X184.29 Y175.065 E.01679
G1 X186.91 Y172.445 E.11584
G1 X186.91 Y171.908 E.01679
G1 X183.753 Y175.065 E.13959
G1 X183.215 Y175.065 E.01679
G1 X186.91 Y171.371 E.16335
G1 X186.91 Y170.834 E.01679
G1 X182.678 Y175.065 E.1871
G1 X182.141 Y175.065 E.01679
G1 X186.91 Y170.296 E.21085
G1 X186.91 Y169.759 E.01679
G1 X181.604 Y175.065 E.2346
G1 X181.067 Y175.065 E.01679
G1 X186.91 Y169.222 E.25835
G1 X186.91 Y168.935 E.00897
G1 X186.659 Y168.935 E.00783
G1 X180.53 Y175.065 E.27103
G1 X179.992 Y175.065 E.01679
G1 X186.122 Y168.935 E.27103
G1 X185.585 Y168.935 E.01679
G1 X179.455 Y175.065 E.27103
G1 X178.918 Y175.065 E.01679
G1 X185.048 Y168.935 E.27103
G1 X184.511 Y168.935 E.01679
G1 X178.381 Y175.065 E.27103
G1 X177.844 Y175.065 E.01679
G1 X183.973 Y168.935 E.27103
G1 X183.436 Y168.935 E.01679
G1 X177.307 Y175.065 E.27103
G1 X176.77 Y175.065 E.01679
G1 X182.899 Y168.935 E.27103
G1 X182.362 Y168.935 E.01679
G1 X176.232 Y175.065 E.27103
G1 X175.695 Y175.065 E.01679
G1 X181.825 Y168.935 E.27103
G1 X181.288 Y168.935 E.01679
G1 X175.158 Y175.065 E.27103
G1 X174.621 Y175.065 E.01679
G1 X180.751 Y168.935 E.27103
G1 X180.213 Y168.935 E.01679
G1 X174.084 Y175.065 E.27103
G1 X173.547 Y175.065 E.01679
G1 X179.676 Y168.935 E.27103
G1 X179.139 Y168.935 E.01679
G1 X173.01 Y175.065 E.27103
G1 X172.472 Y175.065 E.01679
G1 X178.602 Y168.935 E.27103
G1 X178.065 Y168.935 E.01679
G1 X171.935 Y175.065 E.27103
G1 X171.398 Y175.065 E.01679
G1 X177.528 Y168.935 E.27103
G1 X176.991 Y168.935 E.01679
G1 X170.861 Y175.065 E.27103
G1 X170.324 Y175.065 E.01679
G1 X176.453 Y168.935 E.27103
G1 X175.916 Y168.935 E.01679
G1 X169.787 Y175.065 E.27103
G1 X169.25 Y175.065 E.01679
G1 X175.379 Y168.935 E.27103
G1 X174.842 Y168.935 E.01679
G1 X168.712 Y175.065 E.27103
G1 X168.175 Y175.065 E.01679
G1 X174.305 Y168.935 E.27103
G1 X173.768 Y168.935 E.01679
G1 X167.638 Y175.065 E.27103
G1 X167.101 Y175.065 E.01679
G1 X173.231 Y168.935 E.27103
G1 X172.693 Y168.935 E.01679
G1 X166.564 Y175.065 E.27103
G1 X166.027 Y175.065 E.01679
M73 P82 R2
G1 X172.156 Y168.935 E.27103
G1 X171.619 Y168.935 E.01679
G1 X165.49 Y175.065 E.27103
G1 X164.952 Y175.065 E.01679
G1 X171.082 Y168.935 E.27103
G1 X170.545 Y168.935 E.01679
G1 X164.415 Y175.065 E.27103
G1 X163.878 Y175.065 E.01679
G1 X170.008 Y168.935 E.27103
G1 X169.47 Y168.935 E.01679
G1 X163.341 Y175.065 E.27103
G1 X163.091 Y175.065 E.00783
G1 X163.091 Y174.778 E.00896
G1 X168.933 Y168.935 E.25835
G1 X168.396 Y168.935 E.01679
G1 X163.091 Y174.241 E.2346
G1 X163.091 Y173.704 E.01679
G1 X167.859 Y168.935 E.21085
G1 X167.322 Y168.935 E.01679
G1 X163.091 Y173.167 E.1871
G1 X163.091 Y172.629 E.01679
G1 X166.785 Y168.935 E.16335
G1 X166.248 Y168.935 E.01679
G1 X163.091 Y172.092 E.1396
G1 X163.091 Y171.555 E.01679
G1 X165.71 Y168.935 E.11585
G1 X165.173 Y168.935 E.01679
G1 X163.091 Y171.018 E.0921
G1 X163.091 Y170.481 E.01679
G1 X164.636 Y168.935 E.06834
G1 X164.099 Y168.935 E.01679
G1 X163.091 Y169.944 E.04459
G1 X163.091 Y169.407 E.01679
G1 X163.732 Y168.766 E.02835
M204 S10000
G1 X159.767 Y171.395 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X162.212 Y168.95 E.11585
G1 X162.698 Y168.95 E.01631
G1 X162.698 Y172.302 E.1123
G1 X159.767 Y175.233 E.13892
; COOLING_NODE: 1
; WIPE_START
G1 X160.474 Y174.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I.551 J1.085 P1  F60000
G1 X182.398 Y163.398 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X159.602 Y163.398 E.7639
G1 X159.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.7639
G1 X182.398 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X182.79 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5771
M204 S5000
G1 X159.21 Y163.79 E.73194
G1 X159.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.73194
G1 X182.79 Y163.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X181.79 Y163.733 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I.253 J-1.19 P1  F60000
G1 X179.443 Y163.233 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X182.05 Y160.626 E.12353
G1 X182.05 Y156.95 E.12318
G1 X181.888 Y156.95 E.00543
G1 X179.118 Y159.72 E.13124
M204 S10000
G1 X178.267 Y163.234 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4237
G1 F15000
M204 S8000
G1 X178.91 Y162.591 E.0285
G1 X178.91 Y162.053 E.01688
G1 X177.898 Y163.065 E.04485
G1 X177.359 Y163.065 E.01688
G1 X178.91 Y161.514 E.06872
G1 X178.91 Y160.976 E.01688
G1 X176.821 Y163.065 E.0926
G1 X176.282 Y163.065 E.01688
G1 X178.91 Y160.437 E.11647
G1 X178.91 Y159.899 E.01688
G1 X175.744 Y163.065 E.14034
G1 X175.205 Y163.065 E.01688
G1 X178.91 Y159.36 E.16421
G1 X178.91 Y158.822 E.01688
G1 X174.667 Y163.065 E.18808
G1 X174.128 Y163.065 E.01688
G1 X178.91 Y158.283 E.21195
G1 X178.91 Y157.745 E.01688
G1 X173.59 Y163.065 E.23582
G1 X173.051 Y163.065 E.01688
G1 X178.91 Y157.206 E.25969
G1 X178.91 Y156.935 E.0085
G1 X178.642 Y156.935 E.00838
G1 X172.513 Y163.065 E.27172
G1 X171.974 Y163.065 E.01688
G1 X178.104 Y156.935 E.27172
G1 X177.565 Y156.935 E.01688
G1 X171.436 Y163.065 E.27172
G1 X170.897 Y163.065 E.01688
G1 X177.027 Y156.935 E.27172
G1 X176.488 Y156.935 E.01688
G1 X170.359 Y163.065 E.27172
G1 X169.82 Y163.065 E.01688
G1 X175.95 Y156.935 E.27172
G1 X175.411 Y156.935 E.01688
G1 X169.282 Y163.065 E.27172
G1 X168.743 Y163.065 E.01688
G1 X174.873 Y156.935 E.27172
G1 X174.334 Y156.935 E.01688
G1 X168.205 Y163.065 E.27172
G1 X167.666 Y163.065 E.01688
G1 X173.796 Y156.935 E.27172
G1 X173.257 Y156.935 E.01688
G1 X167.128 Y163.065 E.27172
G1 X166.589 Y163.065 E.01688
G1 X172.719 Y156.935 E.27172
G1 X172.18 Y156.935 E.01688
G1 X166.051 Y163.065 E.27172
G1 X165.512 Y163.065 E.01688
G1 X171.642 Y156.935 E.27172
G1 X171.103 Y156.935 E.01688
G1 X164.974 Y163.065 E.27172
G1 X164.435 Y163.065 E.01688
G1 X170.565 Y156.935 E.27172
G1 X170.026 Y156.935 E.01688
G1 X163.897 Y163.065 E.27172
G1 X163.358 Y163.065 E.01688
G1 X169.488 Y156.935 E.27172
G1 X168.949 Y156.935 E.01688
G1 X163.09 Y162.794 E.25971
G1 X163.09 Y162.255 E.01688
G1 X168.411 Y156.935 E.23584
G1 X167.872 Y156.935 E.01688
G1 X163.09 Y161.717 E.21197
G1 X163.09 Y161.178 E.01688
G1 X167.334 Y156.935 E.18809
G1 X166.795 Y156.935 E.01688
G1 X163.09 Y160.64 E.16422
G1 X163.09 Y160.101 E.01688
G1 X166.257 Y156.935 E.14035
G1 X165.718 Y156.935 E.01688
G1 X163.091 Y159.563 E.11648
G1 X163.091 Y159.024 E.01688
G1 X165.18 Y156.935 E.09261
G1 X164.641 Y156.935 E.01688
G1 X163.091 Y158.486 E.06874
G1 X163.091 Y157.947 E.01688
G1 X164.103 Y156.935 E.04487
G1 X163.564 Y156.935 E.01688
G1 X162.921 Y157.579 E.02852
M204 S10000
G1 X159.767 Y159.881 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X162.698 Y156.95 E.1389
G1 X162.698 Y160.788 E.12859
G1 X160.253 Y163.233 E.11588
; COOLING_NODE: 2
; WIPE_START
G1 X160.96 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I.776 J.937 P1  F60000
G1 X174.398 Y151.398 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X159.602 Y151.398 E.49581
G1 X159.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.49581
G1 X174.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5771
M204 S5000
G1 X159.21 Y151.79 E.48362
G1 X159.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.48362
G1 X174.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X173.79 Y151.734 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I.377 J-1.157 P1  F60000
G1 X172.253 Y151.233 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X174.05 Y149.436 E.08514
G1 X174.05 Y145.598 E.12861
G1 X171.118 Y148.53 E.13892
M204 S10000
G1 X170.262 Y151.234 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42574
G1 F15000
M204 S8000
G1 X170.91 Y150.587 E.02885
G1 X170.91 Y150.046 E.01706
G1 X169.89 Y151.065 E.04541
G1 X169.349 Y151.065 E.01706
G1 X170.91 Y149.504 E.06954
G1 X170.91 Y148.963 E.01706
G1 X168.808 Y151.065 E.09367
G1 X168.266 Y151.065 E.01706
G1 X170.91 Y148.422 E.1178
G1 X170.91 Y147.88 E.01706
M73 P83 R2
G1 X167.725 Y151.065 E.14193
G1 X167.184 Y151.065 E.01706
G1 X170.91 Y147.339 E.16605
G1 X170.91 Y146.797 E.01706
G1 X166.642 Y151.065 E.19018
G1 X166.101 Y151.065 E.01706
G1 X170.91 Y146.256 E.21431
G1 X170.91 Y145.715 E.01706
G1 X165.559 Y151.065 E.23844
G1 X165.018 Y151.065 E.01706
G1 X170.91 Y145.173 E.26256
G1 X170.91 Y144.935 E.0075
G1 X170.606 Y144.935 E.00956
G1 X164.477 Y151.065 E.27317
G1 X163.935 Y151.065 E.01706
G1 X170.065 Y144.935 E.27317
G1 X169.523 Y144.935 E.01706
G1 X163.394 Y151.065 E.27317
G1 X163.091 Y151.065 E.00956
G1 X163.091 Y150.827 E.0075
G1 X168.982 Y144.935 E.26256
G1 X168.441 Y144.935 E.01706
G1 X163.091 Y150.285 E.23844
G1 X163.091 Y149.744 E.01706
G1 X167.899 Y144.935 E.21431
G1 X167.358 Y144.935 E.01706
G1 X163.091 Y149.203 E.19018
G1 X163.091 Y148.661 E.01706
G1 X166.816 Y144.935 E.16605
G1 X166.275 Y144.935 E.01706
G1 X163.091 Y148.12 E.14192
G1 X163.091 Y147.578 E.01706
G1 X165.734 Y144.935 E.1178
G1 X165.192 Y144.935 E.01706
G1 X163.091 Y147.037 E.09367
G1 X163.091 Y146.496 E.01706
G1 X164.651 Y144.935 E.06954
G1 X164.109 Y144.935 E.01706
G1 X163.091 Y145.954 E.04541
G1 X163.091 Y145.413 E.01706
G1 X163.738 Y144.766 E.02885
M204 S10000
G1 X159.767 Y148.367 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X162.698 Y145.436 E.13892
G1 X162.698 Y149.274 E.12861
G1 X160.739 Y151.233 E.09285
; WIPE_START
G1 X161.446 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 39/45
; update layer progress
M73 L39
M991 S0 P38 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X190.398 Y168.602 F60000
G1 Z7.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F9436
M204 S8000
G1 X190.398 Y175.398 E.22773
G1 X159.602 Y175.398 E1.03198
G1 X159.602 Y168.602 E.22773
G1 X190.338 Y168.602 E1.02997
; COOLING_NODE: 0
M204 S250
G1 X190.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5903
M204 S5000
G1 X190.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.98027
G1 X159.21 Y168.21 E.23529
G1 X190.73 Y168.21 E.97841
; WIPE_START
G1 F12000
M204 S8000
G1 X190.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I-1.186 J-.274 P1  F60000
G1 X190.233 Y171.395 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9436
M204 S8000
G1 X187.788 Y168.95 E.11586
G1 X183.95 Y168.95 E.12861
G1 X190.05 Y175.05 E.28906
G1 X186.212 Y175.05 E.12861
G1 X180.112 Y168.95 E.28906
G1 X176.274 Y168.95 E.12861
G1 X182.374 Y175.05 E.28906
G1 X178.536 Y175.05 E.12861
G1 X172.436 Y168.95 E.28906
G1 X168.598 Y168.95 E.12861
G1 X174.698 Y175.05 E.28906
G1 X170.86 Y175.05 E.12861
G1 X164.76 Y168.95 E.28906
G1 X160.922 Y168.95 E.12861
G1 X167.022 Y175.05 E.28906
G1 X163.184 Y175.05 E.12861
G1 X159.767 Y171.633 E.16193
; COOLING_NODE: 1
; WIPE_START
G1 F18423.913
G1 X160.474 Y172.34 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I.46 J1.127 P1  F60000
G1 X182.398 Y163.398 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F9436
M204 S8000
G1 X159.602 Y163.398 E.7639
G1 X159.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.7639
G1 X182.398 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X182.79 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5903
M204 S5000
G1 X159.21 Y163.79 E.73194
G1 X159.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.73194
G1 X182.79 Y163.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X181.79 Y163.733 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I1.21 J.128 P1  F60000
G1 X182.233 Y159.557 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9436
M204 S8000
G1 X179.626 Y156.95 E.12354
G1 X175.788 Y156.95 E.12861
G1 X181.888 Y163.05 E.28906
G1 X178.05 Y163.05 E.12861
G1 X171.95 Y156.95 E.28906
G1 X168.112 Y156.95 E.12861
G1 X174.212 Y163.05 E.28906
G1 X170.374 Y163.05 E.12861
M73 P83 R1
G1 X164.274 Y156.95 E.28906
G1 X160.436 Y156.95 E.12861
G1 X166.536 Y163.05 E.28906
G1 X162.698 Y163.05 E.12861
G1 X159.767 Y160.119 E.13889
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X160.474 Y160.826 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I.682 J1.008 P1  F60000
G1 X174.398 Y151.398 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F9436
M204 S8000
G1 X159.602 Y151.398 E.49581
G1 X159.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.49581
G1 X174.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5903
M204 S5000
G1 X159.21 Y151.79 E.48362
G1 X159.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.48362
G1 X174.79 Y151.73 E.23343
; WIPE_START
M73 P84 R1
G1 F12000
M204 S8000
G1 X173.79 Y151.734 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I1.21 J.133 P1  F60000
G1 X174.233 Y147.719 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9436
M204 S8000
G1 X171.464 Y144.95 E.13122
G1 X167.626 Y144.95 E.12861
G1 X173.726 Y151.05 E.28906
G1 X169.888 Y151.05 E.12861
G1 X163.788 Y144.95 E.28906
G1 X159.95 Y144.95 E.12861
G1 X166.05 Y151.05 E.28906
G1 X162.212 Y151.05 E.12861
G1 X159.767 Y148.605 E.11586
; WIPE_START
G1 F18423.913
G1 X160.474 Y149.312 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z8.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 40/45
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X190.398 Y168.602 F60000
G1 Z8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X190.398 Y175.398 E.22773
G1 X159.602 Y175.398 E1.03198
G1 X159.602 Y168.602 E.22773
G1 X190.338 Y168.602 E1.02997
; COOLING_NODE: 0
M204 S250
G1 X190.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6022
M204 S5000
G1 X190.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.98027
G1 X159.21 Y168.21 E.23529
G1 X190.73 Y168.21 E.97841
; WIPE_START
G1 F12000
M204 S8000
G1 X190.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I-1.208 J-.15 P1  F60000
G1 X190.035 Y174.876 Z8.4
G1 Z8
G1 E.4 F1800
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.398069
G1 F3000;_EXTRUDE_SET_SPEED
M204 S8000
G1 X190.008 Y175.008 E.00394
G1 X189.876 Y175.035 E.00394
G1 X160.124 Y175.035 E.86981
G1 X159.992 Y175.008 E.00394
G1 X159.965 Y174.876 E.00394
G1 X159.965 Y169.124 E.16816
G1 X159.992 Y168.992 E.00394
G1 X160.124 Y168.965 E.00394
G1 X189.876 Y168.965 E.86981
G1 X190.008 Y168.992 E.00394
G1 X190.035 Y169.124 E.00394
G1 X190.035 Y174.816 E.1664
; Slow Down End
M204 S10000
G1 X187.01 Y174.856 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X189.673 Y172.193 E.12617
G1 X189.673 Y169.328 E.09603
G1 X188.7 Y169.328 E.03258
G1 X183.355 Y174.673 E.2533
G1 X179.517 Y174.673 E.12861
G1 X184.862 Y169.328 E.2533
G1 X181.024 Y169.328 E.12861
G1 X175.679 Y174.673 E.2533
G1 X171.841 Y174.673 E.12861
G1 X177.186 Y169.328 E.2533
G1 X173.348 Y169.328 E.12861
G1 X168.003 Y174.673 E.2533
G1 X164.165 Y174.673 E.12861
G1 X169.51 Y169.328 E.2533
G1 X165.672 Y169.328 E.12861
G1 X160.327 Y174.672 E.2533
G1 X160.327 Y170.835 E.12861
G1 X162.018 Y169.144 E.0801
; COOLING_NODE: 1
; WIPE_START
G1 X161.311 Y169.851 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I.356 J1.164 P1  F60000
G1 X182.398 Y163.398 Z8.4
G1 Z8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X159.602 Y163.398 E.7639
G1 X159.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.7639
G1 X182.398 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X182.79 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6022
M204 S5000
G1 X159.21 Y163.79 E.73194
G1 X159.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.73194
G1 X182.79 Y163.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X181.79 Y163.733 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I1.165 J.35 P1  F60000
G1 X182.008 Y163.008 Z8.4
G1 Z8
G1 E.4 F1800
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.399391
G1 F3000;_EXTRUDE_SET_SPEED
M204 S8000
G1 X181.876 Y163.035 E.00395
G1 X160.124 Y163.035 E.63829
G1 X159.992 Y163.008 E.00395
G1 X159.965 Y162.876 E.00395
G1 X159.965 Y157.124 E.16878
G1 X159.992 Y156.992 E.00395
G1 X160.124 Y156.965 E.00395
G1 X181.876 Y156.965 E.63829
G1 X182.008 Y156.992 E.00395
G1 X182.035 Y157.124 E.00395
G1 X182.035 Y162.876 E.16878
M73 P85 R1
G1 X182.02 Y162.949 E.00219
; Slow Down End
M204 S10000
G1 X179.82 Y162.856 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X181.673 Y161.003 E.08778
G1 X181.673 Y157.328 E.12318
G1 X181.51 Y157.328 E.00543
G1 X176.165 Y162.673 E.2533
G1 X172.327 Y162.673 E.12861
G1 X177.672 Y157.328 E.2533
G1 X173.835 Y157.328 E.12861
G1 X168.489 Y162.673 E.2533
G1 X164.652 Y162.673 E.12861
G1 X169.997 Y157.328 E.2533
G1 X166.159 Y157.328 E.12861
G1 X160.814 Y162.673 E.2533
G1 X160.327 Y162.673 E.01629
G1 X160.328 Y159.321 E.11232
G1 X162.504 Y157.144 E.10313
; COOLING_NODE: 2
; WIPE_START
G1 X161.797 Y157.851 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I.555 J1.083 P1  F60000
G1 X174.398 Y151.398 Z8.4
G1 Z8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X159.602 Y151.398 E.49581
G1 X159.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.49581
G1 X174.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6022
M204 S5000
G1 X159.21 Y151.79 E.48362
G1 X159.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.48362
G1 X174.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X173.79 Y151.734 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I.735 J-.97 P1  F60000
G1 X172.63 Y150.856 Z8.4
G1 Z8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X173.673 Y149.814 E.04939
G1 X173.673 Y145.976 E.12861
G1 X168.976 Y150.673 E.22259
G1 X165.138 Y150.673 E.12861
G1 X170.483 Y145.328 E.2533
G1 X166.645 Y145.328 E.12861
G1 X161.3 Y150.673 E.2533
G1 X160.328 Y150.673 E.03258
G1 X160.328 Y147.807 E.09604
G1 X162.99 Y145.144 E.12617
M204 S10000
G1 X159.965 Y145.124 F60000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.396951
G1 F3000;_EXTRUDE_SET_SPEED
M204 S8000
G1 X159.992 Y144.992 E.00393
G1 X160.124 Y144.965 E.00393
G1 X173.876 Y144.965 E.40078
G1 X174.008 Y144.992 E.00393
G1 X174.035 Y145.124 E.00393
G1 X174.035 Y150.876 E.16763
G1 X174.008 Y151.008 E.00393
G1 X173.876 Y151.035 E.00393
G1 X160.124 Y151.035 E.40078
G1 X159.992 Y151.008 E.00393
G1 X159.965 Y150.876 E.00393
G1 X159.965 Y145.184 E.16588
; Slow Down End
; WIPE_START
G1 X159.965 Y146.184 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z8.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 41/45
; update layer progress
M73 L41
M991 S0 P40 ;notify layer change
M106 S255
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X190.398 Y168.602 F60000
G1 Z8.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X190.398 Y175.398 E.22773
G1 X159.602 Y175.398 E1.03198
G1 X159.602 Y168.602 E.22773
G1 X190.338 Y168.602 E1.02997
; COOLING_NODE: 0
M204 S250
G1 X190.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6126
M204 S5000
G1 X190.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.98027
G1 X159.21 Y168.21 E.23529
G1 X190.73 Y168.21 E.97841
; WIPE_START
G1 F12000
M204 S8000
G1 X190.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I.361 J-1.162 P1  F60000
G1 X189.318 Y168.769 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40124
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S8000
G1 X190.028 Y169.479 E.05224
G1 X190.028 Y170.117 E.03321
G1 X188.883 Y168.972 E.08431
G1 X188.245 Y168.972 E.03321
G1 X190.028 Y170.755 E.13127
G1 X190.028 Y171.394 E.03321
G1 X187.606 Y168.972 E.17824
G1 X186.968 Y168.972 E.03321
G1 X190.028 Y172.032 E.22521
G1 X190.028 Y172.67 E.03321
G1 X186.33 Y168.972 E.27218
G1 X185.692 Y168.972 E.03321
G1 X190.028 Y173.308 E.31915
G1 X190.028 Y173.946 E.03321
G1 X185.054 Y168.972 E.36612
G1 X184.416 Y168.972 E.03321
G1 X190.028 Y174.584 E.41309
G1 X190.028 Y175.028 E.0231
G1 X189.834 Y175.028 E.01011
G1 X183.778 Y168.972 E.44576
G1 X183.139 Y168.972 E.03321
G1 X189.196 Y175.028 E.44576
G1 X188.558 Y175.028 E.03321
G1 X182.501 Y168.972 E.44576
G1 X181.863 Y168.972 E.03321
G1 X187.92 Y175.028 E.44576
G1 X187.281 Y175.028 E.03321
G1 X181.225 Y168.972 E.44576
G1 X180.587 Y168.972 E.03321
G1 X186.643 Y175.028 E.44576
G1 X186.005 Y175.028 E.03321
G1 X179.949 Y168.972 E.44576
G1 X179.311 Y168.972 E.03321
G1 X185.367 Y175.028 E.44576
M73 P86 R1
G1 X184.729 Y175.028 E.03321
G1 X178.672 Y168.972 E.44576
G1 X178.034 Y168.972 E.03321
G1 X184.091 Y175.028 E.44576
G1 X183.452 Y175.028 E.03321
G1 X177.396 Y168.972 E.44576
G1 X176.758 Y168.972 E.03321
G1 X182.814 Y175.028 E.44576
G1 X182.176 Y175.028 E.03321
G1 X176.12 Y168.972 E.44576
G1 X175.482 Y168.972 E.03321
G1 X181.538 Y175.028 E.44576
G1 X180.9 Y175.028 E.03321
G1 X174.843 Y168.972 E.44576
G1 X174.205 Y168.972 E.03321
G1 X180.262 Y175.028 E.44576
G1 X179.624 Y175.028 E.03321
G1 X173.567 Y168.972 E.44576
G1 X172.929 Y168.972 E.03321
G1 X178.985 Y175.028 E.44576
G1 X178.347 Y175.028 E.03321
G1 X172.291 Y168.972 E.44576
G1 X171.653 Y168.972 E.03321
G1 X177.709 Y175.028 E.44576
G1 X177.071 Y175.028 E.03321
G1 X171.015 Y168.972 E.44576
G1 X170.376 Y168.972 E.03321
G1 X176.433 Y175.028 E.44576
G1 X175.795 Y175.028 E.03321
G1 X169.738 Y168.972 E.44576
G1 X169.1 Y168.972 E.03321
G1 X175.157 Y175.028 E.44576
G1 X174.518 Y175.028 E.03321
G1 X168.462 Y168.972 E.44576
G1 X167.824 Y168.972 E.03321
G1 X173.88 Y175.028 E.44576
G1 X173.242 Y175.028 E.03321
G1 X167.186 Y168.972 E.44576
G1 X166.548 Y168.972 E.03321
G1 X172.604 Y175.028 E.44576
G1 X171.966 Y175.028 E.03321
G1 X165.909 Y168.972 E.44576
G1 X165.271 Y168.972 E.03321
G1 X171.328 Y175.028 E.44576
G1 X170.689 Y175.028 E.03321
G1 X164.633 Y168.972 E.44576
G1 X163.995 Y168.972 E.03321
G1 X170.051 Y175.028 E.44576
G1 X169.413 Y175.028 E.03321
G1 X163.357 Y168.972 E.44576
G1 X162.719 Y168.972 E.03321
G1 X168.775 Y175.028 E.44576
G1 X168.137 Y175.028 E.03321
G1 X162.08 Y168.972 E.44576
G1 X161.442 Y168.972 E.03321
G1 X167.499 Y175.028 E.44576
G1 X166.861 Y175.028 E.03321
G1 X160.804 Y168.972 E.44576
G1 X160.166 Y168.972 E.03321
G1 X166.222 Y175.028 E.44576
G1 X165.584 Y175.028 E.03321
G1 X159.972 Y169.416 E.41308
G1 X159.972 Y170.054 E.03321
G1 X164.946 Y175.028 E.36612
G1 X164.308 Y175.028 E.03321
G1 X159.972 Y170.692 E.31915
G1 X159.972 Y171.33 E.03321
G1 X163.67 Y175.028 E.27218
G1 X163.032 Y175.028 E.03321
G1 X159.972 Y171.968 E.22521
G1 X159.972 Y172.606 E.03321
G1 X162.394 Y175.028 E.17824
G1 X161.755 Y175.028 E.03321
G1 X159.972 Y173.245 E.13127
G1 X159.972 Y173.883 E.03321
G1 X161.117 Y175.028 E.08431
G1 X160.479 Y175.028 E.03321
G1 X159.769 Y174.318 E.05224
M106 S193.8
M106 S255
; COOLING_NODE: 1
; WIPE_START
G1 X160.476 Y175.026 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I.57 J1.075 P1  F60000
G1 X182.398 Y163.398 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F18000
M204 S8000
G1 X159.602 Y163.398 E.7639
G1 X159.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.7639
G1 X182.398 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
M73 P87 R1
G1 X182.79 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6126
M204 S5000
G1 X159.21 Y163.79 E.73194
G1 X159.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.73194
G1 X182.79 Y163.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X181.79 Y163.733 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I1.214 J.089 P1  F60000
G1 X182.231 Y157.692 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40589
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S8000
G1 X181.511 Y156.972 E.05421
G1 X180.866 Y156.972 E.03434
G1 X182.028 Y158.134 E.08751
G1 X182.028 Y158.778 E.03434
G1 X180.222 Y156.972 E.13607
G1 X179.577 Y156.972 E.03434
G1 X182.028 Y159.423 E.18463
G1 X182.028 Y160.068 E.03434
G1 X178.932 Y156.972 E.23319
G1 X178.287 Y156.972 E.03434
G1 X182.028 Y160.713 E.28175
G1 X182.028 Y161.357 E.03434
G1 X177.643 Y156.972 E.33031
G1 X176.998 Y156.972 E.03434
G1 X182.028 Y162.002 E.37886
G1 X182.028 Y162.647 E.03434
G1 X176.353 Y156.972 E.42742
G1 X175.708 Y156.972 E.03434
G1 X181.765 Y163.028 E.45615
G1 X181.12 Y163.028 E.03434
G1 X175.064 Y156.972 E.45615
G1 X174.419 Y156.972 E.03434
G1 X180.475 Y163.028 E.45615
G1 X179.831 Y163.028 E.03434
G1 X173.774 Y156.972 E.45615
G1 X173.13 Y156.972 E.03434
G1 X179.186 Y163.028 E.45615
G1 X178.541 Y163.028 E.03434
G1 X172.485 Y156.972 E.45615
G1 X171.84 Y156.972 E.03434
G1 X177.897 Y163.028 E.45615
G1 X177.252 Y163.028 E.03434
G1 X171.195 Y156.972 E.45615
G1 X170.551 Y156.972 E.03434
G1 X176.607 Y163.028 E.45615
G1 X175.962 Y163.028 E.03434
G1 X169.906 Y156.972 E.45615
G1 X169.261 Y156.972 E.03434
G1 X175.318 Y163.028 E.45615
G1 X174.673 Y163.028 E.03434
G1 X168.616 Y156.972 E.45615
G1 X167.972 Y156.972 E.03434
G1 X174.028 Y163.028 E.45615
G1 X173.383 Y163.028 E.03434
G1 X167.327 Y156.972 E.45615
G1 X166.682 Y156.972 E.03434
G1 X172.739 Y163.028 E.45615
G1 X172.094 Y163.028 E.03434
G1 X166.038 Y156.972 E.45615
G1 X165.393 Y156.972 E.03434
G1 X171.449 Y163.028 E.45615
G1 X170.805 Y163.028 E.03434
G1 X164.748 Y156.972 E.45615
G1 X164.103 Y156.972 E.03434
G1 X170.16 Y163.028 E.45615
G1 X169.515 Y163.028 E.03434
G1 X163.459 Y156.972 E.45615
G1 X162.814 Y156.972 E.03434
G1 X168.87 Y163.028 E.45615
G1 X168.226 Y163.028 E.03434
G1 X162.169 Y156.972 E.45615
G1 X161.525 Y156.972 E.03434
G1 X167.581 Y163.028 E.45615
G1 X166.936 Y163.028 E.03434
G1 X160.88 Y156.972 E.45615
G1 X160.235 Y156.972 E.03434
G1 X166.291 Y163.028 E.45615
G1 X165.647 Y163.028 E.03434
G1 X159.972 Y157.353 E.42742
G1 X159.972 Y157.998 E.03434
G1 X165.002 Y163.028 E.37886
G1 X164.357 Y163.028 E.03434
G1 X159.972 Y158.643 E.3303
G1 X159.972 Y159.287 E.03434
G1 X163.713 Y163.028 E.28174
G1 X163.068 Y163.028 E.03434
M73 P88 R1
G1 X159.972 Y159.932 E.23318
G1 X159.972 Y160.577 E.03434
G1 X162.423 Y163.028 E.18463
G1 X161.778 Y163.028 E.03434
G1 X159.972 Y161.222 E.13607
G1 X159.972 Y161.866 E.03434
G1 X161.134 Y163.028 E.08751
G1 X160.489 Y163.028 E.03434
G1 X159.769 Y162.309 E.0542
M106 S193.8
M106 S255
; COOLING_NODE: 2
; WIPE_START
G1 X160.476 Y163.016 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I.78 J.934 P1  F60000
G1 X174.398 Y151.398 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F18000
M204 S8000
G1 X159.602 Y151.398 E.49581
G1 X159.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.49581
G1 X174.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6126
M204 S5000
G1 X159.21 Y151.79 E.48362
G1 X159.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.48362
G1 X174.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X173.79 Y151.734 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I1.214 J.088 P1  F60000
G1 X174.231 Y145.679 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40025
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S8000
G1 X173.523 Y144.972 E.05183
G1 X172.886 Y144.972 E.03298
G1 X174.028 Y146.114 E.08363
G1 X174.028 Y146.75 E.03298
G1 X172.25 Y144.972 E.13026
G1 X171.613 Y144.972 E.03297
G1 X174.028 Y147.387 E.1769
G1 X174.028 Y148.024 E.03298
G1 X170.976 Y144.972 E.22353
G1 X170.339 Y144.972 E.03298
G1 X174.028 Y148.661 E.27017
G1 X174.028 Y149.297 E.03298
G1 X169.703 Y144.972 E.3168
G1 X169.066 Y144.972 E.03298
G1 X174.028 Y149.934 E.36344
G1 X174.028 Y150.571 E.03298
G1 X168.429 Y144.972 E.41007
G1 X167.792 Y144.972 E.03298
G1 X173.849 Y151.028 E.44356
G1 X173.212 Y151.028 E.03298
G1 X167.156 Y144.972 E.44356
G1 X166.519 Y144.972 E.03298
G1 X172.575 Y151.028 E.44356
G1 X171.938 Y151.028 E.03298
G1 X165.882 Y144.972 E.44356
G1 X165.245 Y144.972 E.03298
G1 X171.302 Y151.028 E.44356
G1 X170.665 Y151.028 E.03298
G1 X164.609 Y144.972 E.44356
G1 X163.972 Y144.972 E.03298
G1 X170.028 Y151.028 E.44356
G1 X169.391 Y151.028 E.03298
G1 X163.335 Y144.972 E.44356
G1 X162.698 Y144.972 E.03298
G1 X168.755 Y151.028 E.44356
G1 X168.118 Y151.028 E.03298
G1 X162.062 Y144.972 E.44356
G1 X161.425 Y144.972 E.03298
G1 X167.481 Y151.028 E.44356
G1 X166.844 Y151.028 E.03298
G1 X160.788 Y144.972 E.44356
G1 X160.151 Y144.972 E.03298
G1 X166.208 Y151.028 E.44356
G1 X165.571 Y151.028 E.03298
G1 X159.972 Y145.429 E.41007
G1 X159.972 Y146.066 E.03298
G1 X164.934 Y151.028 E.36344
G1 X164.297 Y151.028 E.03298
G1 X159.972 Y146.703 E.3168
G1 X159.972 Y147.339 E.03298
G1 X163.661 Y151.028 E.27017
G1 X163.024 Y151.028 E.03297
G1 X159.972 Y147.976 E.22354
G1 X159.972 Y148.613 E.03298
G1 X162.387 Y151.028 E.1769
G1 X161.75 Y151.028 E.03298
G1 X159.972 Y149.25 E.13027
G1 X159.972 Y149.886 E.03297
G1 X161.114 Y151.028 E.08363
G1 X160.477 Y151.028 E.03298
G1 X159.769 Y150.321 E.05183
M106 S193.8
; WIPE_START
G1 X160.476 Y151.028 E-.38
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
    

    

    
        M9711 M0 E0 U176 V244 Z8.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 42/45
; update layer progress
M73 L42
M991 S0 P41 ;notify layer change
M106 S201.45
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X190.398 Y168.602 F60000
G1 Z8.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X190.398 Y175.398 E.22773
G1 X159.602 Y175.398 E1.03198
G1 X159.602 Y168.602 E.22773
G1 X190.338 Y168.602 E1.02997
; COOLING_NODE: 0
M204 S250
G1 X190.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6212
M204 S5000
G1 X190.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.98027
G1 X159.21 Y168.21 E.23529
G1 X190.73 Y168.21 E.97841
; WIPE_START
G1 F12000
M204 S8000
M73 P89 R1
G1 X190.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I-1.191 J-.251 P1  F60000
G1 X189.467 Y175.234 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42222
G1 F15000
M204 S8000
G1 X190.065 Y174.637 E.02638
G1 X190.065 Y174.101 E.01675
G1 X189.101 Y175.065 E.04257
G1 X188.564 Y175.065 E.01675
G1 X190.065 Y173.564 E.06626
G1 X190.065 Y173.028 E.01675
G1 X188.028 Y175.065 E.08994
G1 X187.492 Y175.065 E.01675
G1 X190.065 Y172.492 E.11363
G1 X190.065 Y171.955 E.01675
G1 X186.955 Y175.065 E.13731
G1 X186.419 Y175.065 E.01675
G1 X190.065 Y171.419 E.161
G1 X190.065 Y170.882 E.01675
G1 X185.882 Y175.065 E.18469
G1 X185.346 Y175.065 E.01675
G1 X190.065 Y170.346 E.20837
G1 X190.065 Y169.809 E.01675
G1 X184.809 Y175.065 E.23206
G1 X184.273 Y175.065 E.01675
G1 X190.065 Y169.273 E.25574
G1 X190.065 Y168.935 E.01055
G1 X189.866 Y168.935 E.0062
G1 X183.737 Y175.065 E.27066
G1 X183.2 Y175.065 E.01675
G1 X189.33 Y168.935 E.27066
G1 X188.793 Y168.935 E.01675
G1 X182.664 Y175.065 E.27066
G1 X182.127 Y175.065 E.01675
G1 X188.257 Y168.935 E.27066
G1 X187.721 Y168.935 E.01675
G1 X181.591 Y175.065 E.27066
G1 X181.055 Y175.065 E.01675
G1 X187.184 Y168.935 E.27066
G1 X186.648 Y168.935 E.01675
G1 X180.518 Y175.065 E.27066
G1 X179.982 Y175.065 E.01675
G1 X186.111 Y168.935 E.27066
G1 X185.575 Y168.935 E.01675
G1 X179.445 Y175.065 E.27066
G1 X178.909 Y175.065 E.01675
G1 X185.038 Y168.935 E.27066
G1 X184.502 Y168.935 E.01675
G1 X178.373 Y175.065 E.27066
G1 X177.836 Y175.065 E.01675
G1 X183.966 Y168.935 E.27066
G1 X183.429 Y168.935 E.01675
G1 X177.3 Y175.065 E.27066
G1 X176.763 Y175.065 E.01675
G1 X182.893 Y168.935 E.27066
G1 X182.356 Y168.935 E.01675
G1 X176.227 Y175.065 E.27066
G1 X175.69 Y175.065 E.01675
G1 X181.82 Y168.935 E.27066
G1 X181.284 Y168.935 E.01675
G1 X175.154 Y175.065 E.27066
G1 X174.618 Y175.065 E.01675
G1 X180.747 Y168.935 E.27066
G1 X180.211 Y168.935 E.01675
G1 X174.081 Y175.065 E.27066
G1 X173.545 Y175.065 E.01675
G1 X179.674 Y168.935 E.27066
G1 X179.138 Y168.935 E.01675
G1 X173.008 Y175.065 E.27066
G1 X172.472 Y175.065 E.01675
G1 X178.602 Y168.935 E.27066
G1 X178.065 Y168.935 E.01675
G1 X171.936 Y175.065 E.27066
G1 X171.399 Y175.065 E.01675
G1 X177.529 Y168.935 E.27066
G1 X176.992 Y168.935 E.01675
G1 X170.863 Y175.065 E.27066
G1 X170.326 Y175.065 E.01675
G1 X176.456 Y168.935 E.27066
G1 X175.919 Y168.935 E.01675
G1 X169.79 Y175.065 E.27066
G1 X169.254 Y175.065 E.01675
G1 X175.383 Y168.935 E.27066
G1 X174.847 Y168.935 E.01675
G1 X168.717 Y175.065 E.27066
G1 X168.181 Y175.065 E.01675
G1 X174.31 Y168.935 E.27066
G1 X173.774 Y168.935 E.01675
G1 X167.644 Y175.065 E.27066
G1 X167.108 Y175.065 E.01675
G1 X173.237 Y168.935 E.27066
G1 X172.701 Y168.935 E.01675
G1 X166.571 Y175.065 E.27066
G1 X166.035 Y175.065 E.01675
G1 X172.165 Y168.935 E.27066
G1 X171.628 Y168.935 E.01675
G1 X165.499 Y175.065 E.27066
G1 X164.962 Y175.065 E.01675
G1 X171.092 Y168.935 E.27066
G1 X170.555 Y168.935 E.01675
G1 X164.426 Y175.065 E.27066
G1 X163.889 Y175.065 E.01675
G1 X170.019 Y168.935 E.27066
G1 X169.483 Y168.935 E.01675
G1 X163.353 Y175.065 E.27066
G1 X162.817 Y175.065 E.01675
G1 X168.946 Y168.935 E.27066
G1 X168.41 Y168.935 E.01675
G1 X162.28 Y175.065 E.27066
G1 X161.744 Y175.065 E.01675
G1 X167.873 Y168.935 E.27066
G1 X167.337 Y168.935 E.01675
G1 X161.207 Y175.065 E.27066
G1 X160.671 Y175.065 E.01675
G1 X166.8 Y168.935 E.27066
G1 X166.264 Y168.935 E.01675
G1 X160.135 Y175.065 E.27066
G1 X159.935 Y175.065 E.00622
G1 X159.935 Y174.728 E.01053
G1 X165.728 Y168.935 E.25578
G1 X165.191 Y168.935 E.01675
G1 X159.935 Y174.191 E.23209
G1 X159.935 Y173.655 E.01675
G1 X164.655 Y168.935 E.2084
G1 X164.118 Y168.935 E.01675
G1 X159.935 Y173.118 E.18472
G1 X159.935 Y172.582 E.01675
G1 X163.582 Y168.935 E.16103
G1 X163.046 Y168.935 E.01675
G1 X159.935 Y172.046 E.13734
G1 X159.935 Y171.509 E.01675
G1 X162.509 Y168.935 E.11366
G1 X161.973 Y168.935 E.01675
G1 X159.935 Y170.973 E.08997
G1 X159.935 Y170.436 E.01675
G1 X161.436 Y168.935 E.06629
G1 X160.9 Y168.935 E.01675
G1 X159.935 Y169.9 E.0426
G1 X159.935 Y169.364 E.01675
G1 X160.533 Y168.766 E.02641
; COOLING_NODE: 1
; WIPE_START
G1 X159.935 Y169.364 E-.32138
G1 X159.935 Y169.518 E-.05862
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I.32 J1.174 P1  F60000
G1 X182.398 Y163.398 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X159.602 Y163.398 E.7639
G1 X159.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.7639
G1 X182.398 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X182.79 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6212
M204 S5000
G1 X159.21 Y163.79 E.73194
G1 X159.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.73194
G1 X182.79 Y163.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X181.79 Y163.733 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I1.02 J-.663 P1  F60000
G1 X181.466 Y163.234 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42283
G1 F15000
M204 S8000
G1 X182.065 Y162.636 E.02647
G1 X182.065 Y162.099 E.0168
G1 X181.099 Y163.065 E.04273
G1 X180.561 Y163.065 E.0168
G1 X182.065 Y161.561 E.06649
G1 X182.065 Y161.024 E.0168
G1 X180.024 Y163.065 E.09026
G1 X179.487 Y163.065 E.0168
G1 X182.065 Y160.487 E.11402
G1 X182.065 Y159.95 E.0168
G1 X178.95 Y163.065 E.13778
G1 X178.412 Y163.065 E.0168
G1 X182.065 Y159.412 E.16154
G1 X182.065 Y158.875 E.0168
G1 X177.875 Y163.065 E.18531
G1 X177.338 Y163.065 E.0168
G1 X182.065 Y158.338 E.20907
G1 X182.065 Y157.8 E.0168
G1 X176.8 Y163.065 E.23283
G1 X176.263 Y163.065 E.0168
G1 X182.065 Y157.263 E.25659
G1 X182.065 Y156.935 E.01025
G1 X181.855 Y156.935 E.00655
M73 P90 R1
G1 X175.726 Y163.065 E.2711
G1 X175.189 Y163.065 E.0168
G1 X181.318 Y156.935 E.2711
G1 X180.781 Y156.935 E.0168
G1 X174.651 Y163.065 E.2711
G1 X174.114 Y163.065 E.0168
G1 X180.244 Y156.935 E.2711
G1 X179.706 Y156.935 E.0168
G1 X173.577 Y163.065 E.2711
G1 X173.039 Y163.065 E.0168
G1 X179.169 Y156.935 E.2711
G1 X178.632 Y156.935 E.0168
G1 X172.502 Y163.065 E.2711
G1 X171.965 Y163.065 E.0168
G1 X178.095 Y156.935 E.2711
G1 X177.557 Y156.935 E.0168
G1 X171.428 Y163.065 E.2711
G1 X170.89 Y163.065 E.0168
G1 X177.02 Y156.935 E.2711
G1 X176.483 Y156.935 E.0168
G1 X170.353 Y163.065 E.2711
G1 X169.816 Y163.065 E.0168
G1 X175.945 Y156.935 E.2711
G1 X175.408 Y156.935 E.0168
G1 X169.279 Y163.065 E.2711
G1 X168.741 Y163.065 E.0168
G1 X174.871 Y156.935 E.2711
G1 X174.334 Y156.935 E.0168
G1 X168.204 Y163.065 E.2711
G1 X167.667 Y163.065 E.0168
G1 X173.796 Y156.935 E.2711
G1 X173.259 Y156.935 E.0168
G1 X167.129 Y163.065 E.2711
G1 X166.592 Y163.065 E.0168
G1 X172.722 Y156.935 E.2711
G1 X172.184 Y156.935 E.0168
G1 X166.055 Y163.065 E.2711
G1 X165.518 Y163.065 E.0168
G1 X171.647 Y156.935 E.2711
G1 X171.11 Y156.935 E.0168
G1 X164.98 Y163.065 E.2711
G1 X164.443 Y163.065 E.0168
G1 X170.573 Y156.935 E.2711
G1 X170.035 Y156.935 E.0168
G1 X163.906 Y163.065 E.2711
G1 X163.369 Y163.065 E.0168
G1 X169.498 Y156.935 E.2711
G1 X168.961 Y156.935 E.0168
G1 X162.831 Y163.065 E.2711
G1 X162.294 Y163.065 E.0168
G1 X168.424 Y156.935 E.2711
G1 X167.886 Y156.935 E.0168
G1 X161.757 Y163.065 E.2711
G1 X161.219 Y163.065 E.0168
G1 X167.349 Y156.935 E.2711
G1 X166.812 Y156.935 E.0168
G1 X160.682 Y163.065 E.2711
G1 X160.145 Y163.065 E.0168
G1 X166.274 Y156.935 E.2711
G1 X165.737 Y156.935 E.0168
G1 X159.935 Y162.737 E.25661
G1 X159.935 Y162.2 E.0168
G1 X165.2 Y156.935 E.23285
G1 X164.663 Y156.935 E.0168
G1 X159.935 Y161.663 E.20908
G1 X159.935 Y161.125 E.0168
G1 X164.125 Y156.935 E.18532
G1 X163.588 Y156.935 E.0168
G1 X159.935 Y160.588 E.16156
G1 X159.935 Y160.051 E.0168
G1 X163.051 Y156.935 E.1378
G1 X162.514 Y156.935 E.0168
G1 X159.935 Y159.514 E.11403
G1 X159.935 Y158.976 E.0168
G1 X161.976 Y156.935 E.09027
G1 X161.439 Y156.935 E.0168
G1 X159.935 Y158.439 E.06651
G1 X159.935 Y157.902 E.0168
G1 X160.902 Y156.935 E.04275
G1 X160.364 Y156.935 E.0168
G1 X159.766 Y157.534 E.02649
; COOLING_NODE: 2
; WIPE_START
G1 X160.364 Y156.935 E-.32186
G1 X160.517 Y156.935 E-.05814
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I.451 J1.13 P1  F60000
G1 X174.398 Y151.398 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X159.602 Y151.398 E.49581
G1 X159.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.49581
G1 X174.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6212
M204 S5000
G1 X159.21 Y151.79 E.48362
G1 X159.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.48362
G1 X174.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X173.79 Y151.734 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I1.019 J-.665 P1  F60000
G1 X173.464 Y151.234 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4239
G1 F15000
M204 S8000
G1 X174.065 Y150.634 E.02665
G1 X174.065 Y150.095 E.0169
G1 X173.095 Y151.065 E.04302
G1 X172.556 Y151.065 E.0169
G1 X174.065 Y149.556 E.06692
G1 X174.065 Y149.017 E.0169
G1 X172.017 Y151.065 E.09081
G1 X171.478 Y151.065 E.0169
G1 X174.065 Y148.478 E.11471
G1 X174.065 Y147.94 E.0169
G1 X170.94 Y151.065 E.13861
G1 X170.401 Y151.065 E.0169
G1 X174.065 Y147.401 E.1625
G1 X174.065 Y146.862 E.0169
G1 X169.862 Y151.065 E.1864
G1 X169.323 Y151.065 E.0169
G1 X174.065 Y146.323 E.2103
G1 X174.065 Y145.785 E.0169
G1 X168.784 Y151.065 E.23419
G1 X168.246 Y151.065 E.0169
G1 X174.065 Y145.246 E.25809
G1 X174.065 Y144.935 E.00974
G1 X173.836 Y144.935 E.00716
G1 X167.707 Y151.065 E.27186
G1 X167.168 Y151.065 E.0169
G1 X173.298 Y144.935 E.27186
G1 X172.759 Y144.935 E.0169
G1 X166.629 Y151.065 E.27186
G1 X166.091 Y151.065 E.0169
G1 X172.22 Y144.935 E.27186
G1 X171.681 Y144.935 E.0169
G1 X165.552 Y151.065 E.27186
G1 X165.013 Y151.065 E.0169
G1 X171.143 Y144.935 E.27186
G1 X170.604 Y144.935 E.0169
G1 X164.474 Y151.065 E.27186
G1 X163.935 Y151.065 E.0169
G1 X170.065 Y144.935 E.27186
G1 X169.526 Y144.935 E.0169
G1 X163.397 Y151.065 E.27186
G1 X162.858 Y151.065 E.0169
G1 X168.987 Y144.935 E.27186
G1 X168.449 Y144.935 E.0169
G1 X162.319 Y151.065 E.27186
G1 X161.78 Y151.065 E.0169
G1 X167.91 Y144.935 E.27186
G1 X167.371 Y144.935 E.0169
G1 X161.241 Y151.065 E.27186
G1 X160.703 Y151.065 E.0169
G1 X166.832 Y144.935 E.27186
G1 X166.293 Y144.935 E.0169
G1 X160.164 Y151.065 E.27186
G1 X159.935 Y151.065 E.00717
G1 X159.935 Y150.755 E.00973
G1 X165.755 Y144.935 E.25811
G1 X165.216 Y144.935 E.0169
G1 X159.935 Y150.216 E.23421
G1 X159.935 Y149.677 E.0169
G1 X164.677 Y144.935 E.21031
G1 X164.138 Y144.935 E.0169
G1 X159.935 Y149.138 E.18642
G1 X159.935 Y148.6 E.0169
G1 X163.6 Y144.935 E.16252
G1 X163.061 Y144.935 E.0169
G1 X159.935 Y148.061 E.13862
G1 X159.935 Y147.522 E.0169
G1 X162.522 Y144.935 E.11473
G1 X161.983 Y144.935 E.0169
G1 X159.935 Y146.983 E.09083
G1 X159.935 Y146.444 E.0169
G1 X161.444 Y144.935 E.06693
G1 X160.906 Y144.935 E.0169
G1 X159.935 Y145.906 E.04304
G1 X159.935 Y145.367 E.0169
G1 X160.536 Y144.766 E.02667
; WIPE_START
G1 X159.935 Y145.367 E-.32312
G1 X159.935 Y145.517 E-.05689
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
    

    

    
        M9711 M0 E0 U176 V244 Z8.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8.6
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 43/45
; update layer progress
M73 L43
M991 S0 P42 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X190.398 Y168.602 F60000
G1 Z8.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X190.398 Y175.398 E.22773
G1 X159.602 Y175.398 E1.03198
G1 X159.602 Y168.602 E.22773
G1 X190.338 Y168.602 E1.02997
; COOLING_NODE: 0
M204 S250
G1 X190.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6281
M204 S5000
G1 X190.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.98027
M73 P91 R1
G1 X159.21 Y168.21 E.23529
G1 X190.73 Y168.21 E.97841
; WIPE_START
G1 F12000
M204 S8000
G1 X190.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I-.657 J-1.025 P1  F60000
G1 X190.234 Y169.533 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42222
G1 F15000
M204 S8000
G1 X189.637 Y168.935 E.02638
G1 X189.101 Y168.935 E.01675
G1 X190.065 Y169.899 E.04257
G1 X190.065 Y170.436 E.01675
G1 X188.564 Y168.935 E.06626
G1 X188.028 Y168.935 E.01675
G1 X190.065 Y170.972 E.08994
G1 X190.065 Y171.509 E.01675
G1 X187.492 Y168.935 E.11363
G1 X186.955 Y168.935 E.01675
G1 X190.065 Y172.045 E.13731
G1 X190.065 Y172.581 E.01675
G1 X186.419 Y168.935 E.161
G1 X185.882 Y168.935 E.01675
G1 X190.065 Y173.118 E.18469
G1 X190.065 Y173.654 E.01675
G1 X185.346 Y168.935 E.20837
G1 X184.809 Y168.935 E.01675
G1 X190.065 Y174.191 E.23206
G1 X190.065 Y174.727 E.01675
G1 X184.273 Y168.935 E.25574
G1 X183.737 Y168.935 E.01675
G1 X189.866 Y175.065 E.27066
G1 X189.33 Y175.065 E.01675
G1 X183.2 Y168.935 E.27066
G1 X182.664 Y168.935 E.01675
G1 X188.793 Y175.065 E.27066
G1 X188.257 Y175.065 E.01675
G1 X182.127 Y168.935 E.27066
G1 X181.591 Y168.935 E.01675
G1 X187.721 Y175.065 E.27066
G1 X187.184 Y175.065 E.01675
G1 X181.055 Y168.935 E.27066
G1 X180.518 Y168.935 E.01675
G1 X186.648 Y175.065 E.27066
G1 X186.111 Y175.065 E.01675
G1 X179.982 Y168.935 E.27066
G1 X179.445 Y168.935 E.01675
G1 X185.575 Y175.065 E.27066
G1 X185.038 Y175.065 E.01675
G1 X178.909 Y168.935 E.27066
G1 X178.373 Y168.935 E.01675
G1 X184.502 Y175.065 E.27066
G1 X183.966 Y175.065 E.01675
G1 X177.836 Y168.935 E.27066
G1 X177.3 Y168.935 E.01675
G1 X183.429 Y175.065 E.27066
G1 X182.893 Y175.065 E.01675
G1 X176.763 Y168.935 E.27066
G1 X176.227 Y168.935 E.01675
G1 X182.356 Y175.065 E.27066
G1 X181.82 Y175.065 E.01675
G1 X175.69 Y168.935 E.27066
G1 X175.154 Y168.935 E.01675
G1 X181.284 Y175.065 E.27066
G1 X180.747 Y175.065 E.01675
G1 X174.618 Y168.935 E.27066
G1 X174.081 Y168.935 E.01675
G1 X180.211 Y175.065 E.27066
G1 X179.674 Y175.065 E.01675
G1 X173.545 Y168.935 E.27066
G1 X173.008 Y168.935 E.01675
G1 X179.138 Y175.065 E.27066
G1 X178.602 Y175.065 E.01675
G1 X172.472 Y168.935 E.27066
G1 X171.936 Y168.935 E.01675
G1 X178.065 Y175.065 E.27066
G1 X177.529 Y175.065 E.01675
G1 X171.399 Y168.935 E.27066
G1 X170.863 Y168.935 E.01675
G1 X176.992 Y175.065 E.27066
G1 X176.456 Y175.065 E.01675
G1 X170.326 Y168.935 E.27066
G1 X169.79 Y168.935 E.01675
G1 X175.919 Y175.065 E.27066
G1 X175.383 Y175.065 E.01675
G1 X169.254 Y168.935 E.27066
G1 X168.717 Y168.935 E.01675
G1 X174.847 Y175.065 E.27066
G1 X174.31 Y175.065 E.01675
G1 X168.181 Y168.935 E.27066
G1 X167.644 Y168.935 E.01675
G1 X173.774 Y175.065 E.27066
G1 X173.237 Y175.065 E.01675
G1 X167.108 Y168.935 E.27066
G1 X166.571 Y168.935 E.01675
G1 X172.701 Y175.065 E.27066
G1 X172.165 Y175.065 E.01675
G1 X166.035 Y168.935 E.27066
G1 X165.499 Y168.935 E.01675
G1 X171.628 Y175.065 E.27066
G1 X171.092 Y175.065 E.01675
G1 X164.962 Y168.935 E.27066
G1 X164.426 Y168.935 E.01675
G1 X170.555 Y175.065 E.27066
G1 X170.019 Y175.065 E.01675
G1 X163.889 Y168.935 E.27066
G1 X163.353 Y168.935 E.01675
G1 X169.483 Y175.065 E.27066
G1 X168.946 Y175.065 E.01675
G1 X162.817 Y168.935 E.27066
G1 X162.28 Y168.935 E.01675
G1 X168.41 Y175.065 E.27066
G1 X167.873 Y175.065 E.01675
G1 X161.744 Y168.935 E.27066
G1 X161.207 Y168.935 E.01675
G1 X167.337 Y175.065 E.27066
G1 X166.801 Y175.065 E.01675
G1 X160.671 Y168.935 E.27066
G1 X160.135 Y168.935 E.01675
G1 X166.264 Y175.065 E.27066
G1 X165.728 Y175.065 E.01675
G1 X159.935 Y169.272 E.25578
G1 X159.935 Y169.809 E.01675
G1 X165.191 Y175.065 E.23209
G1 X164.655 Y175.065 E.01675
G1 X159.935 Y170.345 E.2084
G1 X159.935 Y170.882 E.01675
G1 X164.118 Y175.065 E.18472
G1 X163.582 Y175.065 E.01675
G1 X159.935 Y171.418 E.16103
G1 X159.935 Y171.954 E.01675
G1 X163.046 Y175.065 E.13735
G1 X162.509 Y175.065 E.01675
G1 X159.935 Y172.491 E.11366
G1 X159.935 Y173.027 E.01675
G1 X161.973 Y175.065 E.08997
G1 X161.436 Y175.065 E.01675
G1 X159.935 Y173.564 E.06629
G1 X159.935 Y174.1 E.01675
G1 X160.9 Y175.065 E.0426
G1 X160.364 Y175.065 E.01675
G1 X159.766 Y174.467 E.02641
; COOLING_NODE: 1
; WIPE_START
G1 X160.364 Y175.065 E-.32138
G1 X160.518 Y175.065 E-.05862
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I.573 J1.074 P1  F60000
G1 X182.398 Y163.398 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X159.602 Y163.398 E.7639
G1 X159.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.7639
G1 X182.398 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X182.79 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6281
M204 S5000
G1 X159.21 Y163.79 E.73194
G1 X159.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.73194
G1 X182.79 Y163.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X181.79 Y163.733 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I1.214 J.087 P1  F60000
G1 X182.234 Y157.534 Z9
G1 Z8.6
M73 P91 R0
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42283
G1 F15000
M204 S8000
G1 X181.636 Y156.935 E.02647
G1 X181.099 Y156.935 E.0168
G1 X182.065 Y157.901 E.04273
G1 X182.065 Y158.439 E.0168
G1 X180.561 Y156.935 E.06649
G1 X180.024 Y156.935 E.0168
G1 X182.065 Y158.976 E.09026
G1 X182.065 Y159.513 E.0168
G1 X179.487 Y156.935 E.11402
G1 X178.949 Y156.935 E.0168
G1 X182.065 Y160.051 E.13778
M73 P92 R0
G1 X182.065 Y160.588 E.0168
G1 X178.412 Y156.935 E.16154
G1 X177.875 Y156.935 E.0168
G1 X182.065 Y161.125 E.18531
G1 X182.065 Y161.662 E.0168
G1 X177.338 Y156.935 E.20907
G1 X176.8 Y156.935 E.0168
G1 X182.065 Y162.2 E.23283
G1 X182.065 Y162.737 E.0168
G1 X176.263 Y156.935 E.25659
G1 X175.726 Y156.935 E.0168
G1 X181.855 Y163.065 E.2711
G1 X181.318 Y163.065 E.0168
G1 X175.189 Y156.935 E.2711
G1 X174.651 Y156.935 E.0168
G1 X180.781 Y163.065 E.2711
G1 X180.244 Y163.065 E.0168
G1 X174.114 Y156.935 E.2711
G1 X173.577 Y156.935 E.0168
G1 X179.706 Y163.065 E.2711
G1 X179.169 Y163.065 E.0168
G1 X173.039 Y156.935 E.2711
G1 X172.502 Y156.935 E.0168
G1 X178.632 Y163.065 E.2711
G1 X178.094 Y163.065 E.0168
G1 X171.965 Y156.935 E.2711
G1 X171.428 Y156.935 E.0168
G1 X177.557 Y163.065 E.2711
G1 X177.02 Y163.065 E.0168
G1 X170.89 Y156.935 E.2711
G1 X170.353 Y156.935 E.0168
G1 X176.483 Y163.065 E.2711
G1 X175.945 Y163.065 E.0168
G1 X169.816 Y156.935 E.2711
G1 X169.279 Y156.935 E.0168
G1 X175.408 Y163.065 E.2711
G1 X174.871 Y163.065 E.0168
G1 X168.741 Y156.935 E.2711
G1 X168.204 Y156.935 E.0168
G1 X174.334 Y163.065 E.2711
G1 X173.796 Y163.065 E.0168
G1 X167.667 Y156.935 E.2711
G1 X167.129 Y156.935 E.0168
G1 X173.259 Y163.065 E.2711
G1 X172.722 Y163.065 E.0168
G1 X166.592 Y156.935 E.2711
G1 X166.055 Y156.935 E.0168
G1 X172.184 Y163.065 E.2711
G1 X171.647 Y163.065 E.0168
G1 X165.518 Y156.935 E.2711
G1 X164.98 Y156.935 E.0168
G1 X171.11 Y163.065 E.2711
G1 X170.573 Y163.065 E.0168
G1 X164.443 Y156.935 E.2711
G1 X163.906 Y156.935 E.0168
G1 X170.035 Y163.065 E.2711
G1 X169.498 Y163.065 E.0168
G1 X163.369 Y156.935 E.2711
G1 X162.831 Y156.935 E.0168
G1 X168.961 Y163.065 E.2711
G1 X168.424 Y163.065 E.0168
G1 X162.294 Y156.935 E.2711
G1 X161.757 Y156.935 E.0168
G1 X167.886 Y163.065 E.2711
G1 X167.349 Y163.065 E.0168
G1 X161.219 Y156.935 E.2711
G1 X160.682 Y156.935 E.0168
G1 X166.812 Y163.065 E.2711
G1 X166.274 Y163.065 E.0168
G1 X160.145 Y156.935 E.2711
G1 X159.935 Y156.935 E.00656
G1 X159.935 Y157.263 E.01024
G1 X165.737 Y163.065 E.25661
G1 X165.2 Y163.065 E.0168
G1 X159.935 Y157.8 E.23285
G1 X159.935 Y158.337 E.0168
G1 X164.663 Y163.065 E.20908
G1 X164.125 Y163.065 E.0168
G1 X159.935 Y158.875 E.18532
G1 X159.935 Y159.412 E.0168
G1 X163.588 Y163.065 E.16156
G1 X163.051 Y163.065 E.0168
G1 X159.935 Y159.949 E.1378
G1 X159.935 Y160.486 E.0168
G1 X162.514 Y163.065 E.11403
G1 X161.976 Y163.065 E.0168
G1 X159.935 Y161.024 E.09027
G1 X159.935 Y161.561 E.0168
G1 X161.439 Y163.065 E.06651
G1 X160.902 Y163.065 E.0168
G1 X159.935 Y162.098 E.04275
G1 X159.935 Y162.636 E.0168
G1 X160.534 Y163.234 E.02649
; COOLING_NODE: 2
; WIPE_START
G1 X159.935 Y162.636 E-.32186
G1 X159.935 Y162.483 E-.05814
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I.74 J.966 P1  F60000
G1 X174.398 Y151.398 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X159.602 Y151.398 E.49581
G1 X159.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.49581
G1 X174.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6281
M204 S5000
G1 X159.21 Y151.79 E.48362
G1 X159.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.48362
G1 X174.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X173.79 Y151.734 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I1.214 J.087 P1  F60000
G1 X174.234 Y145.536 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4239
G1 F15000
M204 S8000
G1 X173.634 Y144.935 E.02665
G1 X173.095 Y144.935 E.0169
G1 X174.065 Y145.905 E.04302
G1 X174.065 Y146.444 E.0169
G1 X172.556 Y144.935 E.06692
G1 X172.017 Y144.935 E.0169
G1 X174.065 Y146.983 E.09081
G1 X174.065 Y147.522 E.0169
G1 X171.478 Y144.935 E.11471
G1 X170.94 Y144.935 E.0169
G1 X174.065 Y148.06 E.13861
G1 X174.065 Y148.599 E.0169
G1 X170.401 Y144.935 E.1625
G1 X169.862 Y144.935 E.0169
G1 X174.065 Y149.138 E.1864
G1 X174.065 Y149.677 E.0169
G1 X169.323 Y144.935 E.2103
G1 X168.784 Y144.935 E.0169
G1 X174.065 Y150.216 E.23419
G1 X174.065 Y150.754 E.0169
G1 X168.246 Y144.935 E.25809
G1 X167.707 Y144.935 E.0169
G1 X173.836 Y151.065 E.27186
G1 X173.298 Y151.065 E.0169
G1 X167.168 Y144.935 E.27186
G1 X166.629 Y144.935 E.0169
G1 X172.759 Y151.065 E.27186
G1 X172.22 Y151.065 E.0169
G1 X166.091 Y144.935 E.27186
G1 X165.552 Y144.935 E.0169
G1 X171.681 Y151.065 E.27186
G1 X171.143 Y151.065 E.0169
G1 X165.013 Y144.935 E.27186
G1 X164.474 Y144.935 E.0169
G1 X170.604 Y151.065 E.27186
G1 X170.065 Y151.065 E.0169
G1 X163.935 Y144.935 E.27186
G1 X163.397 Y144.935 E.0169
G1 X169.526 Y151.065 E.27186
G1 X168.987 Y151.065 E.0169
G1 X162.858 Y144.935 E.27186
G1 X162.319 Y144.935 E.0169
G1 X168.449 Y151.065 E.27186
G1 X167.91 Y151.065 E.0169
G1 X161.78 Y144.935 E.27186
G1 X161.241 Y144.935 E.0169
G1 X167.371 Y151.065 E.27186
G1 X166.832 Y151.065 E.0169
G1 X160.703 Y144.935 E.27186
G1 X160.164 Y144.935 E.0169
G1 X166.293 Y151.065 E.27186
G1 X165.755 Y151.065 E.0169
G1 X159.935 Y145.245 E.25811
G1 X159.935 Y145.784 E.0169
G1 X165.216 Y151.065 E.23421
G1 X164.677 Y151.065 E.0169
G1 X159.935 Y146.323 E.21031
G1 X159.935 Y146.862 E.0169
G1 X164.138 Y151.065 E.18642
G1 X163.6 Y151.065 E.0169
G1 X159.935 Y147.4 E.16252
G1 X159.935 Y147.939 E.0169
G1 X163.061 Y151.065 E.13862
G1 X162.522 Y151.065 E.0169
G1 X159.935 Y148.478 E.11473
G1 X159.935 Y149.017 E.0169
G1 X161.983 Y151.065 E.09083
G1 X161.444 Y151.065 E.0169
G1 X159.935 Y149.556 E.06693
G1 X159.935 Y150.094 E.0169
G1 X160.906 Y151.065 E.04304
G1 X160.367 Y151.065 E.0169
G1 X159.766 Y150.464 E.02667
; WIPE_START
G1 X160.367 Y151.065 E-.32311
G1 X160.517 Y151.065 E-.05689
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
    

    

    
        M9711 M0 E0 U176 V244 Z9 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 8.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 44/45
; update layer progress
M73 L44
M991 S0 P43 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X190.398 Y168.602 F60000
G1 Z8.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X190.398 Y175.398 E.22773
G1 X159.602 Y175.398 E1.03198
G1 X159.602 Y168.602 E.22773
G1 X190.338 Y168.602 E1.02997
; COOLING_NODE: 0
M204 S250
M73 P93 R0
G1 X190.79 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6332
M204 S5000
G1 X190.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.98027
G1 X159.21 Y168.21 E.23529
G1 X190.73 Y168.21 E.97841
; WIPE_START
G1 F12000
M204 S8000
G1 X190.738 Y169.21 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I-1.191 J-.251 P1  F60000
G1 X189.467 Y175.234 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42222
G1 F15000
M204 S8000
G1 X190.065 Y174.637 E.02638
G1 X190.065 Y174.101 E.01675
G1 X189.101 Y175.065 E.04257
G1 X188.564 Y175.065 E.01675
G1 X190.065 Y173.564 E.06626
G1 X190.065 Y173.028 E.01675
G1 X188.028 Y175.065 E.08994
G1 X187.492 Y175.065 E.01675
G1 X190.065 Y172.492 E.11363
G1 X190.065 Y171.955 E.01675
G1 X186.955 Y175.065 E.13731
G1 X186.419 Y175.065 E.01675
G1 X190.065 Y171.419 E.161
G1 X190.065 Y170.882 E.01675
G1 X185.882 Y175.065 E.18469
G1 X185.346 Y175.065 E.01675
G1 X190.065 Y170.346 E.20837
G1 X190.065 Y169.809 E.01675
G1 X184.809 Y175.065 E.23206
G1 X184.273 Y175.065 E.01675
G1 X190.065 Y169.273 E.25574
G1 X190.065 Y168.935 E.01055
G1 X189.866 Y168.935 E.0062
G1 X183.737 Y175.065 E.27066
G1 X183.2 Y175.065 E.01675
G1 X189.33 Y168.935 E.27066
G1 X188.793 Y168.935 E.01675
G1 X182.664 Y175.065 E.27066
G1 X182.127 Y175.065 E.01675
G1 X188.257 Y168.935 E.27066
G1 X187.721 Y168.935 E.01675
G1 X181.591 Y175.065 E.27066
G1 X181.055 Y175.065 E.01675
G1 X187.184 Y168.935 E.27066
G1 X186.648 Y168.935 E.01675
G1 X180.518 Y175.065 E.27066
G1 X179.982 Y175.065 E.01675
G1 X186.111 Y168.935 E.27066
G1 X185.575 Y168.935 E.01675
G1 X179.445 Y175.065 E.27066
G1 X178.909 Y175.065 E.01675
G1 X185.038 Y168.935 E.27066
G1 X184.502 Y168.935 E.01675
G1 X178.373 Y175.065 E.27066
G1 X177.836 Y175.065 E.01675
G1 X183.966 Y168.935 E.27066
G1 X183.429 Y168.935 E.01675
G1 X177.3 Y175.065 E.27066
G1 X176.763 Y175.065 E.01675
G1 X182.893 Y168.935 E.27066
G1 X182.356 Y168.935 E.01675
G1 X176.227 Y175.065 E.27066
G1 X175.69 Y175.065 E.01675
G1 X181.82 Y168.935 E.27066
G1 X181.284 Y168.935 E.01675
G1 X175.154 Y175.065 E.27066
G1 X174.618 Y175.065 E.01675
G1 X180.747 Y168.935 E.27066
G1 X180.211 Y168.935 E.01675
G1 X174.081 Y175.065 E.27066
G1 X173.545 Y175.065 E.01675
G1 X179.674 Y168.935 E.27066
G1 X179.138 Y168.935 E.01675
G1 X173.008 Y175.065 E.27066
G1 X172.472 Y175.065 E.01675
G1 X178.602 Y168.935 E.27066
G1 X178.065 Y168.935 E.01675
G1 X171.936 Y175.065 E.27066
G1 X171.399 Y175.065 E.01675
G1 X177.529 Y168.935 E.27066
G1 X176.992 Y168.935 E.01675
G1 X170.863 Y175.065 E.27066
G1 X170.326 Y175.065 E.01675
G1 X176.456 Y168.935 E.27066
G1 X175.919 Y168.935 E.01675
G1 X169.79 Y175.065 E.27066
G1 X169.254 Y175.065 E.01675
G1 X175.383 Y168.935 E.27066
G1 X174.847 Y168.935 E.01675
G1 X168.717 Y175.065 E.27066
G1 X168.181 Y175.065 E.01675
G1 X174.31 Y168.935 E.27066
G1 X173.774 Y168.935 E.01675
G1 X167.644 Y175.065 E.27066
G1 X167.108 Y175.065 E.01675
G1 X173.237 Y168.935 E.27066
G1 X172.701 Y168.935 E.01675
G1 X166.571 Y175.065 E.27066
G1 X166.035 Y175.065 E.01675
G1 X172.165 Y168.935 E.27066
G1 X171.628 Y168.935 E.01675
G1 X165.499 Y175.065 E.27066
G1 X164.962 Y175.065 E.01675
G1 X171.092 Y168.935 E.27066
G1 X170.555 Y168.935 E.01675
G1 X164.426 Y175.065 E.27066
G1 X163.889 Y175.065 E.01675
G1 X170.019 Y168.935 E.27066
G1 X169.483 Y168.935 E.01675
G1 X163.353 Y175.065 E.27066
G1 X162.817 Y175.065 E.01675
G1 X168.946 Y168.935 E.27066
G1 X168.41 Y168.935 E.01675
G1 X162.28 Y175.065 E.27066
G1 X161.744 Y175.065 E.01675
G1 X167.873 Y168.935 E.27066
G1 X167.337 Y168.935 E.01675
G1 X161.207 Y175.065 E.27066
G1 X160.671 Y175.065 E.01675
G1 X166.8 Y168.935 E.27066
G1 X166.264 Y168.935 E.01675
G1 X160.135 Y175.065 E.27066
G1 X159.935 Y175.065 E.00622
G1 X159.935 Y174.728 E.01053
G1 X165.728 Y168.935 E.25578
G1 X165.191 Y168.935 E.01675
G1 X159.935 Y174.191 E.23209
G1 X159.935 Y173.655 E.01675
G1 X164.655 Y168.935 E.2084
G1 X164.118 Y168.935 E.01675
G1 X159.935 Y173.118 E.18472
G1 X159.935 Y172.582 E.01675
G1 X163.582 Y168.935 E.16103
G1 X163.046 Y168.935 E.01675
G1 X159.935 Y172.046 E.13734
G1 X159.935 Y171.509 E.01675
G1 X162.509 Y168.935 E.11366
G1 X161.973 Y168.935 E.01675
G1 X159.935 Y170.973 E.08997
G1 X159.935 Y170.436 E.01675
G1 X161.436 Y168.935 E.06629
G1 X160.9 Y168.935 E.01675
G1 X159.935 Y169.9 E.0426
G1 X159.935 Y169.364 E.01675
G1 X160.533 Y168.766 E.02641
; COOLING_NODE: 1
; WIPE_START
G1 X159.935 Y169.364 E-.32138
G1 X159.935 Y169.518 E-.05862
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I.32 J1.174 P1  F60000
G1 X182.398 Y163.398 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X159.602 Y163.398 E.7639
G1 X159.602 Y156.602 E.22773
G1 X182.398 Y156.602 E.7639
G1 X182.398 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X182.79 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6332
M204 S5000
G1 X159.21 Y163.79 E.73194
G1 X159.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.73194
G1 X182.79 Y163.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X181.79 Y163.733 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P94 R0
G3 Z9.2 I1.02 J-.663 P1  F60000
G1 X181.466 Y163.234 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42283
G1 F15000
M204 S8000
G1 X182.065 Y162.636 E.02647
G1 X182.065 Y162.099 E.0168
G1 X181.099 Y163.065 E.04273
G1 X180.561 Y163.065 E.0168
G1 X182.065 Y161.561 E.06649
G1 X182.065 Y161.024 E.0168
G1 X180.024 Y163.065 E.09026
G1 X179.487 Y163.065 E.0168
G1 X182.065 Y160.487 E.11402
G1 X182.065 Y159.95 E.0168
G1 X178.95 Y163.065 E.13778
G1 X178.412 Y163.065 E.0168
G1 X182.065 Y159.412 E.16154
G1 X182.065 Y158.875 E.0168
G1 X177.875 Y163.065 E.18531
G1 X177.338 Y163.065 E.0168
G1 X182.065 Y158.338 E.20907
G1 X182.065 Y157.8 E.0168
G1 X176.8 Y163.065 E.23283
G1 X176.263 Y163.065 E.0168
G1 X182.065 Y157.263 E.25659
G1 X182.065 Y156.935 E.01025
G1 X181.855 Y156.935 E.00655
G1 X175.726 Y163.065 E.2711
G1 X175.189 Y163.065 E.0168
G1 X181.318 Y156.935 E.2711
G1 X180.781 Y156.935 E.0168
G1 X174.651 Y163.065 E.2711
G1 X174.114 Y163.065 E.0168
G1 X180.244 Y156.935 E.2711
G1 X179.706 Y156.935 E.0168
G1 X173.577 Y163.065 E.2711
G1 X173.039 Y163.065 E.0168
G1 X179.169 Y156.935 E.2711
G1 X178.632 Y156.935 E.0168
G1 X172.502 Y163.065 E.2711
G1 X171.965 Y163.065 E.0168
G1 X178.095 Y156.935 E.2711
G1 X177.557 Y156.935 E.0168
G1 X171.428 Y163.065 E.2711
G1 X170.89 Y163.065 E.0168
G1 X177.02 Y156.935 E.2711
G1 X176.483 Y156.935 E.0168
G1 X170.353 Y163.065 E.2711
G1 X169.816 Y163.065 E.0168
G1 X175.945 Y156.935 E.2711
G1 X175.408 Y156.935 E.0168
G1 X169.279 Y163.065 E.2711
G1 X168.741 Y163.065 E.0168
G1 X174.871 Y156.935 E.2711
G1 X174.334 Y156.935 E.0168
G1 X168.204 Y163.065 E.2711
G1 X167.667 Y163.065 E.0168
G1 X173.796 Y156.935 E.2711
G1 X173.259 Y156.935 E.0168
G1 X167.129 Y163.065 E.2711
G1 X166.592 Y163.065 E.0168
G1 X172.722 Y156.935 E.2711
G1 X172.184 Y156.935 E.0168
G1 X166.055 Y163.065 E.2711
G1 X165.518 Y163.065 E.0168
G1 X171.647 Y156.935 E.2711
G1 X171.11 Y156.935 E.0168
G1 X164.98 Y163.065 E.2711
G1 X164.443 Y163.065 E.0168
G1 X170.573 Y156.935 E.2711
G1 X170.035 Y156.935 E.0168
G1 X163.906 Y163.065 E.2711
G1 X163.369 Y163.065 E.0168
G1 X169.498 Y156.935 E.2711
G1 X168.961 Y156.935 E.0168
G1 X162.831 Y163.065 E.2711
G1 X162.294 Y163.065 E.0168
G1 X168.424 Y156.935 E.2711
G1 X167.886 Y156.935 E.0168
G1 X161.757 Y163.065 E.2711
G1 X161.219 Y163.065 E.0168
G1 X167.349 Y156.935 E.2711
G1 X166.812 Y156.935 E.0168
G1 X160.682 Y163.065 E.2711
G1 X160.145 Y163.065 E.0168
G1 X166.274 Y156.935 E.2711
G1 X165.737 Y156.935 E.0168
G1 X159.935 Y162.737 E.25661
G1 X159.935 Y162.2 E.0168
G1 X165.2 Y156.935 E.23285
G1 X164.663 Y156.935 E.0168
G1 X159.935 Y161.663 E.20908
G1 X159.935 Y161.125 E.0168
G1 X164.125 Y156.935 E.18532
G1 X163.588 Y156.935 E.0168
G1 X159.935 Y160.588 E.16156
G1 X159.935 Y160.051 E.0168
G1 X163.051 Y156.935 E.1378
G1 X162.514 Y156.935 E.0168
G1 X159.935 Y159.514 E.11403
G1 X159.935 Y158.976 E.0168
G1 X161.976 Y156.935 E.09027
G1 X161.439 Y156.935 E.0168
G1 X159.935 Y158.439 E.06651
G1 X159.935 Y157.902 E.0168
G1 X160.902 Y156.935 E.04275
G1 X160.364 Y156.935 E.0168
G1 X159.766 Y157.534 E.02649
; COOLING_NODE: 2
; WIPE_START
G1 X160.364 Y156.935 E-.32186
G1 X160.517 Y156.935 E-.05814
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I.451 J1.13 P1  F60000
G1 X174.398 Y151.398 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X159.602 Y151.398 E.49581
G1 X159.602 Y144.602 E.22773
G1 X174.398 Y144.602 E.49581
G1 X174.398 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.79 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6332
M204 S5000
G1 X159.21 Y151.79 E.48362
G1 X159.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.48362
G1 X174.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X173.79 Y151.734 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I1.019 J-.665 P1  F60000
G1 X173.464 Y151.234 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4239
G1 F15000
M204 S8000
G1 X174.065 Y150.634 E.02665
G1 X174.065 Y150.095 E.0169
G1 X173.095 Y151.065 E.04302
G1 X172.556 Y151.065 E.0169
G1 X174.065 Y149.556 E.06692
G1 X174.065 Y149.017 E.0169
G1 X172.017 Y151.065 E.09081
G1 X171.478 Y151.065 E.0169
G1 X174.065 Y148.478 E.11471
G1 X174.065 Y147.94 E.0169
G1 X170.94 Y151.065 E.13861
G1 X170.401 Y151.065 E.0169
G1 X174.065 Y147.401 E.1625
G1 X174.065 Y146.862 E.0169
G1 X169.862 Y151.065 E.1864
G1 X169.323 Y151.065 E.0169
G1 X174.065 Y146.323 E.2103
G1 X174.065 Y145.785 E.0169
G1 X168.784 Y151.065 E.23419
G1 X168.246 Y151.065 E.0169
G1 X174.065 Y145.246 E.25809
G1 X174.065 Y144.935 E.00974
G1 X173.836 Y144.935 E.00716
G1 X167.707 Y151.065 E.27186
G1 X167.168 Y151.065 E.0169
G1 X173.298 Y144.935 E.27186
G1 X172.759 Y144.935 E.0169
G1 X166.629 Y151.065 E.27186
G1 X166.091 Y151.065 E.0169
G1 X172.22 Y144.935 E.27186
G1 X171.681 Y144.935 E.0169
G1 X165.552 Y151.065 E.27186
G1 X165.013 Y151.065 E.0169
G1 X171.143 Y144.935 E.27186
G1 X170.604 Y144.935 E.0169
G1 X164.474 Y151.065 E.27186
G1 X163.935 Y151.065 E.0169
G1 X170.065 Y144.935 E.27186
G1 X169.526 Y144.935 E.0169
G1 X163.397 Y151.065 E.27186
G1 X162.858 Y151.065 E.0169
G1 X168.987 Y144.935 E.27186
G1 X168.449 Y144.935 E.0169
G1 X162.319 Y151.065 E.27186
G1 X161.78 Y151.065 E.0169
G1 X167.91 Y144.935 E.27186
G1 X167.371 Y144.935 E.0169
G1 X161.241 Y151.065 E.27186
G1 X160.703 Y151.065 E.0169
G1 X166.832 Y144.935 E.27186
G1 X166.293 Y144.935 E.0169
G1 X160.164 Y151.065 E.27186
G1 X159.935 Y151.065 E.00717
G1 X159.935 Y150.755 E.00973
G1 X165.755 Y144.935 E.25811
G1 X165.216 Y144.935 E.0169
G1 X159.935 Y150.216 E.23421
G1 X159.935 Y149.677 E.0169
G1 X164.677 Y144.935 E.21031
G1 X164.138 Y144.935 E.0169
G1 X159.935 Y149.138 E.18642
G1 X159.935 Y148.6 E.0169
G1 X163.6 Y144.935 E.16252
G1 X163.061 Y144.935 E.0169
G1 X159.935 Y148.061 E.13862
G1 X159.935 Y147.522 E.0169
G1 X162.522 Y144.935 E.11473
G1 X161.983 Y144.935 E.0169
G1 X159.935 Y146.983 E.09083
G1 X159.935 Y146.444 E.0169
G1 X161.444 Y144.935 E.06693
G1 X160.906 Y144.935 E.0169
G1 X159.935 Y145.906 E.04304
G1 X159.935 Y145.367 E.0169
M73 P95 R0
G1 X160.536 Y144.766 E.02667
; WIPE_START
G1 X159.935 Y145.367 E-.32312
G1 X159.935 Y145.517 E-.05689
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
    

    

    
        M9711 M0 E0 U176 V244 Z9.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 45/45
; update layer progress
M73 L45
M991 S0 P44 ;notify layer change
M106 S198.9
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X190.79 Y168.21 F60000
G1 Z9
G1 E.4 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F6366
M204 S5000
G1 X190.79 Y175.79 E.23529
G1 X159.21 Y175.79 E.98027
G1 X159.21 Y168.21 E.23529
G1 X190.73 Y168.21 E.97841
M204 S10000
G1 X190.083 Y168.417 F60000
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X190.583 Y168.917 E.02193
G1 X190.716 Y169.051
G1 X190.716 Y169.584
G1 X190.583 Y169.45
G1 X189.55 Y168.417 E.04534
G1 X189.416 Y168.284
G1 X188.883 Y168.284
G1 X189.017 Y168.417
G1 X190.583 Y169.983 E.06875
G1 X190.716 Y170.117
G1 X190.716 Y170.65
G1 X190.583 Y170.517
G1 X188.483 Y168.417 E.09216
G1 X188.35 Y168.284
G1 X187.816 Y168.284
G1 X187.95 Y168.417
G1 X190.583 Y171.05 E.11557
G1 X190.716 Y171.184
G1 X190.716 Y171.717
G1 X190.583 Y171.583
G1 X187.417 Y168.417 E.13898
G1 X187.283 Y168.284
G1 X186.75 Y168.284
G1 X186.883 Y168.417
G1 X190.583 Y172.117 E.16239
G1 X190.716 Y172.25
G1 X190.716 Y172.783
G1 X190.583 Y172.65
G1 X186.35 Y168.417 E.18579
G1 X186.217 Y168.284
G1 X185.683 Y168.284
G1 X185.817 Y168.417
G1 X190.583 Y173.183 E.2092
G1 X190.716 Y173.317
G1 X190.716 Y173.85
G1 X190.583 Y173.716
G1 X185.284 Y168.417 E.23261
G1 X185.15 Y168.284
G1 X184.617 Y168.284
G1 X184.75 Y168.417
G1 X190.583 Y174.25 E.25602
G1 X190.716 Y174.383
G1 X190.716 Y174.916
G1 X190.583 Y174.783
G1 X184.217 Y168.417 E.27943
G1 X184.084 Y168.284
G1 X183.55 Y168.284
G1 X183.684 Y168.417
G1 X190.583 Y175.316 E.30284
G1 X190.716 Y175.45
G1 X190.45 Y175.716
G1 X190.316 Y175.583
G1 X183.151 Y168.417 E.31454
G1 X183.017 Y168.284
G1 X182.484 Y168.284
G1 X182.617 Y168.417
G1 X189.783 Y175.583 E.31454
G1 X189.916 Y175.716
G1 X189.383 Y175.716
G1 X189.249 Y175.583
G1 X182.084 Y168.417 E.31454
G1 X181.951 Y168.284
G1 X181.417 Y168.284
G1 X181.551 Y168.417
G1 X188.716 Y175.583 E.31454
G1 X188.85 Y175.716
G1 X188.317 Y175.716
G1 X188.183 Y175.583
G1 X181.018 Y168.417 E.31454
G1 X180.884 Y168.284
G1 X180.351 Y168.284
G1 X180.484 Y168.417
G1 X187.65 Y175.583 E.31454
G1 X187.783 Y175.716
G1 X187.25 Y175.716
G1 X187.116 Y175.583
G1 X179.951 Y168.417 E.31454
G1 X179.818 Y168.284
G1 X179.284 Y168.284
G1 X179.418 Y168.417
G1 X186.583 Y175.583 E.31454
G1 X186.717 Y175.716
G1 X186.184 Y175.716
G1 X186.05 Y175.583
G1 X178.885 Y168.417 E.31454
G1 X178.751 Y168.284
G1 X178.218 Y168.284
G1 X178.351 Y168.417
G1 X185.517 Y175.583 E.31454
G1 X185.65 Y175.716
G1 X185.117 Y175.716
G1 X184.983 Y175.583
G1 X177.818 Y168.417 E.31454
G1 X177.684 Y168.284
G1 X177.151 Y168.284
G1 X177.285 Y168.417
G1 X184.45 Y175.583 E.31454
G1 X184.584 Y175.716
G1 X184.05 Y175.716
G1 X183.917 Y175.583
G1 X176.752 Y168.417 E.31454
G1 X176.618 Y168.284
G1 X176.085 Y168.284
G1 X176.218 Y168.417
G1 X183.384 Y175.583 E.31454
G1 X183.517 Y175.716
G1 X182.984 Y175.716
G1 X182.85 Y175.583
G1 X175.685 Y168.417 E.31454
G1 X175.551 Y168.284
G1 X175.018 Y168.284
G1 X175.152 Y168.417
G1 X182.317 Y175.583 E.31454
G1 X182.451 Y175.716
G1 X181.917 Y175.716
G1 X181.784 Y175.583
G1 X174.619 Y168.417 E.31454
G1 X174.485 Y168.284
G1 X173.952 Y168.284
G1 X174.085 Y168.417
G1 X181.251 Y175.583 E.31454
G1 X181.384 Y175.716
G1 X180.851 Y175.716
G1 X180.717 Y175.583
G1 X173.552 Y168.417 E.31454
G1 X173.418 Y168.284
G1 X172.885 Y168.284
G1 X173.019 Y168.417
G1 X180.184 Y175.583 E.31454
G1 X180.318 Y175.716
G1 X179.784 Y175.716
G1 X179.651 Y175.583
G1 X172.486 Y168.417 E.31454
G1 X172.352 Y168.284
G1 X171.819 Y168.284
G1 X171.952 Y168.417
G1 X179.118 Y175.583 E.31454
G1 X179.251 Y175.716
G1 X178.718 Y175.716
G1 X178.584 Y175.583
G1 X171.419 Y168.417 E.31454
G1 X171.285 Y168.284
G1 X170.752 Y168.284
G1 X170.886 Y168.417
G1 X178.051 Y175.583 E.31454
G1 X178.185 Y175.716
G1 X177.651 Y175.716
G1 X177.518 Y175.583
G1 X170.353 Y168.417 E.31454
G1 X170.219 Y168.284
G1 X169.686 Y168.284
G1 X169.819 Y168.417
G1 X176.985 Y175.583 E.31454
G1 X177.118 Y175.716
G1 X176.585 Y175.716
G1 X176.451 Y175.583
G1 X169.286 Y168.417 E.31454
G1 X169.152 Y168.284
G1 X168.619 Y168.284
G1 X168.753 Y168.417
G1 X175.918 Y175.583 E.31454
G1 X176.052 Y175.716
G1 X175.518 Y175.716
G1 X175.385 Y175.583
G1 X168.219 Y168.417 E.31454
G1 X168.086 Y168.284
G1 X167.553 Y168.284
G1 X167.686 Y168.417
G1 X174.851 Y175.583 E.31454
G1 X174.985 Y175.716
G1 X174.452 Y175.716
G1 X174.318 Y175.583
G1 X167.153 Y168.417 E.31454
G1 X167.019 Y168.284
G1 X166.486 Y168.284
G1 X166.62 Y168.417
G1 X173.785 Y175.583 E.31454
G1 X173.919 Y175.716
G1 X173.385 Y175.716
G1 X173.252 Y175.583
G1 X166.086 Y168.417 E.31454
G1 X165.953 Y168.284
G1 X165.42 Y168.284
G1 X165.553 Y168.417
G1 X172.718 Y175.583 E.31454
G1 X172.852 Y175.716
G1 X172.319 Y175.716
G1 X172.185 Y175.583
G1 X165.02 Y168.417 E.31454
G1 X164.886 Y168.284
G1 X164.353 Y168.284
G1 X164.487 Y168.417
G1 X171.652 Y175.583 E.31454
G1 X171.786 Y175.716
G1 X171.252 Y175.716
G1 X171.119 Y175.583
G1 X163.953 Y168.417 E.31454
G1 X163.82 Y168.284
G1 X163.287 Y168.284
G1 X163.42 Y168.417
G1 X170.585 Y175.583 E.31454
G1 X170.719 Y175.716
G1 X170.186 Y175.716
G1 X170.052 Y175.583
G1 X162.887 Y168.417 E.31454
G1 X162.753 Y168.284
G1 X162.22 Y168.284
G1 X162.354 Y168.417
M73 P96 R0
G1 X169.519 Y175.583 E.31454
G1 X169.653 Y175.716
G1 X169.119 Y175.716
G1 X168.986 Y175.583
G1 X161.82 Y168.417 E.31454
G1 X161.687 Y168.284
G1 X161.153 Y168.284
G1 X161.287 Y168.417
G1 X168.452 Y175.583 E.31454
G1 X168.586 Y175.716
G1 X168.053 Y175.716
G1 X167.919 Y175.583
G1 X160.754 Y168.417 E.31454
G1 X160.62 Y168.284
G1 X160.087 Y168.284
G1 X160.221 Y168.417
G1 X167.386 Y175.583 E.31454
G1 X167.52 Y175.716
G1 X166.986 Y175.716
G1 X166.853 Y175.583
G1 X159.687 Y168.417 E.31454
G1 X159.554 Y168.284
G1 X159.284 Y168.547
G1 X159.417 Y168.681
G1 X166.319 Y175.583 E.30298
G1 X166.453 Y175.716
G1 X165.92 Y175.716
G1 X165.786 Y175.583
G1 X159.417 Y169.214 E.27958
G1 X159.284 Y169.08
G1 X159.284 Y169.614
G1 X159.417 Y169.747
G1 X165.253 Y175.583 E.25617
G1 X165.386 Y175.716
G1 X164.853 Y175.716
G1 X164.72 Y175.583
G1 X159.417 Y170.28 E.23276
G1 X159.284 Y170.147
G1 X159.284 Y170.68
G1 X159.417 Y170.814
G1 X164.186 Y175.583 E.20935
G1 X164.32 Y175.716
G1 X163.787 Y175.716
G1 X163.653 Y175.583
G1 X159.417 Y171.347 E.18594
G1 X159.284 Y171.213
G1 X159.284 Y171.747
G1 X159.417 Y171.88
G1 X163.12 Y175.583 E.16253
G1 X163.253 Y175.716
G1 X162.72 Y175.716
G1 X162.587 Y175.583
G1 X159.417 Y172.413 E.13912
G1 X159.284 Y172.28
G1 X159.284 Y172.813
G1 X159.417 Y172.947
G1 X162.053 Y175.583 E.11571
G1 X162.187 Y175.716
G1 X161.654 Y175.716
G1 X161.52 Y175.583
G1 X159.417 Y173.48 E.0923
G1 X159.284 Y173.346
G1 X159.284 Y173.88
G1 X159.417 Y174.013
G1 X160.987 Y175.583 E.06889
G1 X161.12 Y175.716
G1 X160.587 Y175.716
G1 X160.454 Y175.583
G1 X159.417 Y174.546 E.04548
G1 X159.284 Y174.413
G1 X159.284 Y174.946
G1 X159.417 Y175.08
G1 X159.92 Y175.583 E.02208
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X159.417 Y175.08 E-.27025
G1 X159.284 Y174.946 E-.07182
G1 X159.284 Y174.846 E-.03794
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I.518 J1.101 P1  F60000
G1 X182.79 Y163.79 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Outer wall
G1 F6366
M204 S5000
G1 X159.21 Y163.79 E.73194
G1 X159.21 Y156.21 E.23529
G1 X182.79 Y156.21 E.73194
G1 X182.79 Y163.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X181.79 Y163.733 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I1.208 J.146 P1  F60000
G1 X182.583 Y157.184 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X181.816 Y156.417 E.03366
G1 X181.682 Y156.284
G1 X181.149 Y156.284
G1 X181.283 Y156.417
G1 X182.583 Y157.717 E.05707
G1 X182.716 Y157.851
G1 X182.716 Y158.384
G1 X182.583 Y158.251
G1 X180.749 Y156.417 E.08048
G1 X180.616 Y156.284
G1 X180.082 Y156.284
G1 X180.216 Y156.417
G1 X182.583 Y158.784 E.10389
G1 X182.716 Y158.918
G1 X182.716 Y159.451
G1 X182.583 Y159.317
G1 X179.683 Y156.417 E.1273
G1 X179.549 Y156.284
G1 X179.016 Y156.284
G1 X179.15 Y156.417
G1 X182.583 Y159.85 E.15071
G1 X182.716 Y159.984
G1 X182.716 Y160.517
G1 X182.583 Y160.384
G1 X178.616 Y156.417 E.17412
G1 X178.483 Y156.284
G1 X177.949 Y156.284
G1 X178.083 Y156.417
G1 X182.583 Y160.917 E.19752
G1 X182.716 Y161.051
G1 X182.716 Y161.584
G1 X182.583 Y161.45
G1 X177.55 Y156.417 E.22093
G1 X177.416 Y156.284
G1 X176.883 Y156.284
G1 X177.017 Y156.417
G1 X182.583 Y161.984 E.24434
G1 X182.716 Y162.117
G1 X182.716 Y162.65
G1 X182.583 Y162.517
G1 X176.483 Y156.417 E.26775
G1 X176.35 Y156.284
G1 X175.816 Y156.284
G1 X175.95 Y156.417
G1 X182.583 Y163.05 E.29116
G1 X182.716 Y163.184
G1 X182.716 Y163.716
G1 X182.582 Y163.583
G1 X175.417 Y156.417 E.31454
G1 X175.283 Y156.284
G1 X174.75 Y156.284
G1 X174.883 Y156.417
G1 X182.049 Y163.583 E.31454
G1 X182.182 Y163.716
G1 X181.649 Y163.716
G1 X181.515 Y163.583
G1 X174.35 Y156.417 E.31454
G1 X174.217 Y156.284
G1 X173.683 Y156.284
G1 X173.817 Y156.417
G1 X180.982 Y163.583 E.31454
G1 X181.116 Y163.716
G1 X180.583 Y163.716
G1 X180.449 Y163.583
G1 X173.284 Y156.417 E.31454
G1 X173.15 Y156.284
G1 X172.617 Y156.284
G1 X172.75 Y156.417
G1 X179.916 Y163.583 E.31454
G1 X180.049 Y163.716
G1 X179.516 Y163.716
G1 X179.382 Y163.583
G1 X172.217 Y156.417 E.31454
G1 X172.084 Y156.284
G1 X171.55 Y156.284
G1 X171.684 Y156.417
G1 X178.849 Y163.583 E.31454
G1 X178.983 Y163.716
G1 X178.45 Y163.716
G1 X178.316 Y163.583
G1 X171.151 Y156.417 E.31454
G1 X171.017 Y156.284
G1 X170.484 Y156.284
G1 X170.617 Y156.417
G1 X177.783 Y163.583 E.31454
G1 X177.916 Y163.716
G1 X177.383 Y163.716
G1 X177.249 Y163.583
G1 X170.084 Y156.417 E.31454
G1 X169.951 Y156.284
G1 X169.417 Y156.284
G1 X169.551 Y156.417
G1 X176.716 Y163.583 E.31454
G1 X176.85 Y163.716
G1 X176.317 Y163.716
G1 X176.183 Y163.583
G1 X169.018 Y156.417 E.31454
G1 X168.884 Y156.284
G1 X168.351 Y156.284
G1 X168.484 Y156.417
G1 X175.65 Y163.583 E.31454
G1 X175.783 Y163.716
G1 X175.25 Y163.716
G1 X175.116 Y163.583
G1 X167.951 Y156.417 E.31454
G1 X167.817 Y156.284
G1 X167.284 Y156.284
G1 X167.418 Y156.417
G1 X174.583 Y163.583 E.31454
G1 X174.717 Y163.716
G1 X174.184 Y163.716
G1 X174.05 Y163.583
G1 X166.885 Y156.417 E.31454
G1 X166.751 Y156.284
G1 X166.218 Y156.284
G1 X166.351 Y156.417
G1 X173.517 Y163.583 E.31454
G1 X173.65 Y163.716
G1 X173.117 Y163.716
G1 X172.983 Y163.583
G1 X165.818 Y156.417 E.31454
G1 X165.684 Y156.284
G1 X165.151 Y156.284
G1 X165.285 Y156.417
G1 X172.45 Y163.583 E.31454
G1 X172.584 Y163.716
G1 X172.05 Y163.716
G1 X171.917 Y163.583
G1 X164.752 Y156.417 E.31454
G1 X164.618 Y156.284
G1 X164.085 Y156.284
G1 X164.218 Y156.417
G1 X171.384 Y163.583 E.31454
G1 X171.517 Y163.716
G1 X170.984 Y163.716
G1 X170.85 Y163.583
G1 X163.685 Y156.417 E.31454
G1 X163.551 Y156.284
G1 X163.018 Y156.284
G1 X163.152 Y156.417
G1 X170.317 Y163.583 E.31454
G1 X170.451 Y163.716
G1 X169.917 Y163.716
G1 X169.784 Y163.583
M73 P97 R0
G1 X162.619 Y156.417 E.31454
G1 X162.485 Y156.284
G1 X161.952 Y156.284
G1 X162.085 Y156.417
G1 X169.251 Y163.583 E.31454
G1 X169.384 Y163.716
G1 X168.851 Y163.716
G1 X168.717 Y163.583
G1 X161.552 Y156.417 E.31454
G1 X161.418 Y156.284
G1 X160.885 Y156.284
G1 X161.019 Y156.417
G1 X168.184 Y163.583 E.31454
G1 X168.318 Y163.716
G1 X167.784 Y163.716
G1 X167.651 Y163.583
G1 X160.486 Y156.417 E.31454
G1 X160.352 Y156.284
G1 X159.819 Y156.284
G1 X159.952 Y156.417
G1 X167.118 Y163.583 E.31454
G1 X167.251 Y163.716
G1 X166.718 Y163.716
G1 X166.584 Y163.583
G1 X159.419 Y156.417 E.31454
G1 X159.285 Y156.284
G1 X159.284 Y156.815
G1 X159.417 Y156.949
G1 X166.051 Y163.583 E.29121
G1 X166.185 Y163.716
G1 X165.651 Y163.716
G1 X165.518 Y163.583
G1 X159.417 Y157.482 E.2678
G1 X159.284 Y157.349
G1 X159.284 Y157.882
G1 X159.417 Y158.016
G1 X164.984 Y163.583 E.24439
G1 X165.118 Y163.716
G1 X164.585 Y163.716
G1 X164.451 Y163.583
G1 X159.417 Y158.549 E.22098
G1 X159.284 Y158.415
G1 X159.284 Y158.948
G1 X159.417 Y159.082
G1 X163.918 Y163.583 E.19757
G1 X164.052 Y163.716
G1 X163.518 Y163.716
G1 X163.385 Y163.583
G1 X159.417 Y159.615 E.17416
G1 X159.284 Y159.482
G1 X159.284 Y160.015
G1 X159.417 Y160.149
G1 X162.851 Y163.583 E.15075
G1 X162.985 Y163.716
G1 X162.452 Y163.716
G1 X162.318 Y163.583
G1 X159.417 Y160.682 E.12734
G1 X159.284 Y160.548
G1 X159.284 Y161.081
G1 X159.417 Y161.215
G1 X161.785 Y163.583 E.10393
G1 X161.919 Y163.716
G1 X161.385 Y163.716
G1 X161.252 Y163.583
G1 X159.417 Y161.748 E.08052
G1 X159.284 Y161.615
G1 X159.284 Y162.148
G1 X159.417 Y162.282
G1 X160.718 Y163.583 E.05711
G1 X160.852 Y163.716
G1 X160.319 Y163.716
G1 X160.185 Y163.583
G1 X159.417 Y162.815 E.03371
; COOLING_NODE: 2
; WIPE_START
M204 S8000
G1 X160.124 Y163.522 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I.76 J.95 P1  F60000
G1 X174.79 Y151.79 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Outer wall
G1 F6366
M204 S5000
G1 X159.21 Y151.79 E.48362
G1 X159.21 Y144.21 E.23529
G1 X174.79 Y144.21 E.48362
G1 X174.79 Y151.73 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X173.79 Y151.734 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I1.216 J.049 P1  F60000
G1 X174.082 Y144.417 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X174.583 Y144.918 E.02198
G1 X174.716 Y145.052
G1 X174.716 Y145.585
G1 X174.583 Y145.451
G1 X173.549 Y144.417 E.04539
G1 X173.415 Y144.284
G1 X172.882 Y144.284
G1 X173.015 Y144.417
G1 X174.583 Y145.985 E.0688
G1 X174.716 Y146.118
G1 X174.716 Y146.652
G1 X174.583 Y146.518
G1 X172.482 Y144.417 E.09221
G1 X172.348 Y144.284
G1 X171.815 Y144.284
G1 X171.949 Y144.417
G1 X174.583 Y147.051 E.11562
G1 X174.716 Y147.185
G1 X174.716 Y147.718
G1 X174.583 Y147.584
G1 X171.416 Y144.417 E.13903
G1 X171.282 Y144.284
G1 X170.749 Y144.284
G1 X170.882 Y144.417
G1 X174.583 Y148.118 E.16244
G1 X174.716 Y148.251
M73 P98 R0
G1 X174.716 Y148.785
G1 X174.583 Y148.651
G1 X170.349 Y144.417 E.18584
G1 X170.215 Y144.284
G1 X169.682 Y144.284
G1 X169.816 Y144.417
G1 X174.583 Y149.184 E.20925
G1 X174.716 Y149.318
G1 X174.716 Y149.851
G1 X174.583 Y149.717
G1 X169.283 Y144.417 E.23266
G1 X169.149 Y144.284
G1 X168.616 Y144.284
G1 X168.749 Y144.417
G1 X174.583 Y150.251 E.25607
G1 X174.716 Y150.384
G1 X174.716 Y150.918
G1 X174.583 Y150.784
G1 X168.216 Y144.417 E.27948
G1 X168.082 Y144.284
G1 X167.549 Y144.284
G1 X167.683 Y144.417
G1 X174.583 Y151.317 E.30289
G1 X174.716 Y151.451
G1 X174.448 Y151.716
G1 X174.315 Y151.583
G1 X167.15 Y144.417 E.31454
G1 X167.016 Y144.284
G1 X166.483 Y144.284
G1 X166.616 Y144.417
G1 X173.782 Y151.583 E.31454
G1 X173.915 Y151.716
G1 X173.382 Y151.716
G1 X173.248 Y151.583
G1 X166.083 Y144.417 E.31454
G1 X165.949 Y144.284
G1 X165.416 Y144.284
G1 X165.55 Y144.417
G1 X172.715 Y151.583 E.31454
G1 X172.849 Y151.716
G1 X172.315 Y151.716
G1 X172.182 Y151.583
G1 X165.017 Y144.417 E.31454
G1 X164.883 Y144.284
G1 X164.35 Y144.284
G1 X164.483 Y144.417
G1 X171.649 Y151.583 E.31454
G1 X171.782 Y151.716
G1 X171.249 Y151.716
G1 X171.115 Y151.583
G1 X163.95 Y144.417 E.31454
G1 X163.816 Y144.284
G1 X163.283 Y144.284
G1 X163.417 Y144.417
G1 X170.582 Y151.583 E.31454
G1 X170.716 Y151.716
G1 X170.182 Y151.716
G1 X170.049 Y151.583
G1 X162.883 Y144.417 E.31454
G1 X162.75 Y144.284
G1 X162.217 Y144.284
G1 X162.35 Y144.417
G1 X169.515 Y151.583 E.31454
G1 X169.649 Y151.716
G1 X169.116 Y151.716
G1 X168.982 Y151.583
G1 X161.817 Y144.417 E.31454
G1 X161.683 Y144.284
G1 X161.15 Y144.284
G1 X161.284 Y144.417
G1 X168.449 Y151.583 E.31454
G1 X168.583 Y151.716
G1 X168.049 Y151.716
G1 X167.916 Y151.583
G1 X160.75 Y144.417 E.31454
G1 X160.617 Y144.284
G1 X160.084 Y144.284
G1 X160.217 Y144.417
G1 X167.382 Y151.583 E.31454
G1 X167.516 Y151.716
G1 X166.983 Y151.716
G1 X166.849 Y151.583
G1 X159.684 Y144.417 E.31454
G1 X159.55 Y144.284
G1 X159.284 Y144.55
G1 X159.417 Y144.684
G1 X166.316 Y151.583 E.30283
G1 X166.45 Y151.716
G1 X165.916 Y151.716
G1 X165.783 Y151.583
G1 X159.417 Y145.217 E.27943
G1 X159.284 Y145.084
G1 X159.284 Y145.617
G1 X159.417 Y145.751
G1 X165.249 Y151.583 E.25602
G1 X165.383 Y151.716
G1 X164.85 Y151.716
G1 X164.716 Y151.583
G1 X159.417 Y146.284 E.23261
G1 X159.284 Y146.15
G1 X159.284 Y146.683
G1 X159.417 Y146.817
G1 X164.183 Y151.583 E.2092
G1 X164.317 Y151.716
G1 X163.783 Y151.716
G1 X163.65 Y151.583
G1 X159.417 Y147.35 E.18579
G1 X159.284 Y147.217
G1 X159.284 Y147.75
G1 X159.417 Y147.884
G1 X163.116 Y151.583 E.16238
G1 X163.25 Y151.716
G1 X162.717 Y151.716
G1 X162.583 Y151.583
G1 X159.417 Y148.417 E.13897
G1 X159.284 Y148.283
G1 X159.284 Y148.816
G1 X159.417 Y148.95
G1 X162.05 Y151.583 E.11556
G1 X162.184 Y151.716
G1 X161.65 Y151.716
G1 X161.517 Y151.583
G1 X159.417 Y149.483 E.09215
G1 X159.284 Y149.35
G1 X159.284 Y149.883
G1 X159.417 Y150.017
G1 X160.983 Y151.583 E.06874
G1 X161.117 Y151.716
G1 X160.584 Y151.716
G1 X160.45 Y151.583
G1 X159.417 Y150.55 E.04533
G1 X159.284 Y150.416
G1 X159.284 Y150.95
G1 X159.417 Y151.083
G1 X159.917 Y151.583 E.02193
; WIPE_START
M204 S8000
G1 X159.417 Y151.083 E-.26841
G1 X159.284 Y150.95 E-.07182
G1 X159.284 Y150.845 E-.03977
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
    

    

    
        M9711 M0 E0 U176 V244 Z9.4 S11 C10 O0 T3000
    

    
    
    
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
G1 Z9.4 F900 ; lower z a little
M1002 judge_flag timelapse_record_flag
M622 J1
    G150.3
    M400 ; wait all motion done
    M991 S0 P-1 ;end smooth timelapse at safe pos
    M400 S5 ;wait for last picture to be taken
M623  ;end of "timelapse_record_flag"

G90
G1 Z19 F900 ; lower z a little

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

    
        G1 Z104.5 F600
        G1 Z102.5
    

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

