; HEADER_BLOCK_START
; BambuStudio 02.07.01.57
; model printing time: 11m 44s; total estimated time: 16m 52s
; total layer number: 12
; total filament length [mm] : 2886.66
; total filament volume [cm^3] : 6943.23
; total filament weight [g] : 8.75
; filament_density: 1.26
; filament_diameter: 1.75
; max_z_height: 2.40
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
M73 P0 R16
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
    
M73 P1 R16
    G1 E-3 F1800
    M400 P500
    G150.2
    G150.1


G91
M73 P2 R16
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
M73 P3 R16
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
M73 P29 R11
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
    G29 A1 O X132.5 Y137.5 I85 J45 R 
    M400
M623
    
M622 J2
    M1002 gcode_claim_action : 1
    
        G29.20 A4
        G29 A2 O X132.5 Y137.5 I85 J45 R
    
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
; layer num/total_layer_count: 1/12
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
M106 P2 S0
; OBJECT_ID: 15
G1 X210.344 Y169.902 F60000
M204 S6000
M73 P30 R11
G1 Z.4
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X210.455 Y170.021 E.00611
G3 X207.404 Y168.644 I-2.955 J2.479 E.78151
G1 X207.596 Y168.644 E.00723
G3 X210.193 Y169.739 I-.096 J3.856 E.10856
G1 X210.304 Y169.858 E.0061
M204 S6000
G1 X210.01 Y170.212 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X210.104 Y170.315 E.00525
G3 X207.415 Y169.101 I-2.604 J2.185 E.68888
G1 X207.585 Y169.101 E.00638
G3 X209.874 Y170.066 I-.085 J3.399 E.0957
G1 X209.969 Y170.168 E.00524
; WIPE_START
G1 X210.104 Y170.315 E-.07583
G1 X210.309 Y170.585 E-.12884
G1 X210.486 Y170.874 E-.12882
G1 X210.539 Y170.984 E-.0465
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I.44 J-1.135 P1  F60000
G1 X140.887 Y143.997 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X140.914 Y143.984 E.00111
G3 X142.404 Y143.644 I1.586 J3.515 E.0579
G1 X142.596 Y143.644 E.00724
G3 X140.571 Y144.16 I-.096 J3.856 E.83217
G1 X140.834 Y144.025 E.01111
M204 S6000
G1 X141.108 Y144.398 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X141.417 Y144.277 E.0125
G3 X142.415 Y144.101 I1.083 J3.222 E.03828
G1 X142.585 Y144.101 E.00638
G3 X141.053 Y144.423 I-.085 J3.399 E.74429
; WIPE_START
G1 X141.417 Y144.277 E-.14896
G1 X141.743 Y144.185 E-.12886
G1 X142.008 Y144.138 E-.10218
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I-.546 J1.087 P1  F60000
G1 X216.643 Y181.643 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X133.357 Y181.643 E3.13374
G1 X133.357 Y138.357 E1.62869
G1 X216.643 Y138.357 E3.13374
G1 X216.643 Y181.583 E1.62643
M204 S6000
G1 X217.1 Y182.1 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
M73 P31 R11
G1 X132.9 Y182.1 E3.16813
G1 X132.9 Y137.9 E1.66308
G1 X217.1 Y137.9 E3.16813
G1 X217.1 Y182.04 E1.66082
; WIPE_START
G1 X216.1 Y182.041 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.217 J-.016 P1  F60000
G1 X215.532 Y138.54 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50192
G1 F6300
M204 S500
G1 X216.254 Y139.262 E.0386
G1 X216.254 Y139.911 E.02453
G1 X215.089 Y138.746 E.0623
G1 X214.439 Y138.746 E.02453
G1 X216.254 Y140.561 E.09698
G1 X216.254 Y141.21 E.02453
G1 X213.79 Y138.746 E.13167
G1 X213.141 Y138.746 E.02453
G1 X216.254 Y141.859 E.16635
G1 X216.254 Y142.508 E.02453
G1 X212.492 Y138.746 E.20104
G1 X211.843 Y138.746 E.02453
G1 X216.254 Y143.157 E.23573
G1 X216.254 Y143.806 E.02453
G1 X211.194 Y138.746 E.27041
G1 X210.545 Y138.746 E.02453
G1 X216.254 Y144.455 E.3051
G1 X216.254 Y145.104 E.02453
G1 X209.896 Y138.746 E.33978
G1 X209.246 Y138.746 E.02453
G1 X216.254 Y145.753 E.37447
G1 X216.254 Y146.403 E.02453
G1 X208.597 Y138.746 E.40916
G1 X207.948 Y138.746 E.02453
G1 X216.254 Y147.052 E.44384
G1 X216.254 Y147.701 E.02453
M73 P32 R11
G1 X207.299 Y138.746 E.47853
G1 X206.65 Y138.746 E.02453
G1 X216.254 Y148.35 E.51321
G1 X216.254 Y148.999 E.02453
G1 X206.001 Y138.746 E.5479
G1 X205.352 Y138.746 E.02453
G1 X216.254 Y149.648 E.58259
G1 X216.254 Y150.297 E.02453
G1 X204.703 Y138.746 E.61727
G1 X204.053 Y138.746 E.02453
G1 X216.254 Y150.946 E.65196
G1 X216.254 Y151.596 E.02453
G1 X203.404 Y138.746 E.68664
G1 X202.755 Y138.746 E.02453
G1 X216.254 Y152.245 E.72133
G1 X216.254 Y152.894 E.02453
G1 X202.106 Y138.746 E.75602
G1 X201.457 Y138.746 E.02453
G1 X216.254 Y153.543 E.7907
G1 X216.254 Y154.192 E.02453
G1 X200.808 Y138.746 E.82539
G1 X200.159 Y138.746 E.02453
G1 X216.254 Y154.841 E.86007
G1 X216.254 Y155.49 E.02453
G1 X199.51 Y138.746 E.89476
G1 X198.861 Y138.746 E.02453
G1 X216.254 Y156.139 E.92945
G1 X216.254 Y156.789 E.02453
G1 X198.211 Y138.746 E.96413
G1 X197.562 Y138.746 E.02453
G1 X216.254 Y157.438 E.99882
G1 X216.254 Y158.087 E.02453
G1 X196.913 Y138.746 E1.0335
G1 X196.264 Y138.746 E.02453
G1 X216.254 Y158.736 E1.06819
G1 X216.254 Y159.385 E.02453
G1 X195.615 Y138.746 E1.10288
G1 X194.966 Y138.746 E.02453
G1 X216.254 Y160.034 E1.13756
G1 X216.254 Y160.683 E.02453
G1 X194.317 Y138.746 E1.17225
G1 X193.668 Y138.746 E.02453
G1 X216.254 Y161.332 E1.20693
G1 X216.254 Y161.982 E.02453
G1 X193.018 Y138.746 E1.24162
G1 X192.369 Y138.746 E.02453
G1 X216.254 Y162.631 E1.27631
G1 X216.254 Y163.28 E.02453
M73 P33 R11
G1 X191.72 Y138.746 E1.31099
G1 X191.071 Y138.746 E.02453
G1 X216.254 Y163.929 E1.34568
G1 X216.254 Y164.578 E.02453
G1 X190.422 Y138.746 E1.38036
G1 X189.773 Y138.746 E.02453
G1 X216.254 Y165.227 E1.41505
G1 X216.254 Y165.876 E.02453
G1 X189.124 Y138.746 E1.44974
G1 X188.475 Y138.746 E.02453
G1 X216.254 Y166.525 E1.48442
G1 X216.254 Y167.175 E.02453
G1 X187.825 Y138.746 E1.51911
G1 X187.176 Y138.746 E.02453
G1 X216.254 Y167.824 E1.55379
G1 X216.254 Y168.473 E.02453
G1 X186.527 Y138.746 E1.58848
G1 X185.878 Y138.746 E.02453
G1 X216.254 Y169.122 E1.62317
G1 X216.254 Y169.771 E.02453
G1 X185.229 Y138.746 E1.65785
G1 X184.58 Y138.746 E.02453
G1 X216.254 Y170.42 E1.69254
G1 X216.254 Y171.069 E.02453
G1 X183.931 Y138.746 E1.72722
G1 X183.282 Y138.746 E.02453
G1 X216.254 Y171.718 E1.76191
G1 X216.254 Y172.368 E.02453
G1 X182.632 Y138.746 E1.7966
G1 X181.983 Y138.746 E.02453
G1 X216.254 Y173.017 E1.83128
G1 X216.254 Y173.666 E.02453
M73 P34 R11
G1 X181.334 Y138.746 E1.86597
G1 X180.685 Y138.746 E.02453
G1 X216.254 Y174.315 E1.90065
G1 X216.254 Y174.964 E.02453
G1 X180.036 Y138.746 E1.93534
G1 X179.387 Y138.746 E.02453
G1 X209.301 Y168.66 E1.59848
G3 X211.34 Y170.698 I-1.739 J3.778 E.11123
G1 X216.254 Y175.613 E.26262
G1 X216.254 Y176.262 E.02453
G1 X211.664 Y171.672 E.24528
G3 X211.741 Y172.398 I-3.59 J.748 E.02764
G1 X216.254 Y176.911 E.24116
G1 X216.254 Y177.561 E.02453
G1 X211.708 Y173.014 E.24295
G3 X211.61 Y173.565 I-5.24 J-.649 E.02116
G1 X216.254 Y178.21 E.24819
G1 X216.254 Y178.859 E.02453
G1 X211.448 Y174.052 E.25683
G3 X211.242 Y174.496 I-2.321 J-.808 E.0185
G1 X216.254 Y179.508 E.26782
G1 X216.254 Y180.157 E.02453
G1 X210.997 Y174.9 E.28093
G3 X210.715 Y175.267 I-1.975 J-1.226 E.01752
G1 X216.254 Y180.806 E.29601
G1 X216.254 Y181.254 E.01694
G1 X216.054 Y181.254 E.00759
G1 X210.397 Y175.598 E.30223
G3 X210.045 Y175.895 I-1.657 J-1.611 E.01744
G1 X215.404 Y181.254 E.28638
G1 X214.755 Y181.254 E.02453
G1 X209.657 Y176.156 E.27245
G3 X209.229 Y176.377 I-4.86 J-8.853 E.0182
G1 X214.106 Y181.254 E.26061
G1 X213.457 Y181.254 E.02453
G1 X208.755 Y176.553 E.25124
G3 X208.231 Y176.678 I-.885 J-2.55 E.02039
G1 X212.808 Y181.254 E.24456
G1 X212.159 Y181.254 E.02453
G1 X207.646 Y176.742 E.24112
G3 X206.962 Y176.707 I-.08 J-5.112 E.02591
G1 X211.715 Y181.46 E.25399
; WIPE_START
G1 X211.008 Y180.753 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.194 J-.236 P1  F60000
G1 X208.607 Y168.615 Z.6
G1 Z.2
G1 E.4 F1800
G1 F6300
M204 S500
G1 X178.738 Y138.746 E1.59607
G1 X178.089 Y138.746 E.02453
G1 X207.603 Y168.26 E1.57712
G2 X206.98 Y168.286 I-.183 J3.123 E.02361
G1 X177.439 Y138.746 E1.5785
G1 X176.79 Y138.746 E.02453
M73 P34 R10
G1 X206.438 Y168.393 E1.58422
G2 X205.949 Y168.553 I.555 J2.528 E.01948
G1 X176.141 Y138.746 E1.59276
G1 X175.492 Y138.746 E.02453
M73 P35 R10
G1 X205.504 Y168.757 E1.60369
G2 X205.099 Y169.002 I1.018 J2.142 E.01789
G1 X174.843 Y138.746 E1.61675
G1 X174.194 Y138.746 E.02453
G1 X204.732 Y169.283 E1.63179
G2 X204.399 Y169.6 I1.42 J1.823 E.01738
G1 X173.545 Y138.746 E1.64871
G1 X172.896 Y138.746 E.02453
G1 X204.103 Y169.953 E1.66759
G2 X203.845 Y170.344 I1.822 J1.486 E.01773
G1 X172.246 Y138.746 E1.68847
G1 X171.597 Y138.746 E.02453
G1 X203.625 Y170.774 E1.71142
G2 X203.452 Y171.25 I1.815 J.929 E.01919
G1 X170.948 Y138.746 E1.73686
G1 X170.299 Y138.746 E.02453
G1 X203.321 Y171.768 E1.76455
G2 X203.261 Y172.356 I2.912 J.597 E.02239
G1 X169.65 Y138.746 E1.796
G1 X169.001 Y138.746 E.02453
G1 X203.537 Y173.282 E1.84544
; WIPE_START
G1 X202.83 Y172.575 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I-.893 J.827 P1  F60000
G1 X211.066 Y181.46 Z.6
G1 Z.2
G1 E.4 F1800
G1 F6300
M204 S500
G1 X206.115 Y176.509 E.26458
G3 X203.491 Y173.885 I1.35 J-3.974 E.14524
G1 X168.352 Y138.746 E1.87766
G1 X167.703 Y138.746 E.02453
G1 X210.211 Y181.254 E2.27147
G1 X209.562 Y181.254 E.02453
G1 X167.053 Y138.746 E2.27147
G1 X166.404 Y138.746 E.02453
G1 X208.913 Y181.254 E2.27147
M73 P36 R10
G1 X208.264 Y181.254 E.02453
G1 X165.755 Y138.746 E2.27147
G1 X165.106 Y138.746 E.02453
G1 X207.615 Y181.254 E2.27147
G1 X206.966 Y181.254 E.02453
G1 X164.457 Y138.746 E2.27147
G1 X163.808 Y138.746 E.02453
G1 X206.317 Y181.254 E2.27147
G1 X205.668 Y181.254 E.02453
G1 X163.159 Y138.746 E2.27147
G1 X162.51 Y138.746 E.02453
G1 X205.018 Y181.254 E2.27147
G1 X204.369 Y181.254 E.02453
G1 X161.86 Y138.746 E2.27147
G1 X161.211 Y138.746 E.02453
G1 X203.72 Y181.254 E2.27147
G1 X203.071 Y181.254 E.02453
G1 X160.562 Y138.746 E2.27147
G1 X159.913 Y138.746 E.02453
G1 X202.422 Y181.254 E2.27147
G1 X201.773 Y181.254 E.02453
G1 X159.264 Y138.746 E2.27147
G1 X158.615 Y138.746 E.02453
G1 X201.124 Y181.254 E2.27147
G1 X200.475 Y181.254 E.02453
M73 P37 R10
G1 X157.966 Y138.746 E2.27147
G1 X157.317 Y138.746 E.02453
G1 X199.825 Y181.254 E2.27147
G1 X199.176 Y181.254 E.02453
G1 X156.667 Y138.746 E2.27147
G1 X156.018 Y138.746 E.02453
G1 X198.527 Y181.254 E2.27147
G1 X197.878 Y181.254 E.02453
G1 X155.369 Y138.746 E2.27147
G1 X154.72 Y138.746 E.02453
G1 X197.229 Y181.254 E2.27147
G1 X196.58 Y181.254 E.02453
G1 X154.071 Y138.746 E2.27147
G1 X153.422 Y138.746 E.02453
G1 X195.931 Y181.254 E2.27147
G1 X195.282 Y181.254 E.02453
G1 X152.773 Y138.746 E2.27147
G1 X152.124 Y138.746 E.02453
G1 X194.632 Y181.254 E2.27147
G1 X193.983 Y181.254 E.02453
G1 X151.474 Y138.746 E2.27147
G1 X150.825 Y138.746 E.02453
G1 X193.334 Y181.254 E2.27147
G1 X192.685 Y181.254 E.02453
G1 X150.176 Y138.746 E2.27147
G1 X149.527 Y138.746 E.02453
M73 P38 R10
G1 X192.036 Y181.254 E2.27147
G1 X191.387 Y181.254 E.02453
G1 X148.878 Y138.746 E2.27147
G1 X148.229 Y138.746 E.02453
G1 X190.738 Y181.254 E2.27147
G1 X190.089 Y181.254 E.02453
G1 X147.58 Y138.746 E2.27147
G1 X146.931 Y138.746 E.02453
G1 X189.439 Y181.254 E2.27147
G1 X188.79 Y181.254 E.02453
G1 X146.281 Y138.746 E2.27147
G1 X145.632 Y138.746 E.02453
G1 X188.141 Y181.254 E2.27147
G1 X187.492 Y181.254 E.02453
G1 X144.983 Y138.746 E2.27147
G1 X144.334 Y138.746 E.02453
G1 X186.843 Y181.254 E2.27147
G1 X186.194 Y181.254 E.02453
G1 X143.685 Y138.746 E2.27147
G1 X143.036 Y138.746 E.02453
G1 X185.545 Y181.254 E2.27147
G1 X184.896 Y181.254 E.02453
G1 X142.387 Y138.746 E2.27147
G1 X141.738 Y138.746 E.02453
G1 X184.246 Y181.254 E2.27147
G1 X183.597 Y181.254 E.02453
M73 P39 R10
G1 X141.088 Y138.746 E2.27147
G1 X140.439 Y138.746 E.02453
G1 X182.948 Y181.254 E2.27147
G1 X182.299 Y181.254 E.02453
G1 X139.79 Y138.746 E2.27147
G1 X139.141 Y138.746 E.02453
G1 X143.888 Y143.492 E.25364
G3 X146.508 Y146.113 I-1.352 J3.973 E.14503
G1 X181.65 Y181.254 E1.8778
G1 X181.001 Y181.254 E.02453
G1 X146.708 Y146.961 E1.83246
G3 X146.739 Y147.642 I-4.468 J.548 E.02577
G1 X180.352 Y181.254 E1.79609
G1 X179.703 Y181.254 E.02453
G1 X146.679 Y148.231 E1.76463
G3 X146.556 Y148.757 I-7.147 J-1.394 E.02042
G1 X179.053 Y181.254 E1.73652
G1 X178.404 Y181.254 E.02453
G1 X146.376 Y149.226 E1.71144
G3 X146.154 Y149.653 I-2.245 J-.893 E.01822
G1 X177.755 Y181.254 E1.6886
G1 X177.106 Y181.254 E.02453
G1 X145.894 Y150.043 E1.6678
G3 X145.598 Y150.396 I-1.914 J-1.303 E.01744
G1 X176.457 Y181.254 E1.64893
G1 X175.808 Y181.254 E.02453
G1 X145.267 Y150.714 E1.63193
G3 X144.901 Y150.997 I-1.598 J-1.69 E.01751
G1 X175.159 Y181.254 E1.61681
G1 X174.51 Y181.254 E.02453
M73 P40 R10
G1 X144.492 Y151.237 E1.60397
G3 X144.053 Y151.447 I-1.055 J-1.65 E.01845
G1 X173.86 Y181.254 E1.59278
G1 X173.211 Y181.254 E.02453
G1 X143.563 Y151.607 E1.58424
G3 X143.022 Y151.714 I-1.622 J-6.767 E.02088
G1 X172.562 Y181.254 E1.57851
G1 X171.913 Y181.254 E.02453
G1 X142.398 Y151.74 E1.57712
G3 X141.67 Y151.661 I.122 J-4.518 E.02771
G1 X171.47 Y181.46 E1.59233
; WIPE_START
G1 X170.763 Y180.753 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I.979 J-.723 P1  F60000
G1 X143.287 Y143.54 Z.6
G1 Z.2
G1 E.4 F1800
G1 F6300
M204 S500
G1 X138.492 Y138.746 E.25621
G1 X137.843 Y138.746 E.02453
G1 X142.355 Y143.258 E.24112
G2 X141.77 Y143.322 I.029 J2.958 E.02227
G1 X137.194 Y138.746 E.24455
G1 X136.545 Y138.746 E.02453
G1 X141.246 Y143.447 E.25123
G2 X140.772 Y143.622 I.638 J2.457 E.01913
G1 X135.895 Y138.746 E.26058
G1 X135.246 Y138.746 E.02453
G1 X140.344 Y143.844 E.27241
G2 X139.956 Y144.104 I1.11 J2.072 E.0177
G1 X134.597 Y138.746 E.28634
G1 X133.948 Y138.746 E.02453
G1 X139.603 Y144.401 E.30219
G2 X139.288 Y144.735 I1.175 J1.425 E.0174
G1 X133.746 Y139.192 E.29617
G1 X133.746 Y139.841 E.02453
G1 X138.994 Y145.104 E.28083
G2 X138.756 Y145.501 I1.861 J1.388 E.01751
G1 X133.746 Y140.49 E.26772
G1 X133.746 Y141.14 E.02453
G1 X138.552 Y145.946 E.25685
G2 X138.394 Y146.437 I2.376 J1.036 E.01952
M73 P40 R9
G1 X133.746 Y141.789 E.2484
G1 X133.746 Y142.438 E.02453
G1 X138.289 Y146.981 E.24279
G2 X138.259 Y147.6 I4.856 J.55 E.02342
G1 X133.746 Y143.087 E.24116
G1 X133.746 Y143.736 E.02453
G1 X138.618 Y148.609 E.26037
; WIPE_START
G1 X137.911 Y147.901 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I.789 J-.927 P1  F60000
G1 X133.54 Y144.179 Z.6
G1 Z.2
G1 E.4 F1800
G1 F6300
M204 S500
G1 X138.659 Y149.298 E.27353
G2 X140.702 Y151.341 I3.78 J-1.737 E.11149
G1 X170.615 Y181.254 E1.5984
G1 X169.966 Y181.254 E.02453
G1 X133.746 Y145.034 E1.93543
G1 X133.746 Y145.683 E.02453
M73 P41 R9
G1 X169.317 Y181.254 E1.90074
G1 X168.667 Y181.254 E.02453
G1 X133.746 Y146.333 E1.86606
G1 X133.746 Y146.982 E.02453
G1 X168.018 Y181.254 E1.83137
G1 X167.369 Y181.254 E.02453
G1 X133.746 Y147.631 E1.79668
G1 X133.746 Y148.28 E.02453
G1 X166.72 Y181.254 E1.762
G1 X166.071 Y181.254 E.02453
G1 X133.746 Y148.929 E1.72731
G1 X133.746 Y149.578 E.02453
G1 X165.422 Y181.254 E1.69263
G1 X164.773 Y181.254 E.02453
G1 X133.746 Y150.227 E1.65794
G1 X133.746 Y150.876 E.02453
G1 X164.124 Y181.254 E1.62325
G1 X163.474 Y181.254 E.02453
G1 X133.746 Y151.526 E1.58857
G1 X133.746 Y152.175 E.02453
G1 X162.825 Y181.254 E1.55388
G1 X162.176 Y181.254 E.02453
G1 X133.746 Y152.824 E1.5192
G1 X133.746 Y153.473 E.02453
G1 X161.527 Y181.254 E1.48451
G1 X160.878 Y181.254 E.02453
G1 X133.746 Y154.122 E1.44982
G1 X133.746 Y154.771 E.02453
G1 X160.229 Y181.254 E1.41514
G1 X159.58 Y181.254 E.02453
G1 X133.746 Y155.42 E1.38045
G1 X133.746 Y156.069 E.02453
M73 P42 R9
G1 X158.931 Y181.254 E1.34577
G1 X158.281 Y181.254 E.02453
G1 X133.746 Y156.719 E1.31108
G1 X133.746 Y157.368 E.02453
G1 X157.632 Y181.254 E1.27639
G1 X156.983 Y181.254 E.02453
G1 X133.746 Y158.017 E1.24171
G1 X133.746 Y158.666 E.02453
G1 X156.334 Y181.254 E1.20702
G1 X155.685 Y181.254 E.02453
G1 X133.746 Y159.315 E1.17234
G1 X133.746 Y159.964 E.02453
G1 X155.036 Y181.254 E1.13765
G1 X154.387 Y181.254 E.02453
G1 X133.746 Y160.613 E1.10296
G1 X133.746 Y161.262 E.02453
G1 X153.738 Y181.254 E1.06828
G1 X153.088 Y181.254 E.02453
G1 X133.746 Y161.911 E1.03359
G1 X133.746 Y162.561 E.02453
G1 X152.439 Y181.254 E.99891
G1 X151.79 Y181.254 E.02453
G1 X133.746 Y163.21 E.96422
G1 X133.746 Y163.859 E.02453
G1 X151.141 Y181.254 E.92953
G1 X150.492 Y181.254 E.02453
G1 X133.746 Y164.508 E.89485
G1 X133.746 Y165.157 E.02453
G1 X149.843 Y181.254 E.86016
G1 X149.194 Y181.254 E.02453
G1 X133.746 Y165.806 E.82548
G1 X133.746 Y166.455 E.02453
G1 X148.545 Y181.254 E.79079
G1 X147.895 Y181.254 E.02453
G1 X133.746 Y167.104 E.7561
G1 X133.746 Y167.754 E.02453
G1 X147.246 Y181.254 E.72142
G1 X146.597 Y181.254 E.02453
G1 X133.746 Y168.403 E.68673
G1 X133.746 Y169.052 E.02453
G1 X145.948 Y181.254 E.65205
G1 X145.299 Y181.254 E.02453
M73 P43 R9
G1 X133.746 Y169.701 E.61736
G1 X133.746 Y170.35 E.02453
G1 X144.65 Y181.254 E.58267
G1 X144.001 Y181.254 E.02453
G1 X133.746 Y170.999 E.54799
G1 X133.746 Y171.648 E.02453
G1 X143.352 Y181.254 E.5133
G1 X142.702 Y181.254 E.02453
G1 X133.746 Y172.297 E.47862
G1 X133.746 Y172.947 E.02453
G1 X142.053 Y181.254 E.44393
G1 X141.404 Y181.254 E.02453
G1 X133.746 Y173.596 E.40924
G1 X133.746 Y174.245 E.02453
G1 X140.755 Y181.254 E.37456
G1 X140.106 Y181.254 E.02453
G1 X133.746 Y174.894 E.33987
G1 X133.746 Y175.543 E.02453
G1 X139.457 Y181.254 E.30519
G1 X138.808 Y181.254 E.02453
G1 X133.746 Y176.192 E.2705
G1 X133.746 Y176.841 E.02453
G1 X138.159 Y181.254 E.23581
G1 X137.51 Y181.254 E.02453
G1 X133.746 Y177.49 E.20113
G1 X133.746 Y178.14 E.02453
G1 X136.86 Y181.254 E.16644
G1 X136.211 Y181.254 E.02453
G1 X133.746 Y178.789 E.13176
G1 X133.746 Y179.438 E.02453
G1 X135.562 Y181.254 E.09707
G1 X134.913 Y181.254 E.02453
G1 X133.746 Y180.087 E.06238
G1 X133.746 Y180.736 E.02453
G1 X134.47 Y181.46 E.03869
; WIPE_START
G1 X133.762 Y180.753 E-.38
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
    

    

    
        M9711 M0 E0 U175 V250 Z0.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 2/12
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
M106 S183.6
M106 P2 S191
; open powerlost recovery
M1003 S1
; OBJECT_ID: 15
M204 S10000
G1 X210.177 Y170.096 F60000
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X210.476 Y170.471 E.01608
G3 X207.41 Y168.899 I-2.976 J2.028 E.63795
G1 X207.59 Y168.899 E.00602
G3 X210.139 Y170.049 I-.09 J3.601 E.09626
M204 S250
G1 X209.873 Y170.34 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X210.059 Y170.562 E.00899
G3 X207.42 Y169.291 I-2.559 J1.938 E.53157
G1 X207.58 Y169.291 E.00497
G3 X209.833 Y170.295 I-.08 J3.209 E.07858
; WIPE_START
M204 S8000
G1 X210.059 Y170.562 E-.13283
G1 X210.239 Y170.826 E-.12156
G1 X210.39 Y171.12 E-.12561
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I.44 J-1.135 P1  F60000
G1 X140.996 Y144.229 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X141.018 Y144.217 E.00085
G3 X142.41 Y143.899 I1.482 J3.283 E.04816
G1 X142.59 Y143.899 E.00602
G3 X140.546 Y144.474 I-.09 J3.601 E.68612
G1 X140.943 Y144.258 E.01516
M204 S250
G1 X141.18 Y144.574 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X142.42 Y144.291 I1.32 J2.925 E.03975
G1 X142.58 Y144.291 E.00497
G3 X141.125 Y144.599 I-.08 J3.209 E.5794
; WIPE_START
M204 S8000
G1 X141.478 Y144.457 E-.14443
G1 X141.786 Y144.37 E-.12153
G1 X142.081 Y144.318 E-.11404
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I-.546 J1.087 P1  F60000
G1 X216.898 Y181.898 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X133.102 Y181.898 E2.80803
G1 X133.102 Y138.102 E1.46761
G1 X216.898 Y138.102 E2.80803
G1 X216.898 Y181.838 E1.4656
M204 S250
G1 X217.29 Y182.29 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
; WIPE_START
M204 S8000
G1 X216.29 Y182.231 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I1.024 J-.657 P1  F60000
G1 X215.972 Y181.734 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42027
G1 F15000
M204 S8000
G1 X216.565 Y181.141 E.02606
G1 X216.565 Y180.608 E.01658
G1 X215.608 Y181.565 E.04205
G1 X215.074 Y181.565 E.01658
G1 X216.565 Y180.074 E.06549
G1 X216.565 Y179.54 E.01658
G1 X214.54 Y181.565 E.08893
G1 X214.007 Y181.565 E.01658
G1 X216.565 Y179.007 E.11238
G1 X216.565 Y178.473 E.01658
G1 X213.473 Y181.565 E.13582
G1 X212.939 Y181.565 E.01658
G1 X216.565 Y177.939 E.15926
G1 X216.565 Y177.406 E.01658
G1 X212.406 Y181.565 E.18271
G1 X211.872 Y181.565 E.01658
G1 X216.565 Y176.872 E.20615
G1 X216.565 Y176.338 E.01658
G1 X211.338 Y181.565 E.22959
G1 X210.805 Y181.565 E.01658
M73 P44 R9
G1 X216.565 Y175.805 E.25304
G1 X216.565 Y175.271 E.01658
G1 X210.271 Y181.565 E.27648
G1 X209.737 Y181.565 E.01658
G1 X216.565 Y174.737 E.29992
G1 X216.565 Y174.204 E.01658
G1 X209.204 Y181.565 E.32337
G1 X208.67 Y181.565 E.01658
G1 X216.565 Y173.67 E.34681
G1 X216.565 Y173.136 E.01658
G1 X208.136 Y181.565 E.37025
G1 X207.603 Y181.565 E.01658
G1 X216.565 Y172.603 E.3937
G1 X216.565 Y172.069 E.01658
G1 X207.069 Y181.565 E.41714
G1 X206.535 Y181.565 E.01658
G1 X216.565 Y171.535 E.44058
G1 X216.565 Y171.002 E.01658
G1 X206.002 Y181.565 E.46403
G1 X205.468 Y181.565 E.01658
G1 X216.565 Y170.468 E.48747
G1 X216.565 Y169.934 E.01658
G1 X204.934 Y181.565 E.51091
G1 X204.401 Y181.565 E.01658
G1 X216.565 Y169.401 E.53436
G1 X216.565 Y168.867 E.01658
G1 X203.867 Y181.565 E.5578
G1 X203.333 Y181.565 E.01658
G1 X208.643 Y176.255 E.23323
G3 X207.957 Y176.408 I-1.221 J-3.877 E.02186
G1 X202.8 Y181.565 E.22654
G1 X202.266 Y181.565 E.01658
G1 X207.401 Y176.43 E.22557
G3 X206.909 Y176.388 I-.036 J-2.477 E.01535
G1 X201.733 Y181.565 E.22742
G1 X201.199 Y181.565 E.01658
G1 X206.467 Y176.296 E.23143
G3 X206.065 Y176.165 I.456 J-2.075 E.01316
G1 X200.665 Y181.565 E.23721
G1 X200.132 Y181.565 E.01658
G1 X205.698 Y175.999 E.24452
G3 X205.36 Y175.803 I.814 J-1.795 E.01215
G1 X199.598 Y181.565 E.25312
G1 X199.064 Y181.565 E.01658
G1 X205.049 Y175.58 E.26292
G3 X204.766 Y175.33 I1.104 J-1.54 E.01176
G1 X198.531 Y181.565 E.2739
G1 X197.997 Y181.565 E.01658
G1 X204.507 Y175.054 E.286
G3 X204.275 Y174.753 I1.388 J-1.311 E.01184
G1 X197.463 Y181.565 E.29924
G1 X196.93 Y181.565 E.01658
G1 X204.069 Y174.425 E.31365
G3 X203.892 Y174.068 I1.692 J-1.064 E.01239
G1 X196.396 Y181.565 E.32931
G1 X195.862 Y181.565 E.01658
G1 X203.746 Y173.681 E.34634
G3 X203.638 Y173.255 I9.887 J-2.736 E.01364
G1 X195.329 Y181.565 E.36504
G1 X194.795 Y181.565 E.01658
G1 X203.578 Y172.782 E.38584
G3 X203.577 Y172.249 I2.652 J-.274 E.01656
G1 X194.261 Y181.565 E.40921
G1 X193.728 Y181.565 E.01658
G1 X203.666 Y171.626 E.43658
G3 X203.962 Y170.797 I3.561 J.803 E.02743
G1 X193.194 Y181.565 E.47303
G1 X192.66 Y181.565 E.01658
G1 X216.565 Y157.66 E1.05011
G1 X216.565 Y158.194 E.01658
G1 X205.81 Y168.949 E.47246
G3 X206.631 Y168.662 I1.355 J2.555 E.02712
G1 X216.565 Y158.728 E.43639
G1 X216.565 Y159.261 E.01658
G1 X207.249 Y168.577 E.40922
G3 X207.785 Y168.575 I.277 J2.676 E.01666
G1 X216.565 Y159.795 E.38569
G1 X216.565 Y160.329 E.01658
G1 X208.254 Y168.64 E.36511
G3 X208.678 Y168.749 I-.334 J2.181 E.01364
G1 X216.565 Y160.862 E.34645
G1 X216.565 Y161.396 E.01658
G1 X209.067 Y168.894 E.32939
G3 X209.423 Y169.071 I-.706 J1.87 E.01239
G1 X216.565 Y161.93 E.31372
G1 X216.565 Y162.463 E.01658
G1 X209.751 Y169.277 E.29932
G3 X210.052 Y169.509 I-1.012 J1.622 E.01184
G1 X216.565 Y162.997 E.28609
G1 X216.565 Y163.531 E.01658
G1 X210.327 Y169.768 E.274
G3 X210.577 Y170.052 I-1.291 J1.387 E.01177
G1 X216.565 Y164.064 E.26303
G1 X216.565 Y164.598 E.01658
G1 X210.8 Y170.362 E.25322
G3 X210.996 Y170.7 I-1.588 J1.146 E.01215
G1 X216.565 Y165.132 E.24462
G1 X216.565 Y165.665 E.01658
G1 X211.162 Y171.068 E.23733
G3 X211.294 Y171.469 I-1.942 J.861 E.01315
G1 X216.565 Y166.199 E.23154
G1 X216.565 Y166.733 E.01658
G1 X211.387 Y171.911 E.22747
G3 X211.431 Y172.4 I-2.422 J.466 E.01529
G1 X216.565 Y167.266 E.22552
G1 X216.565 Y167.8 E.01658
G1 X211.406 Y172.958 E.2266
G3 X211.269 Y173.629 I-3.424 J-.352 E.02131
G1 X216.734 Y168.164 E.24009
; WIPE_START
G1 X216.027 Y168.871 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I-.574 J-1.073 P1  F60000
G1 X191.957 Y181.734 Z.8
G1 Z.4
G1 E.4 F1800
G1 F15000
M204 S8000
G1 X216.565 Y157.127 E1.081
G1 X216.565 Y156.593 E.01658
G1 X191.593 Y181.565 E1.09699
G1 X191.059 Y181.565 E.01658
G1 X216.565 Y156.059 E1.12044
G1 X216.565 Y155.526 E.01658
G1 X190.526 Y181.565 E1.14388
G1 X189.992 Y181.565 E.01658
G1 X216.565 Y154.992 E1.16732
G1 X216.565 Y154.459 E.01658
G1 X189.459 Y181.565 E1.19077
G1 X188.925 Y181.565 E.01658
G1 X216.565 Y153.925 E1.21421
G1 X216.565 Y153.391 E.01658
G1 X188.391 Y181.565 E1.23765
G1 X187.858 Y181.565 E.01658
G1 X216.565 Y152.858 E1.2611
G1 X216.565 Y152.324 E.01658
G1 X187.324 Y181.565 E1.28454
G1 X186.79 Y181.565 E.01658
G1 X216.565 Y151.79 E1.30798
G1 X216.565 Y151.257 E.01658
G1 X186.257 Y181.565 E1.33143
G1 X185.723 Y181.565 E.01658
G1 X216.565 Y150.723 E1.35487
G1 X216.565 Y150.189 E.01658
G1 X185.189 Y181.565 E1.37831
G1 X184.656 Y181.565 E.01658
G1 X216.565 Y149.656 E1.40176
G1 X216.565 Y149.122 E.01658
G1 X184.122 Y181.565 E1.4252
G1 X183.588 Y181.565 E.01658
G1 X216.565 Y148.588 E1.44864
G1 X216.565 Y148.055 E.01658
G1 X183.055 Y181.565 E1.47209
G1 X182.521 Y181.565 E.01658
G1 X216.565 Y147.521 E1.49553
G1 X216.565 Y146.987 E.01658
G1 X181.987 Y181.565 E1.51897
G1 X181.454 Y181.565 E.01658
G1 X216.565 Y146.454 E1.54241
G1 X216.565 Y145.92 E.01658
G1 X180.92 Y181.565 E1.56586
G1 X180.386 Y181.565 E.01658
G1 X216.565 Y145.386 E1.5893
G1 X216.565 Y144.853 E.01658
G1 X179.853 Y181.565 E1.61274
G1 X179.319 Y181.565 E.01658
G1 X216.565 Y144.319 E1.63619
G1 X216.565 Y143.785 E.01658
M73 P45 R9
G1 X178.785 Y181.565 E1.65963
G1 X178.252 Y181.565 E.01658
G1 X216.565 Y143.252 E1.68307
G1 X216.565 Y142.718 E.01658
G1 X177.718 Y181.565 E1.70652
G1 X177.184 Y181.565 E.01658
G1 X216.565 Y142.184 E1.72996
G1 X216.565 Y141.651 E.01658
G1 X176.651 Y181.565 E1.7534
G1 X176.117 Y181.565 E.01658
G1 X216.565 Y141.117 E1.77685
G1 X216.565 Y140.584 E.01658
G1 X175.584 Y181.565 E1.80029
G1 X175.05 Y181.565 E.01658
G1 X216.565 Y140.05 E1.82373
G1 X216.565 Y139.516 E.01658
G1 X174.516 Y181.565 E1.84718
G1 X173.983 Y181.565 E.01658
G1 X216.565 Y138.983 E1.87062
G1 X216.565 Y138.449 E.01658
G1 X173.449 Y181.565 E1.89406
G1 X172.915 Y181.565 E.01658
G1 X216.045 Y138.435 E1.89466
G1 X215.511 Y138.435 E.01658
G1 X172.382 Y181.565 E1.89466
G1 X171.848 Y181.565 E.01658
G1 X214.977 Y138.435 E1.89466
G1 X214.444 Y138.435 E.01658
G1 X171.314 Y181.565 E1.89466
G1 X170.781 Y181.565 E.01658
G1 X213.91 Y138.435 E1.89466
G1 X213.376 Y138.435 E.01658
G1 X170.247 Y181.565 E1.89466
G1 X169.713 Y181.565 E.01658
G1 X212.843 Y138.435 E1.89466
G1 X212.309 Y138.435 E.01658
G1 X169.18 Y181.565 E1.89466
G1 X168.646 Y181.565 E.01658
G1 X211.775 Y138.435 E1.89466
G1 X211.242 Y138.435 E.01658
G1 X168.112 Y181.565 E1.89466
G1 X167.579 Y181.565 E.01658
G1 X210.708 Y138.435 E1.89466
G1 X210.174 Y138.435 E.01658
G1 X167.045 Y181.565 E1.89466
G1 X166.511 Y181.565 E.01658
G1 X209.641 Y138.435 E1.89466
G1 X209.107 Y138.435 E.01658
G1 X165.978 Y181.565 E1.89466
G1 X165.444 Y181.565 E.01658
G1 X208.573 Y138.435 E1.89466
G1 X208.04 Y138.435 E.01658
G1 X164.91 Y181.565 E1.89466
G1 X164.377 Y181.565 E.01658
G1 X207.506 Y138.435 E1.89466
G1 X206.973 Y138.435 E.01658
G1 X163.843 Y181.565 E1.89466
G1 X163.309 Y181.565 E.01658
G1 X206.439 Y138.435 E1.89466
G1 X205.905 Y138.435 E.01658
G1 X162.776 Y181.565 E1.89466
G1 X162.242 Y181.565 E.01658
G1 X205.372 Y138.435 E1.89466
G1 X204.838 Y138.435 E.01658
G1 X161.709 Y181.565 E1.89466
G1 X161.175 Y181.565 E.01658
G1 X204.304 Y138.435 E1.89466
G1 X203.771 Y138.435 E.01658
G1 X160.641 Y181.565 E1.89466
G1 X160.108 Y181.565 E.01658
G1 X203.237 Y138.435 E1.89466
G1 X202.703 Y138.435 E.01658
M73 P46 R9
G1 X159.574 Y181.565 E1.89466
G1 X159.04 Y181.565 E.01658
G1 X202.17 Y138.435 E1.89466
G1 X201.636 Y138.435 E.01658
G1 X158.507 Y181.565 E1.89466
G1 X157.973 Y181.565 E.01658
G1 X201.102 Y138.435 E1.89466
G1 X200.569 Y138.435 E.01658
G1 X157.439 Y181.565 E1.89466
G1 X156.906 Y181.565 E.01658
G1 X200.035 Y138.435 E1.89466
G1 X199.501 Y138.435 E.01658
G1 X156.372 Y181.565 E1.89466
G1 X155.838 Y181.565 E.01658
G1 X198.968 Y138.435 E1.89466
G1 X198.434 Y138.435 E.01658
G1 X155.305 Y181.565 E1.89466
G1 X154.771 Y181.565 E.01658
G1 X197.9 Y138.435 E1.89466
G1 X197.367 Y138.435 E.01658
G1 X154.237 Y181.565 E1.89466
G1 X153.704 Y181.565 E.01658
G1 X196.833 Y138.435 E1.89466
G1 X196.299 Y138.435 E.01658
G1 X153.17 Y181.565 E1.89466
G1 X152.636 Y181.565 E.01658
G1 X195.766 Y138.435 E1.89466
G1 X195.232 Y138.435 E.01658
G1 X152.103 Y181.565 E1.89466
G1 X151.569 Y181.565 E.01658
G1 X194.698 Y138.435 E1.89466
G1 X194.165 Y138.435 E.01658
G1 X151.035 Y181.565 E1.89466
G1 X150.502 Y181.565 E.01658
G1 X193.631 Y138.435 E1.89466
G1 X193.098 Y138.435 E.01658
G1 X149.968 Y181.565 E1.89466
G1 X149.434 Y181.565 E.01658
G1 X192.564 Y138.435 E1.89466
G1 X192.03 Y138.435 E.01658
G1 X148.901 Y181.565 E1.89466
G1 X148.367 Y181.565 E.01658
G1 X191.497 Y138.435 E1.89466
G1 X190.963 Y138.435 E.01658
G1 X147.834 Y181.565 E1.89466
G1 X147.3 Y181.565 E.01658
G1 X190.429 Y138.435 E1.89466
G1 X189.896 Y138.435 E.01658
G1 X146.766 Y181.565 E1.89466
G1 X146.233 Y181.565 E.01658
M73 P46 R8
G1 X189.362 Y138.435 E1.89466
G1 X188.828 Y138.435 E.01658
G1 X145.699 Y181.565 E1.89466
G1 X145.165 Y181.565 E.01658
G1 X188.295 Y138.435 E1.89466
G1 X187.761 Y138.435 E.01658
G1 X144.632 Y181.565 E1.89466
G1 X144.098 Y181.565 E.01658
G1 X187.227 Y138.435 E1.89466
G1 X186.694 Y138.435 E.01658
G1 X143.564 Y181.565 E1.89466
G1 X143.031 Y181.565 E.01658
G1 X186.16 Y138.435 E1.89466
G1 X185.626 Y138.435 E.01658
G1 X142.497 Y181.565 E1.89466
G1 X141.963 Y181.565 E.01658
G1 X185.093 Y138.435 E1.89466
G1 X184.559 Y138.435 E.01658
G1 X141.43 Y181.565 E1.89466
G1 X140.896 Y181.565 E.01658
M73 P47 R8
G1 X184.025 Y138.435 E1.89466
G1 X183.492 Y138.435 E.01658
G1 X140.362 Y181.565 E1.89466
G1 X139.829 Y181.565 E.01658
G1 X182.958 Y138.435 E1.89466
G1 X182.424 Y138.435 E.01658
G1 X139.295 Y181.565 E1.89466
G1 X138.761 Y181.565 E.01658
G1 X181.891 Y138.435 E1.89466
G1 X181.357 Y138.435 E.01658
G1 X138.228 Y181.565 E1.89466
G1 X137.694 Y181.565 E.01658
G1 X180.823 Y138.435 E1.89466
G1 X180.29 Y138.435 E.01658
G1 X137.16 Y181.565 E1.89466
G1 X136.627 Y181.565 E.01658
G1 X179.756 Y138.435 E1.89466
G1 X179.223 Y138.435 E.01658
G1 X136.093 Y181.565 E1.89466
G1 X135.559 Y181.565 E.01658
G1 X178.689 Y138.435 E1.89466
G1 X178.155 Y138.435 E.01658
G1 X135.026 Y181.565 E1.89466
G1 X134.492 Y181.565 E.01658
G1 X177.622 Y138.435 E1.89466
G1 X177.088 Y138.435 E.01658
G1 X133.959 Y181.565 E1.89466
G1 X133.435 Y181.565 E.01625
G1 X176.554 Y138.435 E1.89443
G1 X176.021 Y138.435 E.01658
G1 X133.435 Y181.021 E1.87076
G1 X133.435 Y180.487 E.01658
G1 X175.487 Y138.435 E1.84732
G1 X174.953 Y138.435 E.01658
G1 X133.435 Y179.953 E1.82387
G1 X133.435 Y179.42 E.01658
G1 X174.42 Y138.435 E1.80043
G1 X173.886 Y138.435 E.01658
G1 X133.435 Y178.886 E1.77699
G1 X133.435 Y178.352 E.01658
G1 X173.352 Y138.435 E1.75354
G1 X172.819 Y138.435 E.01658
G1 X133.435 Y177.819 E1.7301
G1 X133.435 Y177.285 E.01658
G1 X172.285 Y138.435 E1.70666
G1 X171.751 Y138.435 E.01658
G1 X133.435 Y176.751 E1.68321
G1 X133.435 Y176.218 E.01658
G1 X171.218 Y138.435 E1.65977
G1 X170.684 Y138.435 E.01658
G1 X133.435 Y175.684 E1.63633
G1 X133.435 Y175.15 E.01658
G1 X170.15 Y138.435 E1.61288
G1 X169.617 Y138.435 E.01658
G1 X133.435 Y174.617 E1.58944
G1 X133.435 Y174.083 E.01658
G1 X169.083 Y138.435 E1.566
G1 X168.549 Y138.435 E.01658
G1 X133.435 Y173.549 E1.54255
G1 X133.435 Y173.016 E.01658
G1 X168.016 Y138.435 E1.51911
G1 X167.482 Y138.435 E.01658
G1 X133.435 Y172.482 E1.49567
G1 X133.435 Y171.948 E.01658
G1 X166.948 Y138.435 E1.47222
G1 X166.415 Y138.435 E.01658
G1 X133.435 Y171.415 E1.44878
G1 X133.435 Y170.881 E.01658
G1 X165.881 Y138.435 E1.42534
G1 X165.348 Y138.435 E.01658
G1 X133.435 Y170.348 E1.4019
G1 X133.435 Y169.814 E.01658
G1 X164.814 Y138.435 E1.37845
G1 X164.28 Y138.435 E.01658
G1 X133.435 Y169.28 E1.35501
G1 X133.435 Y168.747 E.01658
M73 P48 R8
G1 X163.747 Y138.435 E1.33157
G1 X163.213 Y138.435 E.01658
G1 X133.435 Y168.213 E1.30812
G1 X133.435 Y167.679 E.01658
G1 X162.679 Y138.435 E1.28468
G1 X162.146 Y138.435 E.01658
G1 X133.435 Y167.146 E1.26124
G1 X133.435 Y166.612 E.01658
G1 X161.612 Y138.435 E1.23779
G1 X161.078 Y138.435 E.01658
G1 X133.435 Y166.078 E1.21435
G1 X133.435 Y165.545 E.01658
G1 X160.545 Y138.435 E1.19091
G1 X160.011 Y138.435 E.01658
G1 X133.435 Y165.011 E1.16746
G1 X133.435 Y164.477 E.01658
G1 X159.477 Y138.435 E1.14402
G1 X158.944 Y138.435 E.01658
G1 X133.435 Y163.944 E1.12058
G1 X133.435 Y163.41 E.01658
G1 X158.41 Y138.435 E1.09713
G1 X157.876 Y138.435 E.01658
G1 X133.435 Y162.876 E1.07369
G1 X133.435 Y162.343 E.01658
G1 X157.343 Y138.435 E1.05025
G1 X156.809 Y138.435 E.01658
G1 X146.044 Y149.2 E.47289
G2 X146.333 Y148.378 I-3.624 J-1.733 E.02712
G1 X156.275 Y138.435 E.43677
G1 X155.742 Y138.435 E.01658
G1 X146.423 Y147.754 E.40936
G2 X146.422 Y147.221 I-2.659 J-.26 E.01657
G1 X155.208 Y138.435 E.38597
G1 X154.674 Y138.435 E.01658
G1 X146.362 Y146.748 E.36516
G2 X146.254 Y146.322 I-9.99 J2.296 E.01365
G1 X154.141 Y138.435 E.34645
G1 X153.607 Y138.435 E.01658
G1 X146.109 Y145.934 E.3294
G2 X145.932 Y145.577 I-1.871 J.707 E.01239
G1 X153.073 Y138.435 E.31373
G1 X152.54 Y138.435 E.01658
G1 X145.726 Y145.249 E.29932
G2 X145.494 Y144.947 I-1.622 J1.009 E.01184
G1 X152.006 Y138.435 E.28607
G1 X151.473 Y138.435 E.01658
G1 X145.236 Y144.672 E.27396
G1 X144.952 Y144.422 E.01174
G1 X150.939 Y138.435 E.26298
G1 X150.405 Y138.435 E.01658
G1 X144.642 Y144.198 E.25318
G2 X144.304 Y144.003 I-1.15 J1.592 E.01215
G1 X149.872 Y138.435 E.24457
G1 X149.338 Y138.435 E.01658
G1 X143.937 Y143.836 E.23725
G2 X143.535 Y143.704 I-.858 J1.94 E.01316
G1 X148.804 Y138.435 E.23146
G1 X148.271 Y138.435 E.01658
G1 X143.093 Y143.613 E.22744
G2 X142.602 Y143.57 I-.457 J2.435 E.01534
G1 X147.737 Y138.435 E.22558
G1 X147.203 Y138.435 E.01658
G1 X142.047 Y143.592 E.22653
G2 X141.371 Y143.734 I.639 J4.717 E.02147
G1 X146.67 Y138.435 E.23277
G1 X146.136 Y138.435 E.01658
G1 X133.435 Y151.136 E.55794
G1 X133.435 Y151.67 E.01658
G1 X138.73 Y146.375 E.23259
G2 X138.593 Y147.046 I3.282 J1.019 E.0213
G1 X133.435 Y152.203 E.22658
G1 X133.435 Y152.737 E.01658
G1 X138.569 Y147.603 E.22553
G2 X138.614 Y148.092 I2.468 J.022 E.01528
G1 X133.435 Y153.271 E.22749
G1 X133.435 Y153.804 E.01658
G1 X138.707 Y148.533 E.23156
G2 X138.839 Y148.934 I2.072 J-.46 E.01315
G1 X133.435 Y154.338 E.23737
G1 X133.435 Y154.872 E.01658
G1 X139.005 Y149.302 E.24466
G2 X139.201 Y149.64 I1.783 J-.809 E.01215
G1 X133.435 Y155.405 E.25327
G1 X133.435 Y155.939 E.01658
G1 X139.424 Y149.95 E.26309
G2 X139.674 Y150.234 I1.543 J-1.106 E.01177
G1 X133.435 Y156.473 E.27407
G1 X133.435 Y157.006 E.01658
G1 X139.949 Y150.492 E.28617
G2 X140.251 Y150.724 I1.312 J-1.39 E.01184
G1 X133.435 Y157.54 E.2994
G1 X133.435 Y158.074 E.01658
G1 X140.579 Y150.93 E.31381
G2 X140.936 Y151.107 I1.061 J-1.693 E.01239
G1 X133.435 Y158.607 E.32949
G1 X133.435 Y159.141 E.01658
G1 X141.324 Y151.252 E.34656
G2 X141.749 Y151.361 I.756 J-2.068 E.01365
G1 X133.435 Y159.674 E.36522
G1 X133.435 Y160.208 E.01658
G1 X142.218 Y151.425 E.38583
G2 X142.754 Y151.423 I.257 J-2.681 E.01667
G1 X133.435 Y160.742 E.40937
G1 X133.435 Y161.275 E.01658
G1 X143.373 Y151.338 E.43656
G2 X144.197 Y151.048 I-.547 J-2.869 E.02723
G1 X133.266 Y161.979 E.4802
M204 S10000
G1 X133.266 Y150.772 F60000
G1 F15000
M204 S8000
G1 X145.602 Y138.435 E.54195
G1 X145.069 Y138.435 E.01658
G1 X133.435 Y150.069 E.51105
G1 X133.435 Y149.535 E.01658
G1 X144.535 Y138.435 E.48761
G1 X144.001 Y138.435 E.01658
G1 X133.435 Y149.001 E.46417
G1 X133.435 Y148.468 E.01658
G1 X143.468 Y138.435 E.44072
G1 X142.934 Y138.435 E.01658
G1 X133.435 Y147.934 E.41728
G1 X133.435 Y147.4 E.01658
G1 X142.4 Y138.435 E.39384
G1 X141.867 Y138.435 E.01658
G1 X133.435 Y146.867 E.37039
G1 X133.435 Y146.333 E.01658
G1 X141.333 Y138.435 E.34695
G1 X140.799 Y138.435 E.01658
G1 X133.435 Y145.799 E.32351
G1 X133.435 Y145.266 E.01658
G1 X140.266 Y138.435 E.30006
G1 X139.732 Y138.435 E.01658
G1 X133.435 Y144.732 E.27662
G1 X133.435 Y144.199 E.01658
G1 X139.199 Y138.435 E.25318
G1 X138.665 Y138.435 E.01658
G1 X133.435 Y143.665 E.22973
G1 X133.435 Y143.131 E.01658
G1 X138.131 Y138.435 E.20629
G1 X137.598 Y138.435 E.01658
G1 X133.435 Y142.598 E.18285
G1 X133.435 Y142.064 E.01658
G1 X137.064 Y138.435 E.1594
G1 X136.53 Y138.435 E.01658
G1 X133.435 Y141.53 E.13596
G1 X133.435 Y140.997 E.01658
G1 X135.997 Y138.435 E.11252
G1 X135.463 Y138.435 E.01658
G1 X133.435 Y140.463 E.08907
G1 X133.435 Y139.929 E.01658
G1 X134.929 Y138.435 E.06563
G1 X134.396 Y138.435 E.01658
G1 X133.435 Y139.396 E.04219
G1 X133.435 Y138.862 E.01658
G1 X134.032 Y138.266 E.0262
; WIPE_START
G1 X133.435 Y138.862 E-.32048
G1 X133.435 Y139.019 E-.05953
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
    

    

    
        M9711 M0 E0 U175 V250 Z0.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 3/12
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X210.178 Y170.097 F60000
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X210.476 Y170.471 E.01601
G3 X207.41 Y168.899 I-2.976 J2.029 E.63796
G1 X207.59 Y168.899 E.00602
G3 X210.14 Y170.05 I-.09 J3.601 E.09631
G1 X210.141 Y170.05 E.00001
; COOLING_NODE: 0
M204 S250
G1 X209.873 Y170.341 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X210.152 Y170.692 E.01393
G3 X207.42 Y169.291 I-2.652 J1.808 E.5266
G1 X207.58 Y169.291 E.00497
G3 X209.833 Y170.296 I-.08 J3.209 E.0786
; COOLING_NODE: 0
; WIPE_START
M204 S8000
G1 X210.152 Y170.692 E-.19325
G1 X210.319 Y170.965 E-.12156
G1 X210.394 Y171.119 E-.0652
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I.44 J-1.135 P1  F60000
G1 X141.035 Y144.21 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X141.353 Y144.085 E.01144
G3 X142.41 Y143.899 I1.147 J3.414 E.03612
G1 X142.59 Y143.899 E.00602
G3 X140.98 Y144.234 I-.09 J3.601 E.70275
; COOLING_NODE: 1
M204 S250
G1 X141.18 Y144.574 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X142.42 Y144.291 I1.32 J2.925 E.03975
G1 X142.58 Y144.291 E.00497
G3 X141.125 Y144.599 I-.08 J3.209 E.5794
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X141.478 Y144.457 E-.14433
G1 X141.786 Y144.37 E-.12157
G1 X142.081 Y144.318 E-.1141
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I-.546 J1.087 P1  F60000
G1 X216.898 Y181.898 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X133.102 Y181.898 E2.80803
G1 X133.102 Y138.102 E1.46761
G1 X216.898 Y138.102 E2.80803
G1 X216.898 Y181.838 E1.4656
; COOLING_NODE: 2
M204 S250
G1 X217.29 Y182.29 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P49 R8
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
; WIPE_START
M204 S8000
G1 X216.29 Y182.231 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I1.213 J.101 P1  F60000
G1 X216.734 Y176.918 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42027
G1 F15000
M204 S8000
G1 X211.297 Y171.48 E.23887
G3 X211.418 Y172.135 I-4.778 J1.221 E.02069
G1 X216.565 Y177.282 E.22611
G1 X216.565 Y177.816 E.01658
G1 X211.427 Y172.678 E.22569
G3 X211.376 Y173.16 I-2.436 J-.014 E.0151
G1 X216.565 Y178.349 E.22794
G1 X216.565 Y178.883 E.01658
G1 X211.277 Y173.596 E.23226
G3 X211.14 Y173.992 I-2.05 J-.488 E.01305
G1 X216.565 Y179.416 E.23829
G1 X216.565 Y179.95 E.01658
G1 X210.97 Y174.355 E.24579
G3 X210.769 Y174.689 I-1.769 J-.835 E.0121
G1 X216.565 Y180.484 E.25458
G1 X216.565 Y181.017 E.01658
G1 X210.535 Y174.987 E.26489
G3 X210.287 Y175.274 I-1.297 J-.872 E.01178
G1 X216.565 Y181.565 E.27607
G1 X216.045 Y181.565 E.01615
G1 X210.008 Y175.528 E.26519
G3 X209.703 Y175.757 I-1.296 J-1.408 E.01186
G1 X215.511 Y181.565 E.25514
G1 X214.977 Y181.565 E.01658
G1 X209.371 Y175.958 E.24628
G3 X209.009 Y176.131 I-1.041 J-1.721 E.01246
G1 X214.444 Y181.565 E.23872
G1 X213.91 Y181.565 E.01658
G1 X208.615 Y176.27 E.2326
G3 X208.183 Y176.371 I-.722 J-2.106 E.01382
G1 X213.376 Y181.565 E.22815
G1 X212.843 Y181.565 E.01658
G1 X207.705 Y176.427 E.22571
G3 X207.164 Y176.42 I-.204 J-5.119 E.0168
G1 X212.309 Y181.565 E.22602
G1 X211.775 Y181.565 E.01658
G1 X206.519 Y176.308 E.23091
G3 X205.646 Y175.969 I.606 J-2.85 E.02923
G1 X211.242 Y181.565 E.24584
G1 X210.708 Y181.565 E.01658
G1 X167.579 Y138.435 E1.89466
G1 X168.112 Y138.435 E.01658
G1 X204.028 Y174.351 E1.57778
G3 X203.694 Y173.483 I3.674 J-1.914 E.02897
G1 X168.646 Y138.435 E1.53964
G1 X169.18 Y138.435 E.01658
G1 X203.581 Y172.836 E1.51123
G3 X203.579 Y172.301 I2.036 J-.273 E.01667
G1 X169.713 Y138.435 E1.48773
G1 X170.247 Y138.435 E.01658
G1 X203.627 Y171.815 E1.46638
G3 X203.73 Y171.385 I2.262 J.314 E.01377
G1 X170.781 Y138.435 E1.44746
G1 X171.314 Y138.435 E.01658
G1 X203.87 Y170.991 E1.43017
G3 X204.042 Y170.63 I1.894 J.682 E.01246
G1 X171.848 Y138.435 E1.41429
G1 X172.382 Y138.435 E.01658
G1 X204.244 Y170.298 E1.3997
G3 X204.472 Y169.992 I1.642 J.992 E.01186
G1 X172.915 Y138.435 E1.3863
G1 X173.449 Y138.435 E.01658
G1 X204.727 Y169.713 E1.37404
G3 X205.007 Y169.46 I1.409 J1.276 E.01176
G1 X173.983 Y138.435 E1.3629
G1 X174.516 Y138.435 E.01658
G1 X205.313 Y169.233 E1.35291
G3 X205.647 Y169.032 I1.166 J1.566 E.0121
G1 X175.05 Y138.435 E1.34412
G1 X175.584 Y138.435 E.01658
G1 X206.01 Y168.862 E1.33663
G3 X206.406 Y168.724 I.887 J1.912 E.01304
G1 X176.117 Y138.435 E1.33058
G1 X176.651 Y138.435 E.01658
G1 X206.84 Y168.625 E1.32621
G3 X207.321 Y168.571 I.506 J2.373 E.01504
G1 X177.184 Y138.435 E1.32387
G1 X177.718 Y138.435 E.01658
G1 X207.867 Y168.584 E1.32443
G3 X208.516 Y168.7 I-.253 J3.303 E.02052
G1 X178.252 Y138.435 E1.32951
G1 X178.785 Y138.435 E.01658
G1 X216.565 Y176.215 E1.65963
G1 X216.565 Y175.681 E.01658
G1 X179.319 Y138.435 E1.63619
G1 X179.853 Y138.435 E.01658
G1 X216.565 Y175.147 E1.61275
G1 X216.565 Y174.614 E.01658
G1 X180.386 Y138.435 E1.5893
G1 X180.92 Y138.435 E.01658
G1 X216.565 Y174.08 E1.56586
G1 X216.565 Y173.546 E.01658
G1 X181.454 Y138.435 E1.54242
G1 X181.987 Y138.435 E.01658
G1 X216.565 Y173.013 E1.51897
G1 X216.565 Y172.479 E.01658
G1 X182.521 Y138.435 E1.49553
G1 X183.055 Y138.435 E.01658
M73 P50 R8
G1 X216.565 Y171.945 E1.47209
G1 X216.565 Y171.412 E.01658
G1 X183.588 Y138.435 E1.44864
G1 X184.122 Y138.435 E.01658
G1 X216.565 Y170.878 E1.4252
G1 X216.565 Y170.344 E.01658
G1 X184.656 Y138.435 E1.40176
G1 X185.189 Y138.435 E.01658
G1 X216.565 Y169.811 E1.37831
G1 X216.565 Y169.277 E.01658
G1 X185.723 Y138.435 E1.35487
G1 X186.257 Y138.435 E.01658
G1 X216.565 Y168.743 E1.33143
G1 X216.565 Y168.21 E.01658
G1 X186.79 Y138.435 E1.30798
G1 X187.324 Y138.435 E.01658
G1 X216.565 Y167.676 E1.28454
G1 X216.565 Y167.142 E.01658
G1 X187.858 Y138.435 E1.2611
G1 X188.391 Y138.435 E.01658
G1 X216.565 Y166.609 E1.23765
G1 X216.565 Y166.075 E.01658
G1 X188.925 Y138.435 E1.21421
G1 X189.459 Y138.435 E.01658
G1 X216.565 Y165.541 E1.19077
G1 X216.565 Y165.008 E.01658
G1 X189.992 Y138.435 E1.16732
G1 X190.526 Y138.435 E.01658
G1 X216.565 Y164.474 E1.14388
G1 X216.565 Y163.941 E.01658
G1 X191.059 Y138.435 E1.12044
G1 X191.593 Y138.435 E.01658
G1 X216.565 Y163.407 E1.09699
G1 X216.565 Y162.873 E.01658
G1 X192.127 Y138.435 E1.07355
G1 X192.66 Y138.435 E.01658
G1 X216.565 Y162.34 E1.05011
G1 X216.565 Y161.806 E.01658
G1 X193.194 Y138.435 E1.02666
G1 X193.728 Y138.435 E.01658
G1 X216.565 Y161.272 E1.00322
G1 X216.565 Y160.739 E.01658
G1 X194.261 Y138.435 E.97978
G1 X194.795 Y138.435 E.01658
G1 X216.565 Y160.205 E.95633
G1 X216.565 Y159.671 E.01658
G1 X195.329 Y138.435 E.93289
G1 X195.862 Y138.435 E.01658
G1 X216.565 Y159.138 E.90945
G1 X216.565 Y158.604 E.01658
G1 X196.396 Y138.435 E.886
G1 X196.93 Y138.435 E.01658
G1 X216.565 Y158.07 E.86256
G1 X216.565 Y157.537 E.01658
G1 X197.463 Y138.435 E.83912
G1 X197.997 Y138.435 E.01658
G1 X216.565 Y157.003 E.81567
G1 X216.565 Y156.469 E.01658
G1 X198.531 Y138.435 E.79223
G1 X199.064 Y138.435 E.01658
G1 X216.565 Y155.936 E.76879
G1 X216.565 Y155.402 E.01658
G1 X199.598 Y138.435 E.74534
G1 X200.132 Y138.435 E.01658
G1 X216.565 Y154.868 E.7219
G1 X216.565 Y154.335 E.01658
G1 X200.665 Y138.435 E.69846
G1 X201.199 Y138.435 E.01658
G1 X216.565 Y153.801 E.67501
G1 X216.565 Y153.267 E.01658
G1 X201.733 Y138.435 E.65157
G1 X202.266 Y138.435 E.01658
G1 X216.565 Y152.734 E.62813
G1 X216.565 Y152.2 E.01658
G1 X202.8 Y138.435 E.60469
G1 X203.333 Y138.435 E.01658
G1 X216.565 Y151.666 E.58124
G1 X216.565 Y151.133 E.01658
G1 X203.867 Y138.435 E.5578
G1 X204.401 Y138.435 E.01658
G1 X216.565 Y150.599 E.53436
G1 X216.565 Y150.066 E.01658
G1 X204.934 Y138.435 E.51091
G1 X205.468 Y138.435 E.01658
G1 X216.565 Y149.532 E.48747
G1 X216.565 Y148.998 E.01658
G1 X206.002 Y138.435 E.46403
G1 X206.535 Y138.435 E.01658
G1 X216.565 Y148.465 E.44058
G1 X216.565 Y147.931 E.01658
G1 X207.069 Y138.435 E.41714
G1 X207.603 Y138.435 E.01658
G1 X216.565 Y147.397 E.3937
G1 X216.565 Y146.864 E.01658
G1 X208.136 Y138.435 E.37025
G1 X208.67 Y138.435 E.01658
G1 X216.565 Y146.33 E.34681
G1 X216.565 Y145.796 E.01658
G1 X209.204 Y138.435 E.32337
G1 X209.737 Y138.435 E.01658
G1 X216.565 Y145.263 E.29992
G1 X216.565 Y144.729 E.01658
G1 X210.271 Y138.435 E.27648
G1 X210.805 Y138.435 E.01658
G1 X216.565 Y144.195 E.25304
G1 X216.565 Y143.662 E.01658
G1 X211.338 Y138.435 E.22959
G1 X211.872 Y138.435 E.01658
G1 X216.565 Y143.128 E.20615
G1 X216.565 Y142.594 E.01658
G1 X212.406 Y138.435 E.18271
G1 X212.939 Y138.435 E.01658
G1 X216.565 Y142.061 E.15926
G1 X216.565 Y141.527 E.01658
G1 X213.473 Y138.435 E.13582
G1 X214.007 Y138.435 E.01658
G1 X216.565 Y140.993 E.11238
G1 X216.565 Y140.46 E.01658
G1 X214.54 Y138.435 E.08893
G1 X215.074 Y138.435 E.01658
G1 X216.565 Y139.926 E.06549
G1 X216.565 Y139.392 E.01658
G1 X215.608 Y138.435 E.04205
G1 X216.141 Y138.435 E.01658
G1 X216.734 Y139.028 E.02606
M204 S10000
G1 X210.344 Y181.734 F60000
G1 F15000
M204 S8000
G1 X167.045 Y138.435 E1.90212
G1 X166.511 Y138.435 E.01658
G1 X209.641 Y181.565 E1.89466
G1 X209.107 Y181.565 E.01658
G1 X165.978 Y138.435 E1.89466
G1 X165.444 Y138.435 E.01658
G1 X208.573 Y181.565 E1.89466
G1 X208.04 Y181.565 E.01658
M73 P51 R8
G1 X164.91 Y138.435 E1.89466
G1 X164.377 Y138.435 E.01658
G1 X207.506 Y181.565 E1.89466
G1 X206.972 Y181.565 E.01658
G1 X163.843 Y138.435 E1.89466
G1 X163.309 Y138.435 E.01658
G1 X206.439 Y181.565 E1.89466
G1 X205.905 Y181.565 E.01658
G1 X162.776 Y138.435 E1.89466
G1 X162.242 Y138.435 E.01658
G1 X205.372 Y181.565 E1.89466
G1 X204.838 Y181.565 E.01658
G1 X161.709 Y138.435 E1.89466
G1 X161.175 Y138.435 E.01658
G1 X204.304 Y181.565 E1.89466
G1 X203.771 Y181.565 E.01658
G1 X160.641 Y138.435 E1.89466
G1 X160.108 Y138.435 E.01658
G1 X203.237 Y181.565 E1.89466
G1 X202.703 Y181.565 E.01658
G1 X159.574 Y138.435 E1.89466
G1 X159.04 Y138.435 E.01658
G1 X202.17 Y181.565 E1.89466
G1 X201.636 Y181.565 E.01658
G1 X158.507 Y138.435 E1.89466
G1 X157.973 Y138.435 E.01658
G1 X201.102 Y181.565 E1.89466
G1 X200.569 Y181.565 E.01658
G1 X157.439 Y138.435 E1.89466
G1 X156.906 Y138.435 E.01658
G1 X200.035 Y181.565 E1.89466
G1 X199.501 Y181.565 E.01658
G1 X156.372 Y138.435 E1.89466
G1 X155.838 Y138.435 E.01658
G1 X198.968 Y181.565 E1.89466
G1 X198.434 Y181.565 E.01658
G1 X155.305 Y138.435 E1.89466
G1 X154.771 Y138.435 E.01658
G1 X197.9 Y181.565 E1.89466
G1 X197.367 Y181.565 E.01658
G1 X154.237 Y138.435 E1.89466
G1 X153.704 Y138.435 E.01658
G1 X196.833 Y181.565 E1.89466
G1 X196.299 Y181.565 E.01658
G1 X153.17 Y138.435 E1.89466
G1 X152.636 Y138.435 E.01658
G1 X195.766 Y181.565 E1.89466
G1 X195.232 Y181.565 E.01658
G1 X152.103 Y138.435 E1.89466
G1 X151.569 Y138.435 E.01658
G1 X194.698 Y181.565 E1.89466
G1 X194.165 Y181.565 E.01658
G1 X151.035 Y138.435 E1.89466
G1 X150.502 Y138.435 E.01658
G1 X193.631 Y181.565 E1.89466
G1 X193.098 Y181.565 E.01658
G1 X149.968 Y138.435 E1.89466
G1 X149.434 Y138.435 E.01658
G1 X192.564 Y181.565 E1.89466
G1 X192.03 Y181.565 E.01658
G1 X148.901 Y138.435 E1.89466
G1 X148.367 Y138.435 E.01658
G1 X191.497 Y181.565 E1.89466
G1 X190.963 Y181.565 E.01658
G1 X147.834 Y138.435 E1.89466
G1 X147.3 Y138.435 E.01658
G1 X190.429 Y181.565 E1.89466
G1 X189.896 Y181.565 E.01658
G1 X146.766 Y138.435 E1.89466
G1 X146.233 Y138.435 E.01658
G1 X189.362 Y181.565 E1.89466
G1 X188.828 Y181.565 E.01658
M73 P52 R8
G1 X145.699 Y138.435 E1.89466
G1 X145.165 Y138.435 E.01658
G1 X188.295 Y181.565 E1.89466
G1 X187.761 Y181.565 E.01658
G1 X144.632 Y138.435 E1.89466
G1 X144.098 Y138.435 E.01658
G1 X187.227 Y181.565 E1.89466
G1 X186.694 Y181.565 E.01658
G1 X143.564 Y138.435 E1.89466
G1 X143.031 Y138.435 E.01658
G1 X186.16 Y181.565 E1.89466
G1 X185.626 Y181.565 E.01658
G1 X142.497 Y138.435 E1.89466
G1 X141.963 Y138.435 E.01658
G1 X185.093 Y181.565 E1.89466
G1 X184.559 Y181.565 E.01658
G1 X141.43 Y138.435 E1.89466
G1 X140.896 Y138.435 E.01658
G1 X184.025 Y181.565 E1.89466
G1 X183.492 Y181.565 E.01658
G1 X140.362 Y138.435 E1.89466
G1 X139.829 Y138.435 E.01658
G1 X182.958 Y181.565 E1.89466
G1 X182.424 Y181.565 E.01658
G1 X139.295 Y138.435 E1.89466
G1 X138.761 Y138.435 E.01658
G1 X181.891 Y181.565 E1.89466
G1 X181.357 Y181.565 E.01658
G1 X146.305 Y146.513 E1.53983
G3 X146.419 Y147.16 I-4.372 J1.103 E.02044
G1 X180.823 Y181.565 E1.51138
G1 X180.29 Y181.565 E.01658
G1 X146.426 Y147.701 E1.48763
G3 X146.373 Y148.181 I-2.429 J-.026 E.01504
G1 X179.756 Y181.565 E1.46652
G1 X179.223 Y181.565 E.01658
G1 X146.273 Y148.615 E1.44748
G3 X146.134 Y149.01 I-2.044 J-.496 E.01302
G1 X178.689 Y181.565 E1.43013
G1 X178.155 Y181.565 E.01658
G1 X145.962 Y149.371 E1.41424
G3 X145.76 Y149.703 I-1.757 J-.839 E.01209
G1 X177.622 Y181.565 E1.39965
G1 X177.088 Y181.565 E.01658
G1 X145.524 Y150.001 E1.38659
G3 X145.275 Y150.285 I-1.29 J-.877 E.01178
G1 X176.554 Y181.565 E1.37409
G1 X176.021 Y181.565 E.01658
M73 P52 R7
G1 X144.995 Y150.539 E1.36297
G3 X144.688 Y150.766 I-1.289 J-1.414 E.01187
G1 X175.487 Y181.565 E1.35297
G1 X174.953 Y181.565 E.01658
G1 X144.355 Y150.966 E1.34417
G3 X143.992 Y151.137 I-1.035 J-1.728 E.01248
G1 X174.42 Y181.565 E1.33667
G1 X173.886 Y181.565 E.01658
G1 X143.596 Y151.275 E1.33061
G3 X143.163 Y151.375 I-.715 J-2.117 E.01385
G1 X173.352 Y181.565 E1.32623
G1 X172.819 Y181.565 E.01658
G1 X142.682 Y151.428 E1.32388
G3 X142.137 Y151.416 I-.165 J-4.854 E.01697
G1 X172.285 Y181.565 E1.32441
G1 X171.751 Y181.565 E.01658
G1 X141.227 Y151.04 E1.34093
; WIPE_START
G1 X141.934 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I1.186 J.275 P1  F60000
G1 X143.742 Y143.949 Z1
G1 Z.6
G1 E.4 F1800
G1 F15000
M204 S8000
G1 X138.228 Y138.435 E.24222
G1 X137.694 Y138.435 E.01658
G1 X142.84 Y143.581 E.22604
G2 X142.298 Y143.573 I-.343 J5.061 E.01683
G1 X137.16 Y138.435 E.2257
G1 X136.627 Y138.435 E.01658
G1 X141.82 Y143.628 E.22812
G2 X141.387 Y143.729 I.289 J2.211 E.01382
G1 X136.093 Y138.435 E.23257
G1 X135.56 Y138.435 E.01658
G1 X140.993 Y143.869 E.23868
G2 X140.631 Y144.041 I.678 J1.893 E.01246
G1 X135.026 Y138.435 E.24624
G1 X134.492 Y138.435 E.01658
G1 X140.299 Y144.242 E.25509
G2 X139.994 Y144.471 I.991 J1.64 E.01186
G1 X133.959 Y138.435 E.26513
G1 X133.435 Y138.435 E.01625
G1 X139.715 Y144.725 E.27609
G2 X139.465 Y145.009 I1.007 J1.136 E.01178
G1 X133.435 Y138.979 E.2649
G1 X133.435 Y139.513 E.01658
G1 X139.232 Y145.309 E.25463
G2 X139.031 Y145.643 I1.56 J1.165 E.0121
G1 X133.435 Y140.047 E.24583
G1 X133.435 Y140.58 E.01658
G1 X138.861 Y146.006 E.23833
G2 X138.723 Y146.402 I1.911 J.885 E.01305
G1 X133.435 Y141.114 E.23229
G1 X133.435 Y141.648 E.01658
G1 X138.625 Y146.837 E.22796
G2 X138.573 Y147.319 I2.386 J.498 E.01509
G1 X133.435 Y142.181 E.2257
G1 X133.435 Y142.715 E.01658
M73 P53 R7
G1 X138.582 Y147.862 E.2261
G2 X138.702 Y148.515 I4.832 J-.549 E.02066
G1 X133.435 Y143.249 E.23137
G1 X133.435 Y143.782 E.01658
G1 X171.218 Y181.565 E1.65977
G1 X170.684 Y181.565 E.01658
G1 X133.435 Y144.316 E1.63633
G1 X133.435 Y144.85 E.01658
G1 X170.15 Y181.565 E1.61288
G1 X169.617 Y181.565 E.01658
G1 X133.435 Y145.383 E1.58944
G1 X133.435 Y145.917 E.01658
G1 X169.083 Y181.565 E1.566
G1 X168.549 Y181.565 E.01658
G1 X133.435 Y146.451 E1.54256
G1 X133.435 Y146.984 E.01658
G1 X168.016 Y181.565 E1.51911
G1 X167.482 Y181.565 E.01658
G1 X133.435 Y147.518 E1.49567
G1 X133.435 Y148.051 E.01658
G1 X166.948 Y181.565 E1.47223
G1 X166.415 Y181.565 E.01658
G1 X133.435 Y148.585 E1.44878
G1 X133.435 Y149.119 E.01658
G1 X165.881 Y181.565 E1.42534
G1 X165.348 Y181.565 E.01658
G1 X133.435 Y149.652 E1.4019
G1 X133.435 Y150.186 E.01658
G1 X164.814 Y181.565 E1.37845
G1 X164.28 Y181.565 E.01658
G1 X133.435 Y150.72 E1.35501
G1 X133.435 Y151.253 E.01658
G1 X163.747 Y181.565 E1.33157
G1 X163.213 Y181.565 E.01658
G1 X133.435 Y151.787 E1.30812
G1 X133.435 Y152.321 E.01658
G1 X162.679 Y181.565 E1.28468
G1 X162.146 Y181.565 E.01658
G1 X133.435 Y152.854 E1.26124
G1 X133.435 Y153.388 E.01658
G1 X161.612 Y181.565 E1.23779
G1 X161.078 Y181.565 E.01658
G1 X133.435 Y153.922 E1.21435
G1 X133.435 Y154.455 E.01658
G1 X160.545 Y181.565 E1.19091
G1 X160.011 Y181.565 E.01658
G1 X133.435 Y154.989 E1.16746
G1 X133.435 Y155.523 E.01658
G1 X159.477 Y181.565 E1.14402
G1 X158.944 Y181.565 E.01658
G1 X133.435 Y156.056 E1.12058
G1 X133.435 Y156.59 E.01658
G1 X158.41 Y181.565 E1.09713
G1 X157.876 Y181.565 E.01658
G1 X133.435 Y157.124 E1.07369
G1 X133.435 Y157.657 E.01658
G1 X157.343 Y181.565 E1.05025
G1 X156.809 Y181.565 E.01658
G1 X133.435 Y158.191 E1.0268
G1 X133.435 Y158.725 E.01658
G1 X156.275 Y181.565 E1.00336
G1 X155.742 Y181.565 E.01658
G1 X133.435 Y159.258 E.97992
G1 X133.435 Y159.792 E.01658
G1 X155.208 Y181.565 E.95647
G1 X154.674 Y181.565 E.01658
G1 X133.435 Y160.326 E.93303
G1 X133.435 Y160.859 E.01658
G1 X154.141 Y181.565 E.90959
G1 X153.607 Y181.565 E.01658
G1 X133.435 Y161.393 E.88614
G1 X133.435 Y161.926 E.01658
G1 X153.073 Y181.565 E.8627
G1 X152.54 Y181.565 E.01658
G1 X133.435 Y162.46 E.83926
G1 X133.435 Y162.994 E.01658
G1 X152.006 Y181.565 E.81581
G1 X151.473 Y181.565 E.01658
G1 X133.435 Y163.527 E.79237
G1 X133.435 Y164.061 E.01658
G1 X150.939 Y181.565 E.76893
G1 X150.405 Y181.565 E.01658
G1 X133.435 Y164.595 E.74548
G1 X133.435 Y165.128 E.01658
G1 X149.872 Y181.565 E.72204
G1 X149.338 Y181.565 E.01658
G1 X133.435 Y165.662 E.6986
G1 X133.435 Y166.196 E.01658
G1 X148.804 Y181.565 E.67515
G1 X148.271 Y181.565 E.01658
G1 X133.435 Y166.729 E.65171
G1 X133.435 Y167.263 E.01658
G1 X147.737 Y181.565 E.62827
G1 X147.203 Y181.565 E.01658
G1 X133.435 Y167.797 E.60482
G1 X133.435 Y168.33 E.01658
G1 X146.67 Y181.565 E.58138
G1 X146.136 Y181.565 E.01658
G1 X133.435 Y168.864 E.55794
G1 X133.435 Y169.398 E.01658
G1 X145.602 Y181.565 E.5345
G1 X145.069 Y181.565 E.01658
G1 X133.435 Y169.931 E.51105
G1 X133.435 Y170.465 E.01658
G1 X144.535 Y181.565 E.48761
G1 X144.001 Y181.565 E.01658
G1 X133.435 Y170.999 E.46417
G1 X133.435 Y171.532 E.01658
G1 X143.468 Y181.565 E.44072
G1 X142.934 Y181.565 E.01658
G1 X133.435 Y172.066 E.41728
G1 X133.435 Y172.6 E.01658
G1 X142.4 Y181.565 E.39384
G1 X141.867 Y181.565 E.01658
G1 X133.435 Y173.133 E.37039
G1 X133.435 Y173.667 E.01658
G1 X141.333 Y181.565 E.34695
G1 X140.799 Y181.565 E.01658
G1 X133.435 Y174.201 E.32351
G1 X133.435 Y174.734 E.01658
G1 X140.266 Y181.565 E.30006
G1 X139.732 Y181.565 E.01658
M73 P54 R7
G1 X133.435 Y175.268 E.27662
G1 X133.435 Y175.801 E.01658
G1 X139.199 Y181.565 E.25318
G1 X138.665 Y181.565 E.01658
G1 X133.435 Y176.335 E.22973
G1 X133.435 Y176.869 E.01658
G1 X138.131 Y181.565 E.20629
G1 X137.598 Y181.565 E.01658
G1 X133.435 Y177.402 E.18285
G1 X133.435 Y177.936 E.01658
G1 X137.064 Y181.565 E.1594
G1 X136.53 Y181.565 E.01658
G1 X133.435 Y178.47 E.13596
G1 X133.435 Y179.003 E.01658
G1 X135.997 Y181.565 E.11252
G1 X135.463 Y181.565 E.01658
G1 X133.435 Y179.537 E.08907
G1 X133.435 Y180.071 E.01658
G1 X134.929 Y181.565 E.06563
G1 X134.396 Y181.565 E.01658
G1 X133.435 Y180.604 E.04219
G1 X133.435 Y181.138 E.01658
G1 X134.032 Y181.734 E.0262
; WIPE_START
G1 X133.435 Y181.138 E-.32048
G1 X133.435 Y180.981 E-.05953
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
    

    

    
        M9711 M0 E0 U175 V250 Z1 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 4/12
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
M106 S201.45
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X210.162 Y170.08 F60000
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X210.259 Y170.185 E.00478
G3 X207.41 Y168.899 I-2.759 J2.315 E.64999
G1 X207.59 Y168.899 E.00601
G3 X210.015 Y169.921 I-.09 J3.601 E.0903
G1 X210.122 Y170.036 E.00524
; COOLING_NODE: 0
M204 S250
G1 X209.875 Y170.346 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X209.959 Y170.437 E.00382
G3 X207.42 Y169.291 I-2.459 J2.063 E.53654
G1 X207.58 Y169.291 E.00497
G3 X209.741 Y170.202 I-.08 J3.209 E.07453
G1 X209.834 Y170.302 E.00425
; COOLING_NODE: 0
; WIPE_START
M204 S8000
G1 X209.959 Y170.437 E-.06958
G1 X210.152 Y170.692 E-.12165
G1 X210.319 Y170.965 E-.12161
G1 X210.396 Y171.124 E-.06716
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I.44 J-1.135 P1  F60000
G1 X140.995 Y144.229 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X141.019 Y144.217 E.0009
G3 X142.41 Y143.899 I1.481 J3.283 E.04816
G1 X142.59 Y143.899 E.00601
G3 X140.546 Y144.474 I-.09 J3.601 E.68611
G1 X140.942 Y144.258 E.01514
; COOLING_NODE: 1
M204 S250
G1 X141.18 Y144.574 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X142.42 Y144.291 I1.32 J2.925 E.03975
G1 X142.58 Y144.291 E.00497
G3 X141.125 Y144.599 I-.08 J3.209 E.5794
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X141.478 Y144.457 E-.14432
G1 X141.786 Y144.37 E-.12156
G1 X142.081 Y144.318 E-.11412
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I-.546 J1.087 P1  F60000
G1 X216.898 Y181.898 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X133.102 Y181.898 E2.80803
G1 X133.102 Y138.102 E1.46761
G1 X216.898 Y138.102 E2.80803
G1 X216.898 Y181.838 E1.4656
; COOLING_NODE: 2
M204 S250
G1 X217.29 Y182.29 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
; WIPE_START
M204 S8000
G1 X216.29 Y182.231 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I.358 J-1.163 P1  F60000
G1 X214.675 Y181.733 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X216.55 Y179.858 E.08885
G1 X216.55 Y176.02 E.12861
G1 X211.02 Y181.55 E.26206
G1 X207.182 Y181.55 E.12861
G1 X216.55 Y172.182 E.44394
G1 X216.55 Y168.344 E.12861
G1 X211.291 Y173.602 E.2492
G2 X210.771 Y170.285 I-3.826 J-1.1 E.11617
G1 X216.55 Y164.506 E.27386
G1 X216.55 Y160.668 E.12861
G1 X208.53 Y168.688 E.38005
G2 X203.69 Y173.528 I-1.027 J3.814 E.2775
G1 X195.668 Y181.55 E.38016
G1 X199.506 Y181.55 E.12861
G1 X205.287 Y175.769 E.27396
G2 X208.605 Y176.288 I2.238 J-3.439 E.11597
G1 X203.161 Y181.733 E.25803
M204 S10000
G1 X191.647 Y181.733 F60000
G1 F18423.913
M204 S8000
G1 X216.55 Y156.83 E1.18016
G1 X216.55 Y152.992 E.12861
G1 X187.992 Y181.55 E1.35336
G1 X184.154 Y181.55 E.12861
G1 X216.55 Y149.154 E1.53525
G1 X216.55 Y145.316 E.12861
G1 X180.316 Y181.55 E1.71713
G1 X176.478 Y181.55 E.12861
G1 X216.55 Y141.478 E1.89902
G1 X216.55 Y138.45 E.10146
G1 X215.74 Y138.45 E.02715
G1 X172.64 Y181.55 E2.04251
G1 X168.802 Y181.55 E.12861
G1 X211.902 Y138.45 E2.04251
G1 X208.064 Y138.45 E.12861
G1 X164.964 Y181.55 E2.04251
G1 X161.126 Y181.55 E.12861
G1 X204.226 Y138.45 E2.04251
G1 X200.388 Y138.45 E.12861
G1 X157.288 Y181.55 E2.04251
G1 X153.45 Y181.55 E.12861
G1 X196.55 Y138.45 E2.04251
G1 X192.712 Y138.45 E.12861
G1 X149.612 Y181.55 E2.04251
G1 X145.774 Y181.55 E.12861
G1 X188.874 Y138.45 E2.04251
G1 X185.036 Y138.45 E.12861
G1 X141.936 Y181.55 E2.04251
G1 X138.098 Y181.55 E.12861
G1 X181.198 Y138.45 E2.04251
G1 X177.36 Y138.45 E.12861
G1 X134.26 Y181.55 E2.04251
G1 X133.45 Y181.55 E.02715
G1 X133.45 Y178.522 E.10146
G1 X173.522 Y138.45 E1.89902
M73 P55 R7
G1 X169.684 Y138.45 E.12861
G1 X133.45 Y174.684 E1.71713
G1 X133.45 Y170.846 E.12861
G1 X165.846 Y138.45 E1.53525
G1 X162.008 Y138.45 E.12861
G1 X133.45 Y167.008 E1.35336
G1 X133.45 Y163.17 E.12861
G1 X158.17 Y138.45 E1.17148
G1 X154.332 Y138.45 E.12861
G1 X146.31 Y146.472 E.38016
G2 X144.713 Y144.231 I-4.029 J1.181 E.09395
G1 X150.494 Y138.45 E.27396
G1 X146.656 Y138.45 E.12861
G1 X141.394 Y143.712 E.24935
G2 X138.709 Y146.398 I1.111 J3.797 E.13275
G1 X133.45 Y151.656 E.2492
G1 X133.45 Y155.494 E.12861
G1 X139.229 Y149.715 E.27386
G2 X141.47 Y151.312 I3.304 J-2.265 E.09413
G1 X133.267 Y159.515 E.38873
M204 S10000
G1 X133.267 Y148.001 F60000
G1 F18423.913
M204 S8000
G1 X142.818 Y138.45 E.45262
G1 X138.98 Y138.45 E.12861
G1 X133.45 Y143.98 E.26206
G1 X133.45 Y140.142 E.12861
G1 X135.325 Y138.267 E.08885
; WIPE_START
G1 X134.618 Y138.974 E-.38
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
    

    

    
        M9711 M0 E0 U175 V250 Z1.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 5/12
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X210.164 Y170.081 F60000
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X210.259 Y170.185 E.00472
G3 X207.41 Y168.899 I-2.759 J2.315 E.64999
G1 X207.59 Y168.899 E.00601
G3 X210.015 Y169.921 I-.09 J3.601 E.0903
G1 X210.123 Y170.037 E.00531
; COOLING_NODE: 0
M204 S250
G1 X209.877 Y170.348 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X209.959 Y170.437 E.00376
G3 X207.42 Y169.291 I-2.459 J2.063 E.53654
G1 X207.58 Y169.291 E.00497
G3 X209.741 Y170.202 I-.08 J3.209 E.07453
G1 X209.836 Y170.304 E.00431
; COOLING_NODE: 0
; WIPE_START
M204 S8000
G1 X209.959 Y170.437 E-.06882
G1 X210.152 Y170.692 E-.12165
G1 X210.319 Y170.965 E-.1216
G1 X210.397 Y171.126 E-.06793
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I.44 J-1.135 P1  F60000
G1 X141.002 Y144.225 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X141.019 Y144.216 E.00062
G3 X142.41 Y143.899 I1.481 J3.283 E.04815
G1 X142.59 Y143.899 E.00601
G3 X140.699 Y144.38 I-.09 J3.601 E.69213
G1 X140.949 Y144.252 E.00942
; COOLING_NODE: 1
M204 S250
G1 X141.18 Y144.574 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X142.42 Y144.291 I1.32 J2.925 E.03975
G1 X142.58 Y144.291 E.00497
G3 X141.125 Y144.599 I-.08 J3.209 E.5794
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X141.478 Y144.457 E-.14429
G1 X141.786 Y144.37 E-.12165
G1 X142.081 Y144.318 E-.11405
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-.546 J1.087 P1  F60000
G1 X216.898 Y181.898 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X133.102 Y181.898 E2.80803
G1 X133.102 Y138.102 E1.46761
G1 X216.898 Y138.102 E2.80803
G1 X216.898 Y181.838 E1.4656
; COOLING_NODE: 2
M204 S250
G1 X217.29 Y182.29 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
; WIPE_START
M204 S8000
G1 X216.29 Y182.231 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I.075 J-1.215 P1  F60000
G1 X208.247 Y181.733 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X164.964 Y138.45 E2.05119
G1 X161.126 Y138.45 E.12861
G1 X204.226 Y181.55 E2.04251
G1 X200.388 Y181.55 E.12861
G1 X157.288 Y138.45 E2.04251
G1 X153.45 Y138.45 E.12861
G1 X196.55 Y181.55 E2.04251
G1 X192.712 Y181.55 E.12861
G1 X149.612 Y138.45 E2.04251
G1 X145.774 Y138.45 E.12861
G1 X188.874 Y181.55 E2.04251
G1 X185.036 Y181.55 E.12861
G1 X141.936 Y138.45 E2.04251
G1 X138.098 Y138.45 E.12861
G1 X143.278 Y143.63 E.24547
G2 X140.143 Y144.333 I-.736 J4.065 E.11059
G1 X134.26 Y138.45 E.27877
G1 X133.45 Y138.45 E.02715
G1 X133.45 Y141.478 E.10146
G1 X138.64 Y146.668 E.24594
G2 X143.332 Y151.36 I3.864 J.828 E.26393
G1 X173.522 Y181.55 E1.4307
G1 X177.36 Y181.55 E.12861
G1 X145.668 Y149.858 E1.50189
G2 X146.374 Y146.726 I-3.391 J-2.41 E.11046
G1 X181.381 Y181.733 E1.65901
M204 S10000
G1 X169.867 Y181.733 F60000
G1 F18423.913
M204 S8000
G1 X133.45 Y145.316 E1.72581
G1 X133.45 Y149.154 E.12861
G1 X165.846 Y181.55 E1.53525
G1 X162.008 Y181.55 E.12861
G1 X133.45 Y152.992 E1.35336
G1 X133.45 Y156.83 E.12861
G1 X158.17 Y181.55 E1.17148
G1 X154.332 Y181.55 E.12861
G1 X133.45 Y160.668 E.98959
G1 X133.45 Y164.506 E.12861
M73 P56 R7
G1 X150.494 Y181.55 E.80771
G1 X146.656 Y181.55 E.12861
G1 X133.45 Y168.344 E.62583
G1 X133.45 Y172.182 E.12861
G1 X142.818 Y181.55 E.44394
G1 X138.98 Y181.55 E.12861
G1 X133.45 Y176.02 E.26206
G1 X133.45 Y179.858 E.12861
G1 X135.325 Y181.733 E.08885
M204 S10000
G1 X176.295 Y138.267 F60000
G1 F18423.913
M204 S8000
G1 X206.668 Y168.64 E1.43938
G2 X204.332 Y170.142 I.858 J3.902 E.09505
G1 X172.64 Y138.45 E1.50189
G1 X168.802 Y138.45 E.12861
G1 X203.626 Y173.274 E1.65033
G2 X206.722 Y176.37 I3.885 J-.789 E.15542
G1 X211.902 Y181.55 E.24547
G1 X215.74 Y181.55 E.12861
G1 X209.857 Y175.667 E.27877
G2 X211.36 Y173.332 I-2.39 J-3.189 E.09505
G1 X216.55 Y178.522 E.24594
G1 X216.55 Y174.684 E.12861
G1 X180.316 Y138.45 E1.71713
G1 X184.154 Y138.45 E.12861
G1 X216.55 Y170.846 E1.53525
G1 X216.55 Y167.008 E.12861
G1 X187.992 Y138.45 E1.35336
G1 X191.83 Y138.45 E.12861
G1 X216.55 Y163.17 E1.17148
G1 X216.55 Y159.332 E.12861
G1 X195.668 Y138.45 E.98959
G1 X199.506 Y138.45 E.12861
G1 X216.55 Y155.494 E.80771
G1 X216.55 Y151.656 E.12861
G1 X203.344 Y138.45 E.62583
G1 X207.182 Y138.45 E.12861
G1 X216.55 Y147.818 E.44394
G1 X216.55 Y143.98 E.12861
G1 X211.02 Y138.45 E.26206
G1 X214.858 Y138.45 E.12861
G1 X216.733 Y140.325 E.08885
; WIPE_START
G1 X216.026 Y139.618 E-.38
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
    

    

    
        M9711 M0 E0 U175 V250 Z1.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 6/12
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X210.165 Y170.082 F60000
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X210.259 Y170.185 E.00467
G3 X207.41 Y168.899 I-2.759 J2.315 E.65
G1 X207.59 Y168.899 E.00602
G3 X210.015 Y169.921 I-.09 J3.601 E.09029
G1 X210.124 Y170.038 E.00535
; COOLING_NODE: 0
M204 S250
G1 X209.877 Y170.349 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X209.959 Y170.437 E.00372
G3 X207.42 Y169.291 I-2.459 J2.063 E.53654
G1 X207.58 Y169.291 E.00497
G3 X209.741 Y170.202 I-.08 J3.209 E.07453
G1 X209.837 Y170.305 E.00435
; COOLING_NODE: 0
; WIPE_START
M204 S8000
G1 X209.959 Y170.437 E-.06837
G1 X210.152 Y170.692 E-.12155
G1 X210.319 Y170.965 E-.12167
G1 X210.397 Y171.127 E-.0684
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I.44 J-1.135 P1  F60000
G1 X141.002 Y144.225 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X141.019 Y144.216 E.00063
G3 X142.41 Y143.899 I1.481 J3.283 E.04815
G1 X142.59 Y143.899 E.00602
G3 X140.699 Y144.381 I-.09 J3.601 E.69212
G1 X140.949 Y144.252 E.00941
; COOLING_NODE: 1
M204 S250
G1 X141.18 Y144.574 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X142.42 Y144.291 I1.32 J2.925 E.03975
G1 X142.58 Y144.291 E.00497
G3 X141.125 Y144.599 I-.08 J3.209 E.5794
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X141.478 Y144.457 E-.14432
G1 X141.786 Y144.37 E-.12156
G1 X142.081 Y144.318 E-.11412
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I-.546 J1.087 P1  F60000
G1 X216.898 Y181.898 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X133.102 Y181.898 E2.80803
G1 X133.102 Y138.102 E1.46761
G1 X216.898 Y138.102 E2.80803
G1 X216.898 Y181.838 E1.4656
; COOLING_NODE: 2
M204 S250
G1 X217.29 Y182.29 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
; WIPE_START
M204 S8000
G1 X216.29 Y182.231 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I.358 J-1.163 P1  F60000
G1 X214.675 Y181.733 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X216.55 Y179.858 E.08885
G1 X216.55 Y176.02 E.12861
G1 X211.02 Y181.55 E.26206
G1 X207.182 Y181.55 E.12861
G1 X216.55 Y172.182 E.44394
G1 X216.55 Y168.344 E.12861
G1 X211.291 Y173.602 E.2492
G2 X210.771 Y170.285 I-3.826 J-1.099 E.11617
G1 X216.55 Y164.506 E.27386
G1 X216.55 Y160.668 E.12861
G1 X208.53 Y168.688 E.38005
G2 X203.69 Y173.528 I-1.006 J3.835 E.27682
G1 X195.668 Y181.55 E.38016
G1 X199.506 Y181.55 E.12861
G1 X205.287 Y175.769 E.27396
G2 X208.605 Y176.288 I2.238 J-3.439 E.11597
G1 X203.161 Y181.733 E.25803
M204 S10000
G1 X191.647 Y181.733 F60000
G1 F18423.913
M204 S8000
G1 X216.55 Y156.83 E1.18016
G1 X216.55 Y152.992 E.12861
G1 X187.992 Y181.55 E1.35336
G1 X184.154 Y181.55 E.12861
G1 X216.55 Y149.154 E1.53525
G1 X216.55 Y145.316 E.12861
G1 X180.316 Y181.55 E1.71713
G1 X176.478 Y181.55 E.12861
G1 X216.55 Y141.478 E1.89902
G1 X216.55 Y138.45 E.10146
G1 X215.74 Y138.45 E.02715
G1 X172.64 Y181.55 E2.04251
G1 X168.802 Y181.55 E.12861
G1 X211.902 Y138.45 E2.04251
G1 X208.064 Y138.45 E.12861
M73 P57 R7
G1 X164.964 Y181.55 E2.04251
G1 X161.126 Y181.55 E.12861
G1 X204.226 Y138.45 E2.04251
G1 X200.388 Y138.45 E.12861
G1 X157.288 Y181.55 E2.04251
G1 X153.45 Y181.55 E.12861
G1 X196.55 Y138.45 E2.04251
G1 X192.712 Y138.45 E.12861
G1 X149.612 Y181.55 E2.04251
G1 X145.774 Y181.55 E.12861
G1 X188.874 Y138.45 E2.04251
G1 X185.036 Y138.45 E.12861
G1 X141.936 Y181.55 E2.04251
G1 X138.098 Y181.55 E.12861
G1 X181.198 Y138.45 E2.04251
G1 X177.36 Y138.45 E.12861
G1 X134.26 Y181.55 E2.04251
G1 X133.45 Y181.55 E.02715
G1 X133.45 Y178.522 E.10146
G1 X173.522 Y138.45 E1.89902
G1 X169.684 Y138.45 E.12861
G1 X133.45 Y174.684 E1.71713
G1 X133.45 Y170.846 E.12861
G1 X165.846 Y138.45 E1.53525
G1 X162.008 Y138.45 E.12861
G1 X133.45 Y167.008 E1.35336
G1 X133.45 Y163.17 E.12861
G1 X158.17 Y138.45 E1.17148
G1 X154.332 Y138.45 E.12861
G1 X146.31 Y146.472 E.38016
G2 X144.713 Y144.231 I-4.028 J1.181 E.09395
G1 X150.494 Y138.45 E.27396
G1 X146.656 Y138.45 E.12861
G1 X141.394 Y143.712 E.24935
G2 X138.709 Y146.398 I1.111 J3.797 E.13276
G1 X133.45 Y151.656 E.2492
G1 X133.45 Y155.494 E.12861
G1 X139.229 Y149.715 E.27386
G2 X141.47 Y151.312 I3.304 J-2.265 E.09413
G1 X133.267 Y159.515 E.38873
M204 S10000
G1 X133.267 Y148.001 F60000
G1 F18423.913
M204 S8000
G1 X142.818 Y138.45 E.45262
G1 X138.98 Y138.45 E.12861
G1 X133.45 Y143.98 E.26206
G1 X133.45 Y140.142 E.12861
G1 X135.325 Y138.267 E.08885
; WIPE_START
G1 X134.618 Y138.974 E-.38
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
    

    

    
        M9711 M0 E0 U175 V250 Z1.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 7/12
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
M106 S196.35
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X210.166 Y170.083 F60000
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X210.259 Y170.185 E.00462
G3 X207.41 Y168.899 I-2.759 J2.315 E.64999
G1 X207.59 Y168.899 E.00602
G3 X210.015 Y169.921 I-.09 J3.601 E.0903
G1 X210.125 Y170.04 E.0054
; COOLING_NODE: 0
M204 S250
G1 X209.879 Y170.35 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X209.959 Y170.437 E.00367
G3 X207.42 Y169.291 I-2.459 J2.063 E.53654
G1 X207.58 Y169.291 E.00497
G3 X209.741 Y170.202 I-.08 J3.209 E.07453
G1 X209.838 Y170.306 E.0044
; COOLING_NODE: 0
; WIPE_START
M204 S8000
G1 X209.959 Y170.437 E-.06775
G1 X210.152 Y170.692 E-.12165
G1 X210.319 Y170.965 E-.12164
G1 X210.398 Y171.128 E-.06896
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I.44 J-1.135 P1  F60000
G1 X141.036 Y144.21 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X141.353 Y144.085 E.0114
G3 X142.41 Y143.899 I1.147 J3.414 E.03611
G1 X142.59 Y143.899 E.00602
G3 X140.981 Y144.234 I-.09 J3.601 E.7028
; COOLING_NODE: 1
M204 S250
G1 X141.18 Y144.574 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X142.42 Y144.291 I1.32 J2.925 E.03975
G1 X142.58 Y144.291 E.00497
G3 X141.125 Y144.599 I-.08 J3.209 E.5794
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X141.478 Y144.457 E-.14439
G1 X141.786 Y144.37 E-.12149
G1 X142.081 Y144.318 E-.11412
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-.546 J1.087 P1  F60000
G1 X216.898 Y181.898 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X133.102 Y181.898 E2.80803
G1 X133.102 Y138.102 E1.46761
G1 X216.898 Y138.102 E2.80803
G1 X216.898 Y181.838 E1.4656
; COOLING_NODE: 2
M204 S250
G1 X217.29 Y182.29 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
; WIPE_START
M204 S8000
G1 X216.29 Y182.231 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I.126 J-1.21 P1  F60000
G1 X207.87 Y181.356 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X165.341 Y138.827 E2.01544
G1 X161.503 Y138.827 E.12861
G1 X203.848 Y181.172 E2.00676
G1 X200.01 Y181.172 E.12861
G1 X157.665 Y138.827 E2.00676
G1 X153.827 Y138.827 E.12861
G1 X196.172 Y181.172 E2.00676
G1 X192.335 Y181.172 E.12861
G1 X149.99 Y138.827 E2.00676
G1 X146.152 Y138.827 E.12861
M73 P58 R7
G1 X188.497 Y181.172 E2.00676
G1 X184.659 Y181.172 E.12861
G1 X142.314 Y138.827 E2.00676
G1 X138.476 Y138.827 E.12861
G1 X142.833 Y143.185 E.20649
G2 X139.876 Y144.066 I-.242 J4.592 E.10544
G1 X134.638 Y138.827 E.24824
G1 X133.827 Y138.827 E.02715
G1 X133.827 Y141.855 E.10146
G1 X138.331 Y146.358 E.2134
G2 X143.642 Y151.67 I4.192 J1.119 E.30426
G1 X173.145 Y181.172 E1.39816
G1 X176.983 Y181.172 E.12861
G1 X145.935 Y150.125 E1.47136
G2 X146.812 Y147.164 I-3.482 J-2.641 E.10578
G1 X181.004 Y181.356 E1.62038
M204 S10000
G1 X169.49 Y181.356 F60000
G1 F18423.913
M204 S8000
G1 X133.827 Y145.693 E1.69007
G1 X133.827 Y149.531 E.12861
G1 X165.469 Y181.172 E1.4995
G1 X161.631 Y181.172 E.12861
G1 X133.827 Y153.369 E1.31762
G1 X133.827 Y157.207 E.12861
G1 X157.793 Y181.172 E1.13573
G1 X153.955 Y181.172 E.12861
G1 X133.827 Y161.045 E.95385
G1 X133.827 Y164.883 E.12861
G1 X150.117 Y181.172 E.77196
G1 X146.279 Y181.172 E.12861
G1 X133.827 Y168.721 E.59008
G1 X133.827 Y172.559 E.12861
G1 X142.441 Y181.172 E.40819
G1 X138.603 Y181.172 E.12861
G1 X133.827 Y176.397 E.22631
G1 X133.827 Y180.235 E.12861
G1 X134.948 Y181.356 E.0531
M204 S10000
G1 X138.621 Y146.7 F60000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
G1 F3000;_EXTRUDE_SET_SPEED
M204 S8000
G1 X138.853 Y145.946 E.02209
G1 X139.232 Y145.255 E.02206
G1 X139.607 Y144.798 E.01652
G1 X140.2 Y144.275 E.02216
G1 X140.884 Y143.88 E.0221
G1 X141.633 Y143.632 E.02208
G1 X142.417 Y143.537 E.0221
G1 X143.204 Y143.599 E.02209
G1 X143.963 Y143.816 E.0221
G1 X144.664 Y144.179 E.02209
G1 X145.279 Y144.673 E.02209
G1 X145.784 Y145.28 E.02209
G1 X146.159 Y145.975 E.02209
G1 X146.388 Y146.73 E.02209
G1 X146.465 Y147.5 E.02166
G3 X146.379 Y148.3 I-11.787 J-.861 E.02252
G1 X146.147 Y149.054 E.02209
G1 X145.767 Y149.745 E.02206
G1 X145.303 Y150.301 E.02028
G1 X144.798 Y150.722 E.0184
G1 X144.115 Y151.117 E.02209
G1 X143.367 Y151.368 E.02208
G1 X142.583 Y151.463 E.0221
G1 X141.796 Y151.401 E.02209
G1 X141.037 Y151.184 E.0221
G1 X140.336 Y150.821 E.02209
G1 X139.721 Y150.326 E.02209
G1 X139.216 Y149.72 E.02209
G1 X138.841 Y149.025 E.0221
G1 X138.612 Y148.27 E.02209
G1 X138.536 Y147.484 E.02209
G1 X138.614 Y146.76 E.0204
; Slow Down End
; WIPE_START
G1 X138.536 Y147.484 E-.27697
G1 X138.562 Y147.754 E-.10303
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I.283 J1.184 P1  F60000
G1 X176.672 Y138.644 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X206.358 Y168.33 E1.40684
G2 X204.062 Y169.872 I1.159 J4.208 E.09431
G1 X173.017 Y138.827 E1.47121
G1 X169.179 Y138.827 E.12861
G1 X203.188 Y172.836 E1.6117
G2 X207.167 Y176.815 I4.323 J-.344 E.20519
G1 X211.524 Y181.172 E.20649
G1 X215.362 Y181.172 E.12861
G1 X210.126 Y175.936 E.24817
G2 X211.67 Y173.642 I-2.704 J-3.488 E.09424
G1 X216.172 Y178.145 E.21336
G1 X216.172 Y174.307 E.12861
G1 X180.693 Y138.827 E1.68138
G1 X184.531 Y138.827 E.12861
G1 X216.172 Y170.469 E1.4995
G1 X216.172 Y166.631 E.12861
G1 X188.369 Y138.827 E1.31762
G1 X192.207 Y138.827 E.12861
M73 P58 R6
G1 X216.172 Y162.793 E1.13573
G1 X216.172 Y158.955 E.12861
G1 X196.045 Y138.827 E.95385
G1 X199.883 Y138.827 E.12861
G1 X216.172 Y155.117 E.77196
G1 X216.172 Y151.279 E.12861
G1 X203.721 Y138.827 E.59008
G1 X207.559 Y138.827 E.12861
G1 X216.172 Y147.441 E.40819
G1 X216.172 Y143.603 E.12861
G1 X211.397 Y138.827 E.22631
G1 X215.235 Y138.827 E.12861
G1 X216.356 Y139.948 E.0531
M204 S10000
G1 X216.376 Y138.465 F60000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.39401
G1 F3000;_EXTRUDE_SET_SPEED
M204 S8000
G1 X216.508 Y138.492 E.00389
G1 X216.535 Y138.624 E.00389
G1 X216.535 Y181.376 E1.23559
G1 X216.508 Y181.508 E.00389
G1 X216.376 Y181.535 E.00389
G1 X133.624 Y181.535 E2.39164
G1 X133.492 Y181.508 E.00389
G1 X133.465 Y181.376 E.00389
G1 X133.465 Y138.624 E1.23559
G1 X133.492 Y138.492 E.00389
G1 X133.624 Y138.465 E.00389
G1 X216.316 Y138.465 E2.3899
; Slow Down End
; WIPE_START
M73 P59 R6
G1 X215.316 Y138.465 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-1.153 J-.388 P1  F60000
G1 X203.612 Y173.27 Z1.8
G1 Z1.4
G1 E.4 F1800
; Slow Down Start
; LINE_WIDTH: 0.38292
G1 F3000;_EXTRUDE_SET_SPEED
M204 S8000
G1 X203.536 Y172.484 E.02209
G1 X203.617 Y171.699 E.0221
G1 X203.862 Y170.952 E.022
G1 X204.126 Y170.423 E.01655
G1 X204.605 Y169.792 E.02217
G1 X205.199 Y169.272 E.0221
G1 X205.884 Y168.88 E.02209
G1 X206.633 Y168.632 E.02208
G1 X207.417 Y168.537 E.0221
G1 X208.204 Y168.599 E.02209
G1 X208.963 Y168.816 E.0221
G1 X209.664 Y169.179 E.02209
G1 X210.279 Y169.674 E.02209
G1 X210.784 Y170.28 E.02209
G1 X211.159 Y170.975 E.02209
G1 X211.388 Y171.73 E.02208
G1 X211.465 Y172.5 E.02166
G3 X211.382 Y173.301 I-14.021 J-1.047 E.02254
G1 X211.148 Y174.053 E.02205
G3 X209.754 Y175.757 I-3.848 J-1.725 E.06232
G1 X209.116 Y176.12 E.02056
G1 X208.367 Y176.368 E.02209
G1 X207.583 Y176.463 E.02209
G1 X206.796 Y176.401 E.02209
G1 X206.037 Y176.184 E.0221
G1 X205.336 Y175.821 E.02209
G1 X204.721 Y175.327 E.02209
G1 X204.216 Y174.72 E.02209
G1 X203.841 Y174.025 E.0221
G1 X203.629 Y173.327 E.02041
; Slow Down End
; WIPE_START
G1 X203.841 Y174.025 E-.27711
G1 X203.97 Y174.263 E-.10289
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
    

    

    
        M9711 M0 E0 U175 V250 Z1.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 8/12
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
M106 S153
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X210.166 Y170.084 F60000
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X210.259 Y170.185 E.00461
G3 X207.41 Y168.899 I-2.759 J2.315 E.65
G1 X207.59 Y168.899 E.00602
G3 X210.015 Y169.921 I-.09 J3.601 E.09029
G1 X210.125 Y170.04 E.00541
; COOLING_NODE: 0
M204 S250
G1 X209.879 Y170.349 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X210.152 Y170.692 E.0136
G3 X207.42 Y169.291 I-2.652 J1.808 E.5266
G1 X207.58 Y169.291 E.00497
G3 X209.84 Y170.303 I-.08 J3.209 E.07893
; COOLING_NODE: 0
; WIPE_START
M204 S8000
G1 X210.152 Y170.692 E-.1893
G1 X210.319 Y170.965 E-.12156
G1 X210.398 Y171.129 E-.06914
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I.44 J-1.135 P1  F60000
G1 X141.001 Y144.225 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X141.019 Y144.216 E.00065
G3 X142.41 Y143.899 I1.481 J3.283 E.04815
G1 X142.59 Y143.899 E.00602
G3 X140.699 Y144.38 I-.09 J3.601 E.69213
G1 X140.948 Y144.253 E.00938
; COOLING_NODE: 1
M204 S250
G1 X141.18 Y144.574 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X142.42 Y144.291 I1.32 J2.925 E.03975
G1 X142.58 Y144.291 E.00497
G3 X141.125 Y144.599 I-.08 J3.209 E.5794
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X141.478 Y144.457 E-.14432
G1 X141.786 Y144.37 E-.12156
G1 X142.081 Y144.318 E-.11412
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-.546 J1.087 P1  F60000
G1 X216.898 Y181.898 Z2
G1 Z1.6
G1 E.4 F1800
M106 S255
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X133.102 Y181.898 E2.80803
G1 X133.102 Y138.102 E1.46761
G1 X216.898 Y138.102 E2.80803
G1 X216.898 Y181.838 E1.4656
; COOLING_NODE: 2
M204 S250
G1 X217.29 Y182.29 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
; WIPE_START
M204 S8000
G1 X216.29 Y182.231 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I.885 J-.835 P1  F60000
G1 X215.818 Y181.731 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40131
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S8000
G1 X216.528 Y181.021 E.05227
G1 X216.528 Y180.383 E.03323
G1 X215.383 Y181.528 E.08435
G1 X214.744 Y181.528 E.03323
G1 X216.528 Y179.744 E.13134
G1 X216.528 Y179.106 E.03323
G1 X214.106 Y181.528 E.17834
G1 X213.468 Y181.528 E.03323
G1 X216.528 Y178.468 E.22533
G1 X216.528 Y177.83 E.03323
G1 X212.83 Y181.528 E.27232
G1 X212.191 Y181.528 E.03323
G1 X216.528 Y177.191 E.31931
G1 X216.528 Y176.553 E.03323
G1 X211.553 Y181.528 E.3663
G1 X210.915 Y181.528 E.03323
G1 X216.528 Y175.915 E.4133
G1 X216.528 Y175.277 E.03323
G1 X210.277 Y181.528 E.46029
G1 X209.638 Y181.528 E.03323
G1 X216.528 Y174.638 E.50728
G1 X216.528 Y174 E.03323
G1 X209 Y181.528 E.55427
G1 X208.362 Y181.528 E.03323
G1 X216.528 Y173.362 E.60126
G1 X216.528 Y172.724 E.03323
G1 X207.724 Y181.528 E.64826
G1 X207.085 Y181.528 E.03323
G1 X216.528 Y172.085 E.69525
G1 X216.528 Y171.447 E.03323
G1 X206.447 Y181.528 E.74224
G1 X205.809 Y181.528 E.03323
G1 X216.528 Y170.809 E.78923
G1 X216.528 Y170.171 E.03323
G1 X205.171 Y181.528 E.83622
G1 X204.532 Y181.528 E.03323
G1 X216.528 Y169.532 E.88322
G1 X216.528 Y168.894 E.03323
M73 P60 R6
G1 X203.894 Y181.528 E.93021
G1 X203.256 Y181.528 E.03323
G1 X208.422 Y176.362 E.38035
G3 X207.681 Y176.465 I-1.031 J-4.709 E.03899
G1 X202.618 Y181.528 E.37278
G1 X201.979 Y181.528 E.03323
G1 X207.064 Y176.444 E.37434
G1 X206.97 Y176.432 E.00489
G3 X206.523 Y176.347 I.204 J-2.281 E.02377
G1 X201.341 Y181.528 E.38151
G1 X200.703 Y181.528 E.03323
G1 X206.038 Y176.193 E.39281
G3 X205.605 Y175.987 I.81 J-2.263 E.02498
G1 X200.065 Y181.528 E.40795
G1 X199.426 Y181.528 E.03323
G1 X205.213 Y175.742 E.42602
G3 X204.857 Y175.459 I1.353 J-2.067 E.02368
G1 X198.788 Y181.528 E.44684
G1 X198.15 Y181.528 E.03323
G1 X204.538 Y175.14 E.47031
G3 X204.254 Y174.786 I1.63 J-1.593 E.02368
G1 X197.512 Y181.528 E.49643
G1 X196.873 Y181.528 E.03323
G1 X204.008 Y174.393 E.52532
G3 X203.808 Y173.956 I2.085 J-1.22 E.02511
G1 X196.235 Y181.528 E.55754
G1 X195.597 Y181.528 E.03323
G1 X203.653 Y173.472 E.59317
G3 X203.553 Y172.934 I2.637 J-.77 E.02854
G1 X194.959 Y181.528 E.63278
G1 X194.32 Y181.528 E.03323
G1 X203.537 Y172.312 E.67859
G3 X203.648 Y171.562 I5.145 J.38 E.03948
G1 X193.682 Y181.528 E.73377
G1 X193.044 Y181.528 E.03323
G1 X216.528 Y158.044 E1.72907
G1 X216.528 Y158.682 E.03323
G1 X206.57 Y168.64 E.73317
G1 X206.628 Y168.625 E.00309
G3 X207.313 Y168.535 I.954 J4.625 E.03602
G1 X216.528 Y159.32 E.67847
G1 X216.528 Y159.959 E.03323
G1 X207.931 Y168.556 E.63296
G1 X208.116 Y168.579 E.00969
G3 X208.473 Y168.652 I-.191 J1.821 E.01899
G1 X216.528 Y160.597 E.59311
G1 X216.528 Y161.235 E.03323
G1 X208.958 Y168.805 E.55736
G3 X209.391 Y169.01 I-.809 J2.266 E.02499
G1 X216.528 Y161.873 E.52549
G1 X216.528 Y162.512 E.03323
G1 X209.784 Y169.256 E.49655
G3 X210.14 Y169.538 I-1.821 J2.659 E.02367
G1 X216.528 Y163.15 E.47035
G1 X216.528 Y163.788 E.03323
G1 X210.46 Y169.857 E.44681
G3 X210.743 Y170.211 I-1.629 J1.595 E.02368
G1 X216.528 Y164.426 E.42591
G1 X216.528 Y165.065 E.03323
G1 X210.99 Y170.603 E.40776
G3 X211.191 Y171.04 I-2.083 J1.222 E.0251
G1 X216.528 Y165.703 E.39297
G1 X216.528 Y166.341 E.03323
G1 X211.346 Y171.524 E.38158
G1 X211.376 Y171.643 E.0064
G3 X211.446 Y172.061 I-2.049 J.56 E.02213
G1 X216.528 Y166.979 E.37417
G1 X216.528 Y167.618 E.03323
G1 X211.463 Y172.682 E.37291
G3 X211.358 Y173.426 I-4.016 J-.188 E.03913
G1 X216.731 Y168.053 E.39554
M106 S153
M106 S255
; WIPE_START
G1 X216.024 Y168.76 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-.582 J-1.069 P1  F60000
G1 X192.203 Y181.731 Z2
G1 Z1.6
G1 E.4 F1800
G1 F3000
M204 S8000
G1 X216.528 Y157.406 E1.79097
G1 X216.528 Y156.767 E.03323
G1 X191.767 Y181.528 E1.82306
G1 X191.129 Y181.528 E.03323
G1 X216.528 Y156.129 E1.87005
G1 X216.528 Y155.491 E.03323
G1 X190.491 Y181.528 E1.91704
G1 X189.853 Y181.528 E.03323
M73 P61 R6
G1 X216.528 Y154.853 E1.96403
G1 X216.528 Y154.214 E.03323
G1 X189.214 Y181.528 E2.01102
G1 X188.576 Y181.528 E.03323
G1 X216.528 Y153.576 E2.05802
G1 X216.528 Y152.938 E.03323
G1 X187.938 Y181.528 E2.10501
G1 X187.3 Y181.528 E.03323
G1 X216.528 Y152.3 E2.152
G1 X216.528 Y151.661 E.03323
G1 X186.661 Y181.528 E2.19899
G1 X186.023 Y181.528 E.03323
G1 X216.528 Y151.023 E2.24598
G1 X216.528 Y150.385 E.03323
G1 X185.385 Y181.528 E2.29298
G1 X184.747 Y181.528 E.03323
G1 X216.528 Y149.747 E2.33997
G1 X216.528 Y149.108 E.03323
G1 X184.108 Y181.528 E2.38696
G1 X183.47 Y181.528 E.03323
G1 X216.528 Y148.47 E2.43395
G1 X216.528 Y147.832 E.03323
G1 X182.832 Y181.528 E2.48094
G1 X182.194 Y181.528 E.03323
M73 P62 R6
G1 X216.528 Y147.194 E2.52794
G1 X216.528 Y146.555 E.03323
G1 X181.555 Y181.528 E2.57493
G1 X180.917 Y181.528 E.03323
G1 X216.528 Y145.917 E2.62192
G1 X216.528 Y145.279 E.03323
G1 X180.279 Y181.528 E2.66891
G1 X179.641 Y181.528 E.03323
G1 X216.528 Y144.641 E2.7159
G1 X216.528 Y144.002 E.03323
G1 X179.002 Y181.528 E2.7629
G1 X178.364 Y181.528 E.03323
G1 X216.528 Y143.364 E2.80989
G1 X216.528 Y142.726 E.03323
G1 X177.726 Y181.528 E2.85688
G1 X177.088 Y181.528 E.03323
G1 X216.528 Y142.088 E2.90387
G1 X216.528 Y141.449 E.03323
G1 X176.449 Y181.528 E2.95087
G1 X175.811 Y181.528 E.03323
M73 P63 R6
G1 X216.528 Y140.811 E2.99786
G1 X216.528 Y140.173 E.03323
G1 X175.173 Y181.528 E3.04485
G1 X174.535 Y181.528 E.03323
G1 X216.528 Y139.535 E3.09184
G1 X216.528 Y138.896 E.03323
G1 X173.896 Y181.528 E3.13883
G1 X173.258 Y181.528 E.03323
G1 X216.315 Y138.472 E3.17009
G1 X215.676 Y138.472 E.03323
G1 X172.62 Y181.528 E3.17009
G1 X171.982 Y181.528 E.03323
G1 X215.038 Y138.472 E3.17009
G1 X214.4 Y138.472 E.03323
G1 X171.343 Y181.528 E3.17009
G1 X170.705 Y181.528 E.03323
M73 P64 R6
G1 X213.762 Y138.472 E3.17009
G1 X213.123 Y138.472 E.03323
G1 X170.067 Y181.528 E3.17009
G1 X169.429 Y181.528 E.03323
G1 X212.485 Y138.472 E3.17009
G1 X211.847 Y138.472 E.03323
G1 X168.79 Y181.528 E3.17009
G1 X168.152 Y181.528 E.03323
M73 P64 R5
G1 X211.209 Y138.472 E3.17009
G1 X210.57 Y138.472 E.03323
G1 X167.514 Y181.528 E3.17009
G1 X166.876 Y181.528 E.03323
G1 X209.932 Y138.472 E3.17009
G1 X209.294 Y138.472 E.03323
G1 X166.237 Y181.528 E3.17009
G1 X165.599 Y181.528 E.03323
M73 P65 R5
G1 X208.656 Y138.472 E3.17009
G1 X208.017 Y138.472 E.03323
G1 X164.961 Y181.528 E3.17009
G1 X164.323 Y181.528 E.03323
G1 X207.379 Y138.472 E3.17009
G1 X206.741 Y138.472 E.03323
G1 X163.684 Y181.528 E3.17009
G1 X163.046 Y181.528 E.03323
G1 X206.103 Y138.472 E3.17009
G1 X205.464 Y138.472 E.03323
G1 X162.408 Y181.528 E3.17009
G1 X161.77 Y181.528 E.03323
G1 X204.826 Y138.472 E3.17009
G1 X204.188 Y138.472 E.03323
G1 X161.131 Y181.528 E3.17009
G1 X160.493 Y181.528 E.03323
M73 P66 R5
G1 X203.55 Y138.472 E3.17009
G1 X202.911 Y138.472 E.03323
G1 X159.855 Y181.528 E3.17009
G1 X159.217 Y181.528 E.03323
G1 X202.273 Y138.472 E3.17009
G1 X201.635 Y138.472 E.03323
G1 X158.578 Y181.528 E3.17009
G1 X157.94 Y181.528 E.03323
G1 X200.997 Y138.472 E3.17009
G1 X200.358 Y138.472 E.03323
G1 X157.302 Y181.528 E3.17009
G1 X156.664 Y181.528 E.03323
G1 X199.72 Y138.472 E3.17009
G1 X199.082 Y138.472 E.03323
G1 X156.025 Y181.528 E3.17009
G1 X155.387 Y181.528 E.03323
G1 X198.444 Y138.472 E3.17009
G1 X197.805 Y138.472 E.03323
M73 P67 R5
G1 X154.749 Y181.528 E3.17009
G1 X154.111 Y181.528 E.03323
G1 X197.167 Y138.472 E3.17009
G1 X196.529 Y138.472 E.03323
G1 X153.472 Y181.528 E3.17009
G1 X152.834 Y181.528 E.03323
G1 X195.891 Y138.472 E3.17009
G1 X195.252 Y138.472 E.03323
G1 X152.196 Y181.528 E3.17009
G1 X151.558 Y181.528 E.03323
G1 X194.614 Y138.472 E3.17009
G1 X193.976 Y138.472 E.03323
G1 X150.919 Y181.528 E3.17009
G1 X150.281 Y181.528 E.03323
G1 X193.338 Y138.472 E3.17009
G1 X192.699 Y138.472 E.03323
M73 P68 R5
G1 X149.643 Y181.528 E3.17009
G1 X149.005 Y181.528 E.03323
G1 X192.061 Y138.472 E3.17009
G1 X191.423 Y138.472 E.03323
G1 X148.366 Y181.528 E3.17009
G1 X147.728 Y181.528 E.03323
G1 X190.785 Y138.472 E3.17009
G1 X190.146 Y138.472 E.03323
G1 X147.09 Y181.528 E3.17009
G1 X146.452 Y181.528 E.03323
G1 X189.508 Y138.472 E3.17009
G1 X188.87 Y138.472 E.03323
G1 X145.813 Y181.528 E3.17009
G1 X145.175 Y181.528 E.03323
G1 X188.232 Y138.472 E3.17009
G1 X187.593 Y138.472 E.03323
M73 P69 R5
G1 X144.537 Y181.528 E3.17009
G1 X143.899 Y181.528 E.03323
G1 X186.955 Y138.472 E3.17009
G1 X186.317 Y138.472 E.03323
G1 X143.26 Y181.528 E3.17009
G1 X142.622 Y181.528 E.03323
G1 X185.679 Y138.472 E3.17009
G1 X185.04 Y138.472 E.03323
G1 X141.984 Y181.528 E3.17009
G1 X141.346 Y181.528 E.03323
G1 X184.402 Y138.472 E3.17009
G1 X183.764 Y138.472 E.03323
G1 X140.707 Y181.528 E3.17009
G1 X140.069 Y181.528 E.03323
G1 X183.126 Y138.472 E3.17009
G1 X182.487 Y138.472 E.03323
M73 P70 R5
G1 X139.431 Y181.528 E3.17009
G1 X138.793 Y181.528 E.03323
G1 X181.849 Y138.472 E3.17009
G1 X181.211 Y138.472 E.03323
G1 X138.154 Y181.528 E3.17009
G1 X137.516 Y181.528 E.03323
M73 P70 R4
G1 X180.573 Y138.472 E3.17009
G1 X179.934 Y138.472 E.03323
G1 X136.878 Y181.528 E3.17009
G1 X136.24 Y181.528 E.03323
G1 X179.296 Y138.472 E3.17009
G1 X178.658 Y138.472 E.03323
G1 X135.601 Y181.528 E3.17009
G1 X134.963 Y181.528 E.03323
G1 X178.02 Y138.472 E3.17009
G1 X177.381 Y138.472 E.03323
M73 P71 R4
G1 X134.325 Y181.528 E3.17009
G1 X133.687 Y181.528 E.03323
G1 X176.743 Y138.472 E3.17009
G1 X176.105 Y138.472 E.03323
G1 X133.472 Y181.105 E3.13892
G1 X133.472 Y180.467 E.03323
G1 X175.467 Y138.472 E3.09193
G1 X174.828 Y138.472 E.03323
G1 X133.472 Y179.828 E3.04494
G1 X133.472 Y179.19 E.03323
G1 X174.19 Y138.472 E2.99795
G1 X173.552 Y138.472 E.03323
G1 X133.472 Y178.552 E2.95095
G1 X133.472 Y177.914 E.03323
G1 X172.914 Y138.472 E2.90396
G1 X172.275 Y138.472 E.03323
G1 X133.472 Y177.275 E2.85697
G1 X133.472 Y176.637 E.03323
M73 P72 R4
G1 X171.637 Y138.472 E2.80998
G1 X170.999 Y138.472 E.03323
G1 X133.472 Y175.999 E2.76299
G1 X133.472 Y175.361 E.03323
G1 X170.361 Y138.472 E2.71599
G1 X169.722 Y138.472 E.03323
G1 X133.472 Y174.722 E2.669
G1 X133.472 Y174.084 E.03323
G1 X169.084 Y138.472 E2.62201
G1 X168.446 Y138.472 E.03323
G1 X133.472 Y173.446 E2.57502
G1 X133.472 Y172.808 E.03323
G1 X167.808 Y138.472 E2.52803
G1 X167.169 Y138.472 E.03323
G1 X133.472 Y172.169 E2.48103
G1 X133.472 Y171.531 E.03323
G1 X166.531 Y138.472 E2.43404
G1 X165.893 Y138.472 E.03323
M73 P73 R4
G1 X133.472 Y170.893 E2.38705
G1 X133.472 Y170.255 E.03323
G1 X165.255 Y138.472 E2.34006
G1 X164.616 Y138.472 E.03323
G1 X133.472 Y169.616 E2.29307
G1 X133.472 Y168.978 E.03323
G1 X163.978 Y138.472 E2.24607
G1 X163.34 Y138.472 E.03323
G1 X133.472 Y168.34 E2.19908
G1 X133.472 Y167.702 E.03323
G1 X162.702 Y138.472 E2.15209
G1 X162.063 Y138.472 E.03323
G1 X133.472 Y167.063 E2.1051
G1 X133.472 Y166.425 E.03323
G1 X161.425 Y138.472 E2.05811
G1 X160.787 Y138.472 E.03323
G1 X133.472 Y165.787 E2.01111
G1 X133.472 Y165.149 E.03323
G1 X160.149 Y138.472 E1.96412
G1 X159.51 Y138.472 E.03323
G1 X133.472 Y164.51 E1.91713
G1 X133.472 Y163.872 E.03323
G1 X158.872 Y138.472 E1.87014
G1 X158.234 Y138.472 E.03323
M73 P74 R4
G1 X133.472 Y163.234 E1.82315
G1 X133.472 Y162.596 E.03323
G1 X157.596 Y138.472 E1.77615
G1 X156.957 Y138.472 E.03323
G1 X133.472 Y161.957 E1.72916
G1 X133.472 Y161.319 E.03323
G1 X143.431 Y151.36 E.73329
G3 X142.688 Y151.465 I-1.023 J-4.557 E.03912
G1 X133.472 Y160.681 E.67857
G1 X133.472 Y160.043 E.03323
G1 X142.07 Y151.445 E.63304
G1 X142.033 Y151.44 E.00193
G3 X141.528 Y151.348 I.209 J-2.569 E.02676
G1 X133.472 Y159.404 E.59318
G1 X133.472 Y158.766 E.03323
G1 X141.043 Y151.195 E.55742
G1 X140.78 Y151.077 E.015
G3 X140.61 Y150.99 I.349 J-.896 E.00997
G1 X133.472 Y158.128 E.52554
G1 X133.472 Y157.49 E.03323
G1 X140.217 Y150.745 E.4966
G1 X140.15 Y150.697 E.00428
G3 X139.861 Y150.462 I1.069 J-1.614 E.0194
G1 X133.472 Y156.851 E.4704
G1 X133.472 Y156.213 E.03323
G1 X139.541 Y150.144 E.44685
G3 X139.257 Y149.79 I1.63 J-1.597 E.02368
G1 X133.472 Y155.575 E.42595
G1 X133.472 Y154.937 E.03323
G1 X139.01 Y149.398 E.40779
G3 X138.809 Y148.961 I2.082 J-1.221 E.0251
G1 X133.472 Y154.298 E.393
G1 X133.472 Y153.66 E.03323
G1 X138.655 Y148.477 E.3816
G3 X138.554 Y147.94 I2.635 J-.772 E.02852
G1 X133.472 Y153.022 E.37418
G1 X133.472 Y152.384 E.03323
G1 X138.537 Y147.319 E.3729
G3 X138.645 Y146.573 I3.58 J.137 E.03933
G1 X133.472 Y151.745 E.38085
G1 X133.472 Y151.107 E.03323
G1 X146.107 Y138.472 E.9303
G1 X146.745 Y138.472 E.03323
G1 X141.58 Y143.637 E.38032
G1 X141.607 Y143.63 E.00148
G3 X142.321 Y143.535 I1.165 J6.033 E.03748
G1 X147.384 Y138.472 E.37277
G1 X148.022 Y138.472 E.03323
G1 X142.937 Y143.556 E.37435
G1 X142.993 Y143.563 E.00293
G3 X143.478 Y143.654 I-.209 J2.467 E.02572
G1 X148.66 Y138.472 E.38153
G1 X149.298 Y138.472 E.03323
G1 X143.963 Y143.807 E.39284
G3 X144.395 Y144.013 I-.81 J2.262 E.02498
G1 X149.937 Y138.472 E.40798
G1 X150.575 Y138.472 E.03323
G1 X144.788 Y144.259 E.42606
G3 X145.144 Y144.541 I-1.233 J1.915 E.02369
G1 X151.213 Y138.472 E.44688
G1 X151.851 Y138.472 E.03323
G1 X145.463 Y144.86 E.47036
G3 X145.746 Y145.215 I-1.629 J1.592 E.02368
G1 X152.49 Y138.472 E.49648
G1 X153.128 Y138.472 E.03323
G1 X145.992 Y145.607 E.52538
G3 X146.193 Y146.045 I-2.167 J1.257 E.02511
G1 X153.766 Y138.472 E.55761
G1 X154.404 Y138.472 E.03323
G1 X146.347 Y146.529 E.59324
G3 X146.447 Y147.067 I-2.635 J.769 E.02854
G1 X155.043 Y138.472 E.63286
G1 X155.681 Y138.472 E.03323
G1 X146.463 Y147.69 E.67868
G3 X146.353 Y148.438 I-3.584 J-.145 E.03946
G1 X156.522 Y138.269 E.7487
M106 S153
M106 S255
M204 S10000
G1 X134.183 Y138.269 F60000
M73 P75 R4
G1 F3000
M204 S8000
G1 X133.472 Y138.98 E.05236
G1 X133.472 Y139.619 E.03323
G1 X134.619 Y138.472 E.08444
G1 X135.257 Y138.472 E.03323
G1 X133.472 Y140.257 E.13143
G1 X133.472 Y140.895 E.03323
G1 X135.895 Y138.472 E.17843
G1 X136.533 Y138.472 E.03323
G1 X133.472 Y141.533 E.22542
G1 X133.472 Y142.172 E.03323
G1 X137.172 Y138.472 E.27241
G1 X137.81 Y138.472 E.03323
G1 X133.472 Y142.81 E.3194
G1 X133.472 Y143.448 E.03323
G1 X138.448 Y138.472 E.36639
G1 X139.086 Y138.472 E.03323
G1 X133.472 Y144.086 E.41339
G1 X133.472 Y144.725 E.03323
G1 X139.725 Y138.472 E.46038
G1 X140.363 Y138.472 E.03323
G1 X133.472 Y145.363 E.50737
G1 X133.472 Y146.001 E.03323
G1 X141.001 Y138.472 E.55436
G1 X141.639 Y138.472 E.03323
G1 X133.472 Y146.639 E.60135
G1 X133.472 Y147.278 E.03323
G1 X142.278 Y138.472 E.64835
G1 X142.916 Y138.472 E.03323
G1 X133.472 Y147.916 E.69534
G1 X133.472 Y148.554 E.03323
G1 X143.554 Y138.472 E.74233
G1 X144.192 Y138.472 E.03323
G1 X133.472 Y149.192 E.78932
G1 X133.472 Y149.831 E.03323
G1 X144.831 Y138.472 E.83631
G1 X145.469 Y138.472 E.03323
G1 X133.269 Y150.671 E.89822
M106 S153
; WIPE_START
G1 X133.976 Y149.964 E-.38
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
    

    

    
        M9711 M0 E0 U175 V250 Z2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 9/12
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
M106 S183.6
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X210.186 Y170.107 F60000
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X210.476 Y170.471 E.0156
G3 X207.41 Y168.899 I-2.976 J2.028 E.63795
G1 X207.59 Y168.899 E.00602
G3 X210.14 Y170.05 I-.09 J3.601 E.09631
G1 X210.149 Y170.06 E.00044
; COOLING_NODE: 0
M204 S250
G1 X209.88 Y170.351 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X210.152 Y170.692 E.01354
G3 X207.42 Y169.291 I-2.652 J1.808 E.5266
G1 X207.58 Y169.291 E.00497
G3 X209.842 Y170.305 I-.08 J3.209 E.079
; COOLING_NODE: 0
; WIPE_START
M204 S8000
G1 X210.152 Y170.692 E-.18851
G1 X210.319 Y170.965 E-.12163
G1 X210.399 Y171.131 E-.06986
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I.44 J-1.135 P1  F60000
G1 X141.001 Y144.225 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X141.019 Y144.216 E.00066
G3 X142.41 Y143.899 I1.481 J3.283 E.04815
G1 X142.59 Y143.899 E.00602
G3 X140.699 Y144.38 I-.09 J3.601 E.69213
G1 X140.948 Y144.253 E.00936
; COOLING_NODE: 1
M204 S250
G1 X141.18 Y144.574 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X141.478 Y144.457 E.00993
G3 X142.42 Y144.291 I1.022 J3.042 E.02981
G1 X142.58 Y144.291 E.00497
G3 X141.126 Y144.599 I-.08 J3.209 E.5794
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X141.478 Y144.457 E-.14426
G1 X141.786 Y144.37 E-.12156
G1 X142.081 Y144.318 E-.11418
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I-.546 J1.087 P1  F60000
G1 X216.898 Y181.898 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X133.102 Y181.898 E2.80803
G1 X133.102 Y138.102 E1.46761
G1 X216.898 Y138.102 E2.80803
G1 X216.898 Y181.838 E1.4656
; COOLING_NODE: 2
M204 S250
G1 X217.29 Y182.29 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
; WIPE_START
M204 S8000
G1 X216.29 Y182.231 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I1.213 J.101 P1  F60000
G1 X216.734 Y176.918 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42027
G1 F15000
M204 S8000
G1 X211.297 Y171.48 E.23887
G3 X211.418 Y172.135 I-4.779 J1.221 E.02069
G1 X216.565 Y177.282 E.2261
G1 X216.565 Y177.816 E.01658
G1 X211.427 Y172.678 E.22569
G3 X211.376 Y173.16 I-2.438 J-.015 E.0151
G1 X216.565 Y178.349 E.22794
G1 X216.565 Y178.883 E.01658
G1 X211.277 Y173.596 E.23226
G3 X211.14 Y173.992 I-2.053 J-.489 E.01305
G1 X216.565 Y179.416 E.23829
G1 X216.565 Y179.95 E.01658
G1 X210.97 Y174.355 E.24579
G3 X210.769 Y174.689 I-1.765 J-.833 E.0121
G1 X216.565 Y180.484 E.25458
G1 X216.565 Y181.017 E.01658
G1 X210.542 Y174.995 E.26458
G3 X210.288 Y175.275 I-1.524 J-1.126 E.01176
G1 X216.565 Y181.565 E.27602
G1 X216.045 Y181.565 E.01615
G1 X210.009 Y175.529 E.26515
G3 X209.704 Y175.757 I-1.296 J-1.414 E.01186
G1 X215.511 Y181.565 E.25512
G1 X214.977 Y181.565 E.01658
G1 X209.366 Y175.954 E.2465
G3 X209.009 Y176.131 I-.884 J-1.333 E.0124
G1 X214.444 Y181.565 E.23872
G1 X213.91 Y181.565 E.01658
G1 X208.615 Y176.27 E.2326
G3 X208.183 Y176.371 I-.723 J-2.11 E.01382
G1 X213.376 Y181.565 E.22815
G1 X212.843 Y181.565 E.01658
G1 X207.705 Y176.427 E.22571
G3 X207.164 Y176.42 I-.204 J-5.126 E.0168
G1 X212.309 Y181.565 E.22602
G1 X211.775 Y181.565 E.01658
G1 X206.519 Y176.308 E.23091
G3 X205.646 Y175.969 I.606 J-2.85 E.02924
G1 X211.242 Y181.565 E.24584
G1 X210.708 Y181.565 E.01658
G1 X167.579 Y138.435 E1.89466
G1 X168.112 Y138.435 E.01658
G1 X204.028 Y174.351 E1.57778
G3 X203.694 Y173.483 I3.675 J-1.915 E.02897
M73 P76 R4
G1 X168.646 Y138.435 E1.53964
G1 X169.18 Y138.435 E.01658
G1 X203.581 Y172.836 E1.51123
G3 X203.574 Y172.296 I2.696 J-.303 E.01681
G1 X169.713 Y138.435 E1.4875
G1 X170.247 Y138.435 E.01658
G1 X203.628 Y171.816 E1.4664
G3 X203.728 Y171.383 I2.217 J.285 E.01384
G1 X170.781 Y138.435 E1.44737
G1 X171.314 Y138.435 E.01658
G1 X203.867 Y170.988 E1.43003
G3 X204.039 Y170.626 I1.89 J.678 E.01246
G1 X171.848 Y138.435 E1.41415
G1 X172.382 Y138.435 E.01658
G1 X204.241 Y170.295 E1.39957
G3 X204.47 Y169.99 I1.643 J.997 E.01186
G1 X172.915 Y138.435 E1.38619
G1 X173.449 Y138.435 E.01658
G1 X204.724 Y169.711 E1.37393
G1 X205.013 Y169.465 E.01176
G1 X173.983 Y138.435 E1.36314
G1 X174.516 Y138.435 E.01658
G1 X205.313 Y169.233 E1.35291
G3 X205.647 Y169.032 I1.165 J1.564 E.0121
G1 X175.05 Y138.435 E1.34412
G1 X175.584 Y138.435 E.01658
G1 X206.01 Y168.862 E1.33663
G3 X206.406 Y168.724 I.887 J1.912 E.01304
G1 X176.117 Y138.435 E1.33058
G1 X176.651 Y138.435 E.01658
M73 P76 R3
G1 X206.84 Y168.625 E1.32621
G3 X207.321 Y168.571 I.506 J2.373 E.01504
G1 X177.184 Y138.435 E1.32387
G1 X177.718 Y138.435 E.01658
G1 X207.867 Y168.584 E1.32443
G3 X208.516 Y168.7 I-.253 J3.301 E.02052
G1 X178.252 Y138.435 E1.32951
G1 X178.785 Y138.435 E.01658
G1 X216.565 Y176.215 E1.65963
G1 X216.565 Y175.681 E.01658
G1 X179.319 Y138.435 E1.63619
G1 X179.853 Y138.435 E.01658
G1 X216.565 Y175.147 E1.61275
G1 X216.565 Y174.614 E.01658
G1 X180.386 Y138.435 E1.5893
G1 X180.92 Y138.435 E.01658
G1 X216.565 Y174.08 E1.56586
G1 X216.565 Y173.546 E.01658
G1 X181.454 Y138.435 E1.54242
G1 X181.987 Y138.435 E.01658
G1 X216.565 Y173.013 E1.51897
G1 X216.565 Y172.479 E.01658
G1 X182.521 Y138.435 E1.49553
G1 X183.055 Y138.435 E.01658
G1 X216.565 Y171.945 E1.47209
G1 X216.565 Y171.412 E.01658
G1 X183.588 Y138.435 E1.44864
G1 X184.122 Y138.435 E.01658
G1 X216.565 Y170.878 E1.4252
G1 X216.565 Y170.344 E.01658
G1 X184.656 Y138.435 E1.40176
G1 X185.189 Y138.435 E.01658
G1 X216.565 Y169.811 E1.37831
G1 X216.565 Y169.277 E.01658
G1 X185.723 Y138.435 E1.35487
G1 X186.257 Y138.435 E.01658
G1 X216.565 Y168.743 E1.33143
G1 X216.565 Y168.21 E.01658
G1 X186.79 Y138.435 E1.30798
G1 X187.324 Y138.435 E.01658
G1 X216.565 Y167.676 E1.28454
G1 X216.565 Y167.142 E.01658
G1 X187.858 Y138.435 E1.2611
G1 X188.391 Y138.435 E.01658
G1 X216.565 Y166.609 E1.23765
G1 X216.565 Y166.075 E.01658
G1 X188.925 Y138.435 E1.21421
G1 X189.459 Y138.435 E.01658
G1 X216.565 Y165.541 E1.19077
G1 X216.565 Y165.008 E.01658
G1 X189.992 Y138.435 E1.16732
G1 X190.526 Y138.435 E.01658
G1 X216.565 Y164.474 E1.14388
G1 X216.565 Y163.941 E.01658
G1 X191.059 Y138.435 E1.12044
G1 X191.593 Y138.435 E.01658
G1 X216.565 Y163.407 E1.09699
G1 X216.565 Y162.873 E.01658
G1 X192.127 Y138.435 E1.07355
G1 X192.66 Y138.435 E.01658
G1 X216.565 Y162.34 E1.05011
G1 X216.565 Y161.806 E.01658
M73 P77 R3
G1 X193.194 Y138.435 E1.02666
G1 X193.728 Y138.435 E.01658
G1 X216.565 Y161.272 E1.00322
G1 X216.565 Y160.739 E.01658
G1 X194.261 Y138.435 E.97978
G1 X194.795 Y138.435 E.01658
G1 X216.565 Y160.205 E.95633
G1 X216.565 Y159.671 E.01658
G1 X195.329 Y138.435 E.93289
G1 X195.862 Y138.435 E.01658
G1 X216.565 Y159.138 E.90945
G1 X216.565 Y158.604 E.01658
G1 X196.396 Y138.435 E.886
G1 X196.93 Y138.435 E.01658
G1 X216.565 Y158.07 E.86256
G1 X216.565 Y157.537 E.01658
G1 X197.463 Y138.435 E.83912
G1 X197.997 Y138.435 E.01658
G1 X216.565 Y157.003 E.81567
G1 X216.565 Y156.469 E.01658
G1 X198.531 Y138.435 E.79223
G1 X199.064 Y138.435 E.01658
G1 X216.565 Y155.936 E.76879
G1 X216.565 Y155.402 E.01658
G1 X199.598 Y138.435 E.74534
G1 X200.132 Y138.435 E.01658
G1 X216.565 Y154.868 E.7219
G1 X216.565 Y154.335 E.01658
G1 X200.665 Y138.435 E.69846
G1 X201.199 Y138.435 E.01658
G1 X216.565 Y153.801 E.67501
G1 X216.565 Y153.267 E.01658
G1 X201.733 Y138.435 E.65157
G1 X202.266 Y138.435 E.01658
G1 X216.565 Y152.734 E.62813
G1 X216.565 Y152.2 E.01658
G1 X202.8 Y138.435 E.60469
G1 X203.333 Y138.435 E.01658
G1 X216.565 Y151.666 E.58124
G1 X216.565 Y151.133 E.01658
G1 X203.867 Y138.435 E.5578
G1 X204.401 Y138.435 E.01658
G1 X216.565 Y150.599 E.53436
G1 X216.565 Y150.066 E.01658
G1 X204.934 Y138.435 E.51091
G1 X205.468 Y138.435 E.01658
G1 X216.565 Y149.532 E.48747
G1 X216.565 Y148.998 E.01658
G1 X206.002 Y138.435 E.46403
G1 X206.535 Y138.435 E.01658
G1 X216.565 Y148.465 E.44058
G1 X216.565 Y147.931 E.01658
G1 X207.069 Y138.435 E.41714
G1 X207.603 Y138.435 E.01658
G1 X216.565 Y147.397 E.3937
G1 X216.565 Y146.864 E.01658
G1 X208.136 Y138.435 E.37025
G1 X208.67 Y138.435 E.01658
G1 X216.565 Y146.33 E.34681
G1 X216.565 Y145.796 E.01658
G1 X209.204 Y138.435 E.32337
G1 X209.737 Y138.435 E.01658
G1 X216.565 Y145.263 E.29992
G1 X216.565 Y144.729 E.01658
G1 X210.271 Y138.435 E.27648
G1 X210.805 Y138.435 E.01658
G1 X216.565 Y144.195 E.25304
G1 X216.565 Y143.662 E.01658
G1 X211.338 Y138.435 E.22959
G1 X211.872 Y138.435 E.01658
G1 X216.565 Y143.128 E.20615
G1 X216.565 Y142.594 E.01658
G1 X212.406 Y138.435 E.18271
G1 X212.939 Y138.435 E.01658
G1 X216.565 Y142.061 E.15926
G1 X216.565 Y141.527 E.01658
G1 X213.473 Y138.435 E.13582
G1 X214.007 Y138.435 E.01658
G1 X216.565 Y140.993 E.11238
G1 X216.565 Y140.46 E.01658
G1 X214.54 Y138.435 E.08893
G1 X215.074 Y138.435 E.01658
G1 X216.565 Y139.926 E.06549
G1 X216.565 Y139.392 E.01658
G1 X215.608 Y138.435 E.04205
G1 X216.141 Y138.435 E.01658
G1 X216.734 Y139.028 E.02606
M204 S10000
G1 X210.344 Y181.734 F60000
G1 F15000
M204 S8000
G1 X167.045 Y138.435 E1.90212
G1 X166.511 Y138.435 E.01658
G1 X209.641 Y181.565 E1.89466
G1 X209.107 Y181.565 E.01658
G1 X165.978 Y138.435 E1.89466
G1 X165.444 Y138.435 E.01658
G1 X208.573 Y181.565 E1.89466
G1 X208.04 Y181.565 E.01658
G1 X164.91 Y138.435 E1.89466
G1 X164.377 Y138.435 E.01658
G1 X207.506 Y181.565 E1.89466
G1 X206.972 Y181.565 E.01658
G1 X163.843 Y138.435 E1.89466
G1 X163.309 Y138.435 E.01658
G1 X206.439 Y181.565 E1.89466
G1 X205.905 Y181.565 E.01658
G1 X162.776 Y138.435 E1.89466
G1 X162.242 Y138.435 E.01658
G1 X205.372 Y181.565 E1.89466
G1 X204.838 Y181.565 E.01658
G1 X161.709 Y138.435 E1.89466
G1 X161.175 Y138.435 E.01658
G1 X204.304 Y181.565 E1.89466
G1 X203.771 Y181.565 E.01658
G1 X160.641 Y138.435 E1.89466
G1 X160.108 Y138.435 E.01658
G1 X203.237 Y181.565 E1.89466
G1 X202.703 Y181.565 E.01658
G1 X159.574 Y138.435 E1.89466
G1 X159.04 Y138.435 E.01658
G1 X202.17 Y181.565 E1.89466
G1 X201.636 Y181.565 E.01658
G1 X158.507 Y138.435 E1.89466
G1 X157.973 Y138.435 E.01658
G1 X201.102 Y181.565 E1.89466
G1 X200.569 Y181.565 E.01658
M73 P78 R3
G1 X157.439 Y138.435 E1.89466
G1 X156.906 Y138.435 E.01658
G1 X200.035 Y181.565 E1.89466
G1 X199.501 Y181.565 E.01658
G1 X156.372 Y138.435 E1.89466
G1 X155.838 Y138.435 E.01658
G1 X198.968 Y181.565 E1.89466
G1 X198.434 Y181.565 E.01658
G1 X155.305 Y138.435 E1.89466
G1 X154.771 Y138.435 E.01658
G1 X197.9 Y181.565 E1.89466
G1 X197.367 Y181.565 E.01658
G1 X154.237 Y138.435 E1.89466
G1 X153.704 Y138.435 E.01658
G1 X196.833 Y181.565 E1.89466
G1 X196.299 Y181.565 E.01658
G1 X153.17 Y138.435 E1.89466
G1 X152.636 Y138.435 E.01658
G1 X195.766 Y181.565 E1.89466
G1 X195.232 Y181.565 E.01658
G1 X152.103 Y138.435 E1.89466
G1 X151.569 Y138.435 E.01658
G1 X194.698 Y181.565 E1.89466
G1 X194.165 Y181.565 E.01658
G1 X151.035 Y138.435 E1.89466
G1 X150.502 Y138.435 E.01658
G1 X193.631 Y181.565 E1.89466
G1 X193.098 Y181.565 E.01658
G1 X149.968 Y138.435 E1.89466
G1 X149.434 Y138.435 E.01658
G1 X192.564 Y181.565 E1.89466
G1 X192.03 Y181.565 E.01658
G1 X148.901 Y138.435 E1.89466
G1 X148.367 Y138.435 E.01658
G1 X191.497 Y181.565 E1.89466
G1 X190.963 Y181.565 E.01658
G1 X147.834 Y138.435 E1.89466
G1 X147.3 Y138.435 E.01658
G1 X190.429 Y181.565 E1.89466
G1 X189.896 Y181.565 E.01658
G1 X146.766 Y138.435 E1.89466
G1 X146.233 Y138.435 E.01658
G1 X189.362 Y181.565 E1.89466
G1 X188.828 Y181.565 E.01658
G1 X145.699 Y138.435 E1.89466
G1 X145.165 Y138.435 E.01658
G1 X188.295 Y181.565 E1.89466
G1 X187.761 Y181.565 E.01658
G1 X144.632 Y138.435 E1.89466
G1 X144.098 Y138.435 E.01658
G1 X187.227 Y181.565 E1.89466
G1 X186.694 Y181.565 E.01658
G1 X143.564 Y138.435 E1.89466
G1 X143.031 Y138.435 E.01658
G1 X186.16 Y181.565 E1.89466
G1 X185.626 Y181.565 E.01658
G1 X142.497 Y138.435 E1.89466
G1 X141.963 Y138.435 E.01658
G1 X185.093 Y181.565 E1.89466
G1 X184.559 Y181.565 E.01658
G1 X141.43 Y138.435 E1.89466
G1 X140.896 Y138.435 E.01658
G1 X184.025 Y181.565 E1.89466
G1 X183.492 Y181.565 E.01658
G1 X140.362 Y138.435 E1.89466
G1 X139.829 Y138.435 E.01658
G1 X182.958 Y181.565 E1.89466
G1 X182.424 Y181.565 E.01658
G1 X139.295 Y138.435 E1.89466
G1 X138.761 Y138.435 E.01658
G1 X181.891 Y181.565 E1.89466
G1 X181.357 Y181.565 E.01658
M73 P79 R3
G1 X146.305 Y146.513 E1.53983
G3 X146.419 Y147.16 I-4.376 J1.104 E.02044
G1 X180.823 Y181.565 E1.51138
G1 X180.29 Y181.565 E.01658
G1 X146.426 Y147.701 E1.48763
G3 X146.373 Y148.181 I-2.427 J-.025 E.01504
G1 X179.756 Y181.565 E1.46653
G1 X179.223 Y181.565 E.01658
G1 X146.273 Y148.615 E1.44748
G3 X146.134 Y149.01 I-2.043 J-.496 E.01302
G1 X178.689 Y181.565 E1.43013
G1 X178.155 Y181.565 E.01658
G1 X145.962 Y149.371 E1.41424
G3 X145.76 Y149.703 I-1.756 J-.838 E.01209
G1 X177.622 Y181.565 E1.39965
G1 X177.088 Y181.565 E.01658
G1 X145.532 Y150.008 E1.38626
G3 X145.277 Y150.288 I-9.523 J-8.414 E.01173
G1 X176.554 Y181.565 E1.37399
G1 X176.021 Y181.565 E.01658
G1 X144.989 Y150.533 E1.3632
G3 X144.688 Y150.766 I-1.023 J-1.01 E.01185
G1 X175.487 Y181.565 E1.35297
G1 X174.953 Y181.565 E.01658
G1 X144.355 Y150.966 E1.34417
G3 X143.992 Y151.137 I-1.034 J-1.727 E.01248
G1 X174.42 Y181.565 E1.33667
G1 X173.886 Y181.565 E.01658
G1 X143.596 Y151.275 E1.33061
G3 X143.163 Y151.375 I-.714 J-2.116 E.01385
G1 X173.352 Y181.565 E1.32623
G1 X172.819 Y181.565 E.01658
G1 X142.682 Y151.428 E1.32388
G3 X142.137 Y151.416 I-.165 J-4.857 E.01697
G1 X172.285 Y181.565 E1.32441
G1 X171.751 Y181.565 E.01658
G1 X141.227 Y151.04 E1.34093
; WIPE_START
G1 X141.934 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I1.186 J.275 P1  F60000
G1 X143.742 Y143.949 Z2.2
G1 Z1.8
G1 E.4 F1800
G1 F15000
M204 S8000
G1 X138.228 Y138.435 E.24222
G1 X137.694 Y138.435 E.01658
G1 X142.84 Y143.581 E.22604
G2 X142.298 Y143.573 I-.343 J5.065 E.01683
G1 X137.16 Y138.435 E.2257
G1 X136.627 Y138.435 E.01658
G1 X141.82 Y143.628 E.22812
G2 X141.387 Y143.729 I.289 J2.212 E.01382
G1 X136.093 Y138.435 E.23257
G1 X135.56 Y138.435 E.01658
G1 X140.993 Y143.869 E.23868
G2 X140.631 Y144.041 I.679 J1.893 E.01246
G1 X135.026 Y138.435 E.24624
G1 X134.492 Y138.435 E.01658
G1 X140.299 Y144.242 E.25508
G2 X139.994 Y144.471 I.988 J1.635 E.01186
G1 X133.959 Y138.435 E.26513
G1 X133.435 Y138.435 E.01625
G1 X139.715 Y144.725 E.27608
G2 X139.465 Y145.009 I1.015 J1.143 E.01178
G1 X133.435 Y138.979 E.2649
G1 X133.435 Y139.513 E.01658
G1 X139.232 Y145.309 E.25463
G2 X139.031 Y145.643 I1.56 J1.165 E.0121
G1 X133.435 Y140.047 E.24583
G1 X133.435 Y140.58 E.01658
G1 X138.861 Y146.006 E.23833
G2 X138.723 Y146.402 I1.908 J.884 E.01305
G1 X133.435 Y141.114 E.23229
G1 X133.435 Y141.648 E.01658
G1 X138.625 Y146.837 E.22796
G2 X138.573 Y147.319 I2.383 J.498 E.01509
G1 X133.435 Y142.181 E.2257
G1 X133.435 Y142.715 E.01658
G1 X138.582 Y147.862 E.2261
G2 X138.702 Y148.515 I4.836 J-.55 E.02066
G1 X133.435 Y143.249 E.23137
G1 X133.435 Y143.782 E.01658
G1 X171.218 Y181.565 E1.65977
G1 X170.684 Y181.565 E.01658
G1 X133.435 Y144.316 E1.63633
G1 X133.435 Y144.85 E.01658
G1 X170.15 Y181.565 E1.61288
G1 X169.617 Y181.565 E.01658
G1 X133.435 Y145.383 E1.58944
G1 X133.435 Y145.917 E.01658
G1 X169.083 Y181.565 E1.566
G1 X168.549 Y181.565 E.01658
G1 X133.435 Y146.451 E1.54256
G1 X133.435 Y146.984 E.01658
G1 X168.016 Y181.565 E1.51911
G1 X167.482 Y181.565 E.01658
G1 X133.435 Y147.518 E1.49567
G1 X133.435 Y148.051 E.01658
G1 X166.948 Y181.565 E1.47223
G1 X166.415 Y181.565 E.01658
G1 X133.435 Y148.585 E1.44878
G1 X133.435 Y149.119 E.01658
G1 X165.881 Y181.565 E1.42534
G1 X165.348 Y181.565 E.01658
G1 X133.435 Y149.652 E1.4019
G1 X133.435 Y150.186 E.01658
G1 X164.814 Y181.565 E1.37845
G1 X164.28 Y181.565 E.01658
G1 X133.435 Y150.72 E1.35501
G1 X133.435 Y151.253 E.01658
G1 X163.747 Y181.565 E1.33157
G1 X163.213 Y181.565 E.01658
G1 X133.435 Y151.787 E1.30812
G1 X133.435 Y152.321 E.01658
G1 X162.679 Y181.565 E1.28468
G1 X162.146 Y181.565 E.01658
G1 X133.435 Y152.854 E1.26124
G1 X133.435 Y153.388 E.01658
M73 P80 R3
G1 X161.612 Y181.565 E1.23779
G1 X161.078 Y181.565 E.01658
G1 X133.435 Y153.922 E1.21435
G1 X133.435 Y154.455 E.01658
G1 X160.545 Y181.565 E1.19091
G1 X160.011 Y181.565 E.01658
G1 X133.435 Y154.989 E1.16746
G1 X133.435 Y155.523 E.01658
G1 X159.477 Y181.565 E1.14402
G1 X158.944 Y181.565 E.01658
G1 X133.435 Y156.056 E1.12058
G1 X133.435 Y156.59 E.01658
G1 X158.41 Y181.565 E1.09713
G1 X157.876 Y181.565 E.01658
G1 X133.435 Y157.124 E1.07369
G1 X133.435 Y157.657 E.01658
G1 X157.343 Y181.565 E1.05025
G1 X156.809 Y181.565 E.01658
G1 X133.435 Y158.191 E1.0268
G1 X133.435 Y158.725 E.01658
G1 X156.275 Y181.565 E1.00336
G1 X155.742 Y181.565 E.01658
G1 X133.435 Y159.258 E.97992
G1 X133.435 Y159.792 E.01658
G1 X155.208 Y181.565 E.95647
G1 X154.674 Y181.565 E.01658
G1 X133.435 Y160.326 E.93303
G1 X133.435 Y160.859 E.01658
G1 X154.141 Y181.565 E.90959
G1 X153.607 Y181.565 E.01658
G1 X133.435 Y161.393 E.88614
G1 X133.435 Y161.926 E.01658
G1 X153.073 Y181.565 E.8627
G1 X152.54 Y181.565 E.01658
G1 X133.435 Y162.46 E.83926
G1 X133.435 Y162.994 E.01658
G1 X152.006 Y181.565 E.81581
G1 X151.473 Y181.565 E.01658
G1 X133.435 Y163.527 E.79237
G1 X133.435 Y164.061 E.01658
G1 X150.939 Y181.565 E.76893
G1 X150.405 Y181.565 E.01658
G1 X133.435 Y164.595 E.74548
G1 X133.435 Y165.128 E.01658
G1 X149.872 Y181.565 E.72204
G1 X149.338 Y181.565 E.01658
G1 X133.435 Y165.662 E.6986
G1 X133.435 Y166.196 E.01658
G1 X148.804 Y181.565 E.67515
G1 X148.271 Y181.565 E.01658
G1 X133.435 Y166.729 E.65171
G1 X133.435 Y167.263 E.01658
G1 X147.737 Y181.565 E.62827
G1 X147.203 Y181.565 E.01658
G1 X133.435 Y167.797 E.60482
G1 X133.435 Y168.33 E.01658
G1 X146.67 Y181.565 E.58138
G1 X146.136 Y181.565 E.01658
G1 X133.435 Y168.864 E.55794
G1 X133.435 Y169.398 E.01658
G1 X145.602 Y181.565 E.5345
G1 X145.069 Y181.565 E.01658
G1 X133.435 Y169.931 E.51105
G1 X133.435 Y170.465 E.01658
G1 X144.535 Y181.565 E.48761
G1 X144.001 Y181.565 E.01658
G1 X133.435 Y170.999 E.46417
G1 X133.435 Y171.532 E.01658
G1 X143.468 Y181.565 E.44072
G1 X142.934 Y181.565 E.01658
G1 X133.435 Y172.066 E.41728
G1 X133.435 Y172.6 E.01658
G1 X142.4 Y181.565 E.39384
G1 X141.867 Y181.565 E.01658
G1 X133.435 Y173.133 E.37039
G1 X133.435 Y173.667 E.01658
G1 X141.333 Y181.565 E.34695
G1 X140.799 Y181.565 E.01658
G1 X133.435 Y174.201 E.32351
G1 X133.435 Y174.734 E.01658
G1 X140.266 Y181.565 E.30006
G1 X139.732 Y181.565 E.01658
G1 X133.435 Y175.268 E.27662
G1 X133.435 Y175.801 E.01658
G1 X139.199 Y181.565 E.25318
G1 X138.665 Y181.565 E.01658
G1 X133.435 Y176.335 E.22973
G1 X133.435 Y176.869 E.01658
G1 X138.131 Y181.565 E.20629
G1 X137.598 Y181.565 E.01658
G1 X133.435 Y177.402 E.18285
G1 X133.435 Y177.936 E.01658
G1 X137.064 Y181.565 E.1594
G1 X136.53 Y181.565 E.01658
G1 X133.435 Y178.47 E.13596
G1 X133.435 Y179.003 E.01658
G1 X135.997 Y181.565 E.11252
G1 X135.463 Y181.565 E.01658
G1 X133.435 Y179.537 E.08907
G1 X133.435 Y180.071 E.01658
G1 X134.929 Y181.565 E.06563
G1 X134.396 Y181.565 E.01658
G1 X133.435 Y180.604 E.04219
G1 X133.435 Y181.138 E.01658
G1 X134.032 Y181.734 E.0262
; WIPE_START
G1 X133.435 Y181.138 E-.32048
G1 X133.435 Y180.981 E-.05953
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
    

    

    
        M9711 M0 E0 U175 V250 Z2.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 10/12
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X210.187 Y170.108 F60000
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X210.476 Y170.471 E.01553
G3 X207.41 Y168.899 I-2.976 J2.029 E.63796
G1 X207.59 Y168.899 E.00602
G3 X210.141 Y170.05 I-.09 J3.601 E.09632
G1 X210.15 Y170.062 E.00049
; COOLING_NODE: 0
M204 S250
G1 X209.882 Y170.351 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X210.059 Y170.562 E.00852
G3 X207.42 Y169.291 I-2.559 J1.938 E.53158
G1 X207.58 Y169.291 E.00497
G3 X209.843 Y170.306 I-.08 J3.209 E.07905
; COOLING_NODE: 0
; WIPE_START
M204 S8000
G1 X210.059 Y170.562 E-.12706
G1 X210.239 Y170.826 E-.12173
G1 X210.392 Y171.107 E-.12155
G1 X210.402 Y171.131 E-.00966
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I.44 J-1.135 P1  F60000
G1 X141.001 Y144.226 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X141.019 Y144.216 E.00068
G3 X142.41 Y143.899 I1.481 J3.283 E.04815
G1 X142.59 Y143.899 E.00601
G3 X140.699 Y144.38 I-.09 J3.601 E.69214
G1 X140.947 Y144.253 E.00935
; COOLING_NODE: 1
M204 S250
G1 X141.179 Y144.574 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X141.18 Y144.574 E.00002
G3 X142.42 Y144.291 I1.32 J2.925 E.03975
G1 X142.58 Y144.291 E.00497
G3 X140.895 Y144.72 I-.08 J3.209 E.57132
G1 X141.126 Y144.602 E.00806
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X141.18 Y144.574 E-.02299
G1 X141.478 Y144.457 E-.12163
G1 X141.786 Y144.37 E-.12149
G1 X142.081 Y144.318 E-.1139
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-.546 J1.087 P1  F60000
G1 X216.898 Y181.898 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X133.102 Y181.898 E2.80803
G1 X133.102 Y138.102 E1.46761
G1 X216.898 Y138.102 E2.80803
G1 X216.898 Y181.838 E1.4656
; COOLING_NODE: 2
M204 S250
G1 X217.29 Y182.29 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
; WIPE_START
M204 S8000
G1 X216.29 Y182.231 E-.38
; WIPE_END
M73 P81 R3
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I1.024 J-.657 P1  F60000
G1 X215.972 Y181.734 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42027
G1 F15000
M204 S8000
G1 X216.565 Y181.141 E.02606
G1 X216.565 Y180.608 E.01658
G1 X215.608 Y181.565 E.04205
G1 X215.074 Y181.565 E.01658
G1 X216.565 Y180.074 E.06549
G1 X216.565 Y179.54 E.01658
G1 X214.54 Y181.565 E.08893
G1 X214.007 Y181.565 E.01658
G1 X216.565 Y179.007 E.11238
G1 X216.565 Y178.473 E.01658
G1 X213.473 Y181.565 E.13582
G1 X212.939 Y181.565 E.01658
G1 X216.565 Y177.939 E.15926
G1 X216.565 Y177.406 E.01658
G1 X212.406 Y181.565 E.18271
G1 X211.872 Y181.565 E.01658
G1 X216.565 Y176.872 E.20615
G1 X216.565 Y176.338 E.01658
G1 X211.338 Y181.565 E.22959
G1 X210.805 Y181.565 E.01658
G1 X216.565 Y175.805 E.25304
G1 X216.565 Y175.271 E.01658
G1 X210.271 Y181.565 E.27648
G1 X209.737 Y181.565 E.01658
G1 X216.565 Y174.737 E.29992
G1 X216.565 Y174.204 E.01658
G1 X209.204 Y181.565 E.32337
G1 X208.67 Y181.565 E.01658
G1 X216.565 Y173.67 E.34681
G1 X216.565 Y173.136 E.01658
G1 X208.136 Y181.565 E.37025
G1 X207.603 Y181.565 E.01658
G1 X216.565 Y172.603 E.3937
G1 X216.565 Y172.069 E.01658
G1 X207.069 Y181.565 E.41714
G1 X206.535 Y181.565 E.01658
G1 X216.565 Y171.535 E.44058
G1 X216.565 Y171.002 E.01658
G1 X206.002 Y181.565 E.46403
G1 X205.468 Y181.565 E.01658
G1 X216.565 Y170.468 E.48747
G1 X216.565 Y169.934 E.01658
G1 X204.934 Y181.565 E.51091
G1 X204.401 Y181.565 E.01658
G1 X216.565 Y169.401 E.53436
G1 X216.565 Y168.867 E.01658
G1 X203.867 Y181.565 E.5578
G1 X203.333 Y181.565 E.01658
G1 X208.633 Y176.265 E.23282
G3 X207.957 Y176.408 I-1.332 J-4.631 E.0215
G1 X202.8 Y181.565 E.22654
G1 X202.266 Y181.565 E.01658
G1 X207.401 Y176.43 E.22557
G3 X206.909 Y176.388 I-.036 J-2.475 E.01535
G1 X201.733 Y181.565 E.22742
G1 X201.199 Y181.565 E.01658
G1 X206.467 Y176.296 E.23143
G3 X206.065 Y176.165 I.456 J-2.073 E.01316
G1 X200.665 Y181.565 E.23721
G1 X200.132 Y181.565 E.01658
G1 X205.698 Y175.999 E.24452
G3 X205.36 Y175.803 I.795 J-1.762 E.01215
G1 X199.598 Y181.565 E.25312
G1 X199.064 Y181.565 E.01658
G1 X205.049 Y175.58 E.26292
G3 X204.766 Y175.33 I1.115 J-1.553 E.01176
G1 X198.531 Y181.565 E.2739
G1 X197.997 Y181.565 E.01658
G1 X204.507 Y175.054 E.286
G3 X204.275 Y174.753 I1.388 J-1.311 E.01184
G1 X197.463 Y181.565 E.29924
G1 X196.93 Y181.565 E.01658
G1 X204.069 Y174.425 E.31365
G3 X203.892 Y174.068 I1.697 J-1.066 E.01239
G1 X196.396 Y181.565 E.32931
G1 X195.862 Y181.565 E.01658
G1 X203.746 Y173.681 E.34634
G3 X203.638 Y173.255 I9.91 J-2.742 E.01364
G1 X195.329 Y181.565 E.36504
G1 X194.795 Y181.565 E.01658
G1 X203.578 Y172.782 E.38584
G3 X203.577 Y172.25 I2.657 J-.274 E.01656
G1 X194.261 Y181.565 E.40921
G1 X193.728 Y181.565 E.01658
G1 X203.666 Y171.626 E.43658
G3 X203.953 Y170.806 I3.922 J.91 E.02704
G1 X193.194 Y181.565 E.47262
G1 X192.66 Y181.565 E.01658
G1 X216.565 Y157.66 E1.05011
G1 X216.565 Y158.194 E.01658
G1 X205.81 Y168.949 E.47246
G3 X206.631 Y168.662 I1.356 J2.558 E.02712
G1 X216.565 Y158.728 E.43639
G1 X216.565 Y159.261 E.01658
G1 X207.249 Y168.577 E.40922
G3 X207.785 Y168.575 I.277 J2.678 E.01666
G1 X216.565 Y159.795 E.38569
G1 X216.565 Y160.329 E.01658
G1 X208.254 Y168.64 E.36511
G3 X208.678 Y168.749 I-.333 J2.178 E.01364
G1 X216.565 Y160.862 E.34645
G1 X216.565 Y161.396 E.01658
G1 X209.067 Y168.894 E.32939
G3 X209.423 Y169.071 I-.706 J1.871 E.01239
G1 X216.565 Y161.93 E.31372
G1 X216.565 Y162.463 E.01658
G1 X209.751 Y169.277 E.29932
G3 X210.052 Y169.509 I-1.014 J1.623 E.01184
G1 X216.565 Y162.997 E.28609
G1 X216.565 Y163.531 E.01658
G1 X210.327 Y169.768 E.274
G3 X210.577 Y170.052 I-1.295 J1.39 E.01177
G1 X216.565 Y164.064 E.26303
G1 X216.565 Y164.598 E.01658
G1 X210.8 Y170.362 E.25322
G3 X210.996 Y170.7 I-1.587 J1.146 E.01215
G1 X216.565 Y165.132 E.24462
G1 X216.565 Y165.665 E.01658
G1 X211.162 Y171.068 E.23734
G3 X211.294 Y171.469 I-1.94 J.86 E.01315
G1 X216.565 Y166.199 E.23154
G1 X216.565 Y166.733 E.01658
G1 X211.387 Y171.911 E.22747
G3 X211.431 Y172.4 I-2.425 J.466 E.01529
G1 X216.565 Y167.266 E.22552
G1 X216.565 Y167.8 E.01658
G1 X211.406 Y172.958 E.2266
G3 X211.269 Y173.629 I-3.421 J-.351 E.02131
G1 X216.734 Y168.164 E.24009
; WIPE_START
G1 X216.027 Y168.871 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-.574 J-1.073 P1  F60000
G1 X191.957 Y181.734 Z2.4
G1 Z2
G1 E.4 F1800
G1 F15000
M204 S8000
G1 X216.565 Y157.127 E1.081
G1 X216.565 Y156.593 E.01658
G1 X191.593 Y181.565 E1.09699
G1 X191.059 Y181.565 E.01658
G1 X216.565 Y156.059 E1.12044
G1 X216.565 Y155.526 E.01658
G1 X190.526 Y181.565 E1.14388
G1 X189.992 Y181.565 E.01658
G1 X216.565 Y154.992 E1.16732
G1 X216.565 Y154.459 E.01658
G1 X189.459 Y181.565 E1.19077
G1 X188.925 Y181.565 E.01658
G1 X216.565 Y153.925 E1.21421
G1 X216.565 Y153.391 E.01658
G1 X188.391 Y181.565 E1.23765
G1 X187.858 Y181.565 E.01658
G1 X216.565 Y152.858 E1.2611
G1 X216.565 Y152.324 E.01658
G1 X187.324 Y181.565 E1.28454
G1 X186.79 Y181.565 E.01658
G1 X216.565 Y151.79 E1.30798
G1 X216.565 Y151.257 E.01658
G1 X186.257 Y181.565 E1.33143
G1 X185.723 Y181.565 E.01658
G1 X216.565 Y150.723 E1.35487
G1 X216.565 Y150.189 E.01658
G1 X185.189 Y181.565 E1.37831
G1 X184.656 Y181.565 E.01658
G1 X216.565 Y149.656 E1.40176
G1 X216.565 Y149.122 E.01658
G1 X184.122 Y181.565 E1.4252
G1 X183.588 Y181.565 E.01658
G1 X216.565 Y148.588 E1.44864
G1 X216.565 Y148.055 E.01658
G1 X183.055 Y181.565 E1.47209
G1 X182.521 Y181.565 E.01658
G1 X216.565 Y147.521 E1.49553
M73 P82 R3
G1 X216.565 Y146.987 E.01658
G1 X181.987 Y181.565 E1.51897
G1 X181.454 Y181.565 E.01658
G1 X216.565 Y146.454 E1.54241
G1 X216.565 Y145.92 E.01658
G1 X180.92 Y181.565 E1.56586
G1 X180.386 Y181.565 E.01658
G1 X216.565 Y145.386 E1.5893
G1 X216.565 Y144.853 E.01658
G1 X179.853 Y181.565 E1.61274
G1 X179.319 Y181.565 E.01658
G1 X216.565 Y144.319 E1.63619
G1 X216.565 Y143.785 E.01658
G1 X178.785 Y181.565 E1.65963
G1 X178.252 Y181.565 E.01658
G1 X216.565 Y143.252 E1.68307
G1 X216.565 Y142.718 E.01658
G1 X177.718 Y181.565 E1.70652
G1 X177.184 Y181.565 E.01658
G1 X216.565 Y142.184 E1.72996
G1 X216.565 Y141.651 E.01658
G1 X176.651 Y181.565 E1.7534
M73 P82 R2
G1 X176.117 Y181.565 E.01658
G1 X216.565 Y141.117 E1.77685
G1 X216.565 Y140.584 E.01658
G1 X175.584 Y181.565 E1.80029
G1 X175.05 Y181.565 E.01658
G1 X216.565 Y140.05 E1.82373
G1 X216.565 Y139.516 E.01658
G1 X174.516 Y181.565 E1.84718
G1 X173.983 Y181.565 E.01658
G1 X216.565 Y138.983 E1.87062
G1 X216.565 Y138.449 E.01658
G1 X173.449 Y181.565 E1.89406
G1 X172.915 Y181.565 E.01658
G1 X216.045 Y138.435 E1.89466
G1 X215.511 Y138.435 E.01658
G1 X172.382 Y181.565 E1.89466
G1 X171.848 Y181.565 E.01658
G1 X214.977 Y138.435 E1.89466
G1 X214.444 Y138.435 E.01658
G1 X171.314 Y181.565 E1.89466
G1 X170.781 Y181.565 E.01658
G1 X213.91 Y138.435 E1.89466
G1 X213.376 Y138.435 E.01658
G1 X170.247 Y181.565 E1.89466
G1 X169.713 Y181.565 E.01658
G1 X212.843 Y138.435 E1.89466
G1 X212.309 Y138.435 E.01658
G1 X169.18 Y181.565 E1.89466
G1 X168.646 Y181.565 E.01658
G1 X211.775 Y138.435 E1.89466
G1 X211.242 Y138.435 E.01658
G1 X168.112 Y181.565 E1.89466
G1 X167.579 Y181.565 E.01658
G1 X210.708 Y138.435 E1.89466
G1 X210.174 Y138.435 E.01658
G1 X167.045 Y181.565 E1.89466
G1 X166.511 Y181.565 E.01658
G1 X209.641 Y138.435 E1.89466
G1 X209.107 Y138.435 E.01658
G1 X165.978 Y181.565 E1.89466
G1 X165.444 Y181.565 E.01658
G1 X208.573 Y138.435 E1.89466
G1 X208.04 Y138.435 E.01658
G1 X164.91 Y181.565 E1.89466
G1 X164.377 Y181.565 E.01658
G1 X207.506 Y138.435 E1.89466
G1 X206.973 Y138.435 E.01658
G1 X163.843 Y181.565 E1.89466
G1 X163.309 Y181.565 E.01658
G1 X206.439 Y138.435 E1.89466
G1 X205.905 Y138.435 E.01658
G1 X162.776 Y181.565 E1.89466
G1 X162.242 Y181.565 E.01658
M73 P83 R2
G1 X205.372 Y138.435 E1.89466
G1 X204.838 Y138.435 E.01658
G1 X161.709 Y181.565 E1.89466
G1 X161.175 Y181.565 E.01658
G1 X204.304 Y138.435 E1.89466
G1 X203.771 Y138.435 E.01658
G1 X160.641 Y181.565 E1.89466
G1 X160.108 Y181.565 E.01658
G1 X203.237 Y138.435 E1.89466
G1 X202.703 Y138.435 E.01658
G1 X159.574 Y181.565 E1.89466
G1 X159.04 Y181.565 E.01658
G1 X202.17 Y138.435 E1.89466
G1 X201.636 Y138.435 E.01658
G1 X158.507 Y181.565 E1.89466
G1 X157.973 Y181.565 E.01658
G1 X201.102 Y138.435 E1.89466
G1 X200.569 Y138.435 E.01658
G1 X157.439 Y181.565 E1.89466
G1 X156.906 Y181.565 E.01658
G1 X200.035 Y138.435 E1.89466
G1 X199.501 Y138.435 E.01658
G1 X156.372 Y181.565 E1.89466
G1 X155.838 Y181.565 E.01658
G1 X198.968 Y138.435 E1.89466
G1 X198.434 Y138.435 E.01658
G1 X155.305 Y181.565 E1.89466
G1 X154.771 Y181.565 E.01658
G1 X197.9 Y138.435 E1.89466
G1 X197.367 Y138.435 E.01658
G1 X154.237 Y181.565 E1.89466
G1 X153.704 Y181.565 E.01658
G1 X196.833 Y138.435 E1.89466
G1 X196.299 Y138.435 E.01658
G1 X153.17 Y181.565 E1.89466
G1 X152.636 Y181.565 E.01658
G1 X195.766 Y138.435 E1.89466
G1 X195.232 Y138.435 E.01658
G1 X152.103 Y181.565 E1.89466
G1 X151.569 Y181.565 E.01658
G1 X194.698 Y138.435 E1.89466
G1 X194.165 Y138.435 E.01658
G1 X151.035 Y181.565 E1.89466
G1 X150.502 Y181.565 E.01658
G1 X193.631 Y138.435 E1.89466
G1 X193.098 Y138.435 E.01658
G1 X149.968 Y181.565 E1.89466
G1 X149.434 Y181.565 E.01658
G1 X192.564 Y138.435 E1.89466
G1 X192.03 Y138.435 E.01658
G1 X148.901 Y181.565 E1.89466
G1 X148.367 Y181.565 E.01658
G1 X191.497 Y138.435 E1.89466
G1 X190.963 Y138.435 E.01658
G1 X147.834 Y181.565 E1.89466
G1 X147.3 Y181.565 E.01658
G1 X190.429 Y138.435 E1.89466
G1 X189.896 Y138.435 E.01658
G1 X146.766 Y181.565 E1.89466
G1 X146.233 Y181.565 E.01658
G1 X189.362 Y138.435 E1.89466
G1 X188.828 Y138.435 E.01658
G1 X145.699 Y181.565 E1.89466
G1 X145.165 Y181.565 E.01658
G1 X188.295 Y138.435 E1.89466
G1 X187.761 Y138.435 E.01658
G1 X144.632 Y181.565 E1.89466
G1 X144.098 Y181.565 E.01658
G1 X187.227 Y138.435 E1.89466
G1 X186.694 Y138.435 E.01658
M73 P84 R2
G1 X143.564 Y181.565 E1.89466
G1 X143.031 Y181.565 E.01658
G1 X186.16 Y138.435 E1.89466
G1 X185.626 Y138.435 E.01658
G1 X142.497 Y181.565 E1.89466
G1 X141.963 Y181.565 E.01658
G1 X185.093 Y138.435 E1.89466
G1 X184.559 Y138.435 E.01658
G1 X141.43 Y181.565 E1.89466
G1 X140.896 Y181.565 E.01658
G1 X184.025 Y138.435 E1.89466
G1 X183.492 Y138.435 E.01658
G1 X140.362 Y181.565 E1.89466
G1 X139.829 Y181.565 E.01658
G1 X182.958 Y138.435 E1.89466
G1 X182.424 Y138.435 E.01658
G1 X139.295 Y181.565 E1.89466
G1 X138.761 Y181.565 E.01658
G1 X181.891 Y138.435 E1.89466
G1 X181.357 Y138.435 E.01658
G1 X138.228 Y181.565 E1.89466
G1 X137.694 Y181.565 E.01658
G1 X180.823 Y138.435 E1.89466
G1 X180.29 Y138.435 E.01658
G1 X137.16 Y181.565 E1.89466
G1 X136.627 Y181.565 E.01658
G1 X179.756 Y138.435 E1.89466
G1 X179.223 Y138.435 E.01658
G1 X136.093 Y181.565 E1.89466
G1 X135.559 Y181.565 E.01658
G1 X178.689 Y138.435 E1.89466
G1 X178.155 Y138.435 E.01658
G1 X135.026 Y181.565 E1.89466
G1 X134.492 Y181.565 E.01658
G1 X177.622 Y138.435 E1.89466
G1 X177.088 Y138.435 E.01658
G1 X133.959 Y181.565 E1.89466
G1 X133.435 Y181.565 E.01625
G1 X176.554 Y138.435 E1.89443
G1 X176.021 Y138.435 E.01658
G1 X133.435 Y181.021 E1.87076
G1 X133.435 Y180.487 E.01658
G1 X175.487 Y138.435 E1.84732
G1 X174.953 Y138.435 E.01658
G1 X133.435 Y179.953 E1.82387
G1 X133.435 Y179.42 E.01658
G1 X174.42 Y138.435 E1.80043
G1 X173.886 Y138.435 E.01658
G1 X133.435 Y178.886 E1.77699
G1 X133.435 Y178.352 E.01658
G1 X173.352 Y138.435 E1.75354
G1 X172.819 Y138.435 E.01658
G1 X133.435 Y177.819 E1.7301
G1 X133.435 Y177.285 E.01658
G1 X172.285 Y138.435 E1.70666
G1 X171.751 Y138.435 E.01658
G1 X133.435 Y176.751 E1.68321
G1 X133.435 Y176.218 E.01658
G1 X171.218 Y138.435 E1.65977
G1 X170.684 Y138.435 E.01658
G1 X133.435 Y175.684 E1.63633
G1 X133.435 Y175.15 E.01658
G1 X170.15 Y138.435 E1.61288
G1 X169.617 Y138.435 E.01658
G1 X133.435 Y174.617 E1.58944
G1 X133.435 Y174.083 E.01658
G1 X169.083 Y138.435 E1.566
G1 X168.549 Y138.435 E.01658
G1 X133.435 Y173.549 E1.54255
G1 X133.435 Y173.016 E.01658
G1 X168.016 Y138.435 E1.51911
G1 X167.482 Y138.435 E.01658
M73 P85 R2
G1 X133.435 Y172.482 E1.49567
G1 X133.435 Y171.948 E.01658
G1 X166.948 Y138.435 E1.47222
G1 X166.415 Y138.435 E.01658
G1 X133.435 Y171.415 E1.44878
G1 X133.435 Y170.881 E.01658
G1 X165.881 Y138.435 E1.42534
G1 X165.348 Y138.435 E.01658
G1 X133.435 Y170.348 E1.4019
G1 X133.435 Y169.814 E.01658
G1 X164.814 Y138.435 E1.37845
G1 X164.28 Y138.435 E.01658
G1 X133.435 Y169.28 E1.35501
G1 X133.435 Y168.747 E.01658
G1 X163.747 Y138.435 E1.33157
G1 X163.213 Y138.435 E.01658
G1 X133.435 Y168.213 E1.30812
G1 X133.435 Y167.679 E.01658
G1 X162.679 Y138.435 E1.28468
G1 X162.146 Y138.435 E.01658
G1 X133.435 Y167.146 E1.26124
G1 X133.435 Y166.612 E.01658
G1 X161.612 Y138.435 E1.23779
G1 X161.078 Y138.435 E.01658
G1 X133.435 Y166.078 E1.21435
G1 X133.435 Y165.545 E.01658
G1 X160.545 Y138.435 E1.19091
G1 X160.011 Y138.435 E.01658
G1 X133.435 Y165.011 E1.16746
G1 X133.435 Y164.477 E.01658
G1 X159.477 Y138.435 E1.14402
G1 X158.944 Y138.435 E.01658
G1 X133.435 Y163.944 E1.12058
G1 X133.435 Y163.41 E.01658
G1 X158.41 Y138.435 E1.09713
G1 X157.876 Y138.435 E.01658
G1 X133.435 Y162.876 E1.07369
G1 X133.435 Y162.343 E.01658
G1 X157.343 Y138.435 E1.05025
G1 X156.809 Y138.435 E.01658
G1 X146.044 Y149.2 E.47289
G2 X146.333 Y148.378 I-3.626 J-1.734 E.02712
G1 X156.275 Y138.435 E.43677
G1 X155.742 Y138.435 E.01658
G1 X146.423 Y147.754 E.40936
G2 X146.422 Y147.221 I-2.659 J-.26 E.01657
G1 X155.208 Y138.435 E.38597
G1 X154.674 Y138.435 E.01658
G1 X146.362 Y146.748 E.36516
G2 X146.254 Y146.322 I-9.969 J2.291 E.01365
G1 X154.141 Y138.435 E.34645
G1 X153.607 Y138.435 E.01658
G1 X146.109 Y145.934 E.3294
G2 X145.932 Y145.577 I-1.876 J.709 E.01239
G1 X153.073 Y138.435 E.31373
G1 X152.54 Y138.435 E.01658
G1 X145.726 Y145.249 E.29932
G2 X145.494 Y144.947 I-1.623 J1.01 E.01184
G1 X152.006 Y138.435 E.28607
G1 X151.473 Y138.435 E.01658
G1 X145.236 Y144.672 E.27396
G1 X144.952 Y144.422 E.01174
G1 X150.939 Y138.435 E.26298
G1 X150.405 Y138.435 E.01658
G1 X144.642 Y144.198 E.25317
G2 X144.304 Y144.003 I-1.148 J1.591 E.01215
G1 X149.872 Y138.435 E.24457
G1 X149.338 Y138.435 E.01658
G1 X143.937 Y143.836 E.23725
G2 X143.535 Y143.704 I-.857 J1.936 E.01316
G1 X148.804 Y138.435 E.23146
G1 X148.271 Y138.435 E.01658
G1 X143.093 Y143.613 E.22744
G2 X142.602 Y143.57 I-.457 J2.434 E.01534
G1 X147.737 Y138.435 E.22558
G1 X147.203 Y138.435 E.01658
G1 X142.047 Y143.592 E.22653
G2 X141.371 Y143.734 I.638 J4.713 E.02147
G1 X146.67 Y138.435 E.23277
G1 X146.136 Y138.435 E.01658
G1 X133.435 Y151.136 E.55794
G1 X133.435 Y151.67 E.01658
G1 X138.73 Y146.375 E.23259
G2 X138.593 Y147.046 I3.285 J1.02 E.02129
G1 X133.435 Y152.203 E.22658
G1 X133.435 Y152.737 E.01658
G1 X138.569 Y147.603 E.22553
G2 X138.614 Y148.092 I2.467 J.022 E.01528
G1 X133.435 Y153.271 E.22749
G1 X133.435 Y153.804 E.01658
G1 X138.707 Y148.533 E.23156
G2 X138.839 Y148.934 I2.072 J-.46 E.01315
G1 X133.435 Y154.338 E.23737
G1 X133.435 Y154.872 E.01658
G1 X139.005 Y149.302 E.24466
G2 X139.201 Y149.64 I1.784 J-.81 E.01215
G1 X133.435 Y155.405 E.25327
G1 X133.435 Y155.939 E.01658
G1 X139.424 Y149.95 E.26309
G2 X139.674 Y150.234 I1.543 J-1.106 E.01176
G1 X133.435 Y156.473 E.27407
G1 X133.435 Y157.006 E.01658
G1 X139.949 Y150.492 E.28617
G2 X140.251 Y150.724 I1.312 J-1.39 E.01184
G1 X133.435 Y157.54 E.2994
G1 X133.435 Y158.074 E.01658
G1 X140.579 Y150.93 E.31381
G2 X140.936 Y151.107 I1.063 J-1.696 E.01239
G1 X133.435 Y158.607 E.32949
G1 X133.435 Y159.141 E.01658
G1 X141.324 Y151.252 E.34656
G2 X141.749 Y151.361 I.756 J-2.069 E.01365
G1 X133.435 Y159.674 E.36522
G1 X133.435 Y160.208 E.01658
G1 X142.218 Y151.425 E.38583
G2 X142.754 Y151.423 I.257 J-2.681 E.01667
G1 X133.435 Y160.742 E.40937
G1 X133.435 Y161.275 E.01658
G1 X143.373 Y151.338 E.43656
G2 X144.197 Y151.048 I-.546 J-2.866 E.02723
G1 X133.266 Y161.979 E.4802
M204 S10000
G1 X133.266 Y150.772 F60000
G1 F15000
M204 S8000
G1 X145.602 Y138.435 E.54195
G1 X145.069 Y138.435 E.01658
G1 X133.435 Y150.069 E.51105
G1 X133.435 Y149.535 E.01658
G1 X144.535 Y138.435 E.48761
G1 X144.001 Y138.435 E.01658
G1 X133.435 Y149.001 E.46417
G1 X133.435 Y148.468 E.01658
G1 X143.468 Y138.435 E.44072
G1 X142.934 Y138.435 E.01658
G1 X133.435 Y147.934 E.41728
G1 X133.435 Y147.4 E.01658
G1 X142.4 Y138.435 E.39384
G1 X141.867 Y138.435 E.01658
G1 X133.435 Y146.867 E.37039
G1 X133.435 Y146.333 E.01658
G1 X141.333 Y138.435 E.34695
G1 X140.799 Y138.435 E.01658
G1 X133.435 Y145.799 E.32351
G1 X133.435 Y145.266 E.01658
G1 X140.266 Y138.435 E.30006
G1 X139.732 Y138.435 E.01658
G1 X133.435 Y144.732 E.27662
G1 X133.435 Y144.199 E.01658
G1 X139.199 Y138.435 E.25318
G1 X138.665 Y138.435 E.01658
G1 X133.435 Y143.665 E.22973
G1 X133.435 Y143.131 E.01658
G1 X138.131 Y138.435 E.20629
G1 X137.598 Y138.435 E.01658
G1 X133.435 Y142.598 E.18285
G1 X133.435 Y142.064 E.01658
G1 X137.064 Y138.435 E.1594
G1 X136.53 Y138.435 E.01658
G1 X133.435 Y141.53 E.13596
G1 X133.435 Y140.997 E.01658
G1 X135.997 Y138.435 E.11252
G1 X135.463 Y138.435 E.01658
G1 X133.435 Y140.463 E.08907
G1 X133.435 Y139.929 E.01658
G1 X134.929 Y138.435 E.06563
G1 X134.396 Y138.435 E.01658
G1 X133.435 Y139.396 E.04219
G1 X133.435 Y138.862 E.01658
G1 X134.032 Y138.266 E.0262
; WIPE_START
G1 X133.435 Y138.862 E-.32048
G1 X133.435 Y139.019 E-.05953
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
    

    

    
        M9711 M0 E0 U175 V250 Z2.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 11/12
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X210.169 Y170.087 F60000
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X210.259 Y170.185 E.00446
G3 X207.41 Y168.899 I-2.759 J2.315 E.65
G1 X207.59 Y168.899 E.00602
G3 X210.015 Y169.921 I-.09 J3.601 E.09029
G1 X210.128 Y170.043 E.00556
; COOLING_NODE: 0
M204 S250
M73 P86 R2
G1 X209.883 Y170.354 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X210.152 Y170.692 E.01342
G3 X207.42 Y169.291 I-2.652 J1.808 E.5266
G1 X207.58 Y169.291 E.00497
G3 X209.844 Y170.308 I-.08 J3.209 E.07911
; COOLING_NODE: 0
; WIPE_START
M204 S8000
G1 X210.152 Y170.692 E-.18704
G1 X210.319 Y170.965 E-.12154
G1 X210.401 Y171.134 E-.07142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I.44 J-1.134 P1  F60000
G1 X141.037 Y144.209 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X141.353 Y144.085 E.01135
G3 X142.41 Y143.899 I1.147 J3.414 E.03612
G1 X142.59 Y143.899 E.00602
G3 X140.983 Y144.233 I-.09 J3.601 E.70285
; COOLING_NODE: 1
M204 S250
G1 X141.181 Y144.574 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X141.478 Y144.457 E.00991
G3 X142.42 Y144.291 I1.022 J3.042 E.02981
G1 X142.58 Y144.291 E.00497
G3 X141.126 Y144.599 I-.08 J3.209 E.57942
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X141.478 Y144.457 E-.14406
G1 X141.786 Y144.37 E-.12157
G1 X142.082 Y144.318 E-.11437
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-.546 J1.087 P1  F60000
G1 X216.898 Y181.898 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X133.102 Y181.898 E2.80803
G1 X133.102 Y138.102 E1.46761
G1 X216.898 Y138.102 E2.80803
G1 X216.898 Y181.838 E1.4656
; COOLING_NODE: 2
M204 S250
G1 X217.29 Y182.29 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
; WIPE_START
M204 S8000
G1 X216.29 Y182.231 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I1.213 J.101 P1  F60000
G1 X216.734 Y176.918 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42027
G1 F15000
M204 S8000
G1 X211.297 Y171.48 E.23887
G3 X211.418 Y172.135 I-4.773 J1.22 E.02069
G1 X216.565 Y177.282 E.22611
G1 X216.565 Y177.816 E.01658
G1 X211.427 Y172.678 E.22569
G3 X211.376 Y173.16 I-2.436 J-.014 E.0151
G1 X216.565 Y178.349 E.22794
G1 X216.565 Y178.883 E.01658
G1 X211.277 Y173.596 E.23226
G3 X211.14 Y173.992 I-2.052 J-.488 E.01305
G1 X216.565 Y179.416 E.23829
G1 X216.565 Y179.95 E.01658
G1 X210.963 Y174.349 E.24606
G3 X210.767 Y174.686 I-1.45 J-.617 E.01216
G1 X216.565 Y180.484 E.25468
G1 X216.565 Y181.017 E.01658
G1 X210.54 Y174.993 E.26467
G3 X210.287 Y175.273 I-1.526 J-1.123 E.01176
G1 X216.565 Y181.565 E.27609
G1 X216.045 Y181.565 E.01615
G1 X210.008 Y175.528 E.26519
G3 X209.703 Y175.757 I-1.296 J-1.409 E.01186
G1 X215.511 Y181.565 E.25514
G1 X214.977 Y181.565 E.01658
G1 X209.371 Y175.958 E.24628
G3 X209.009 Y176.131 I-1.04 J-1.718 E.01246
G1 X214.444 Y181.565 E.23872
G1 X213.91 Y181.565 E.01658
G1 X208.615 Y176.27 E.2326
G3 X208.183 Y176.371 I-.722 J-2.107 E.01382
G1 X213.376 Y181.565 E.22815
G1 X212.843 Y181.565 E.01658
G1 X207.705 Y176.427 E.22571
G3 X207.164 Y176.42 I-.204 J-5.115 E.0168
G1 X212.309 Y181.565 E.22602
G1 X211.775 Y181.565 E.01658
G1 X206.519 Y176.308 E.23092
G3 X205.646 Y175.969 I.606 J-2.851 E.02923
G1 X211.242 Y181.565 E.24584
G1 X210.708 Y181.565 E.01658
G1 X167.579 Y138.435 E1.89466
G1 X168.112 Y138.435 E.01658
G1 X204.028 Y174.351 E1.57778
G3 X203.694 Y173.483 I3.673 J-1.914 E.02897
G1 X168.646 Y138.435 E1.53964
G1 X169.18 Y138.435 E.01658
G1 X203.581 Y172.837 E1.51123
G3 X203.574 Y172.296 I2.695 J-.303 E.01681
G1 X169.713 Y138.435 E1.4875
G1 X170.247 Y138.435 E.01658
G1 X203.628 Y171.816 E1.4664
G3 X203.728 Y171.383 I2.218 J.285 E.01384
G1 X170.781 Y138.435 E1.44737
G1 X171.314 Y138.435 E.01658
G1 X203.867 Y170.988 E1.43003
G3 X204.039 Y170.626 I1.884 J.675 E.01246
G1 X171.848 Y138.435 E1.41415
G1 X172.382 Y138.435 E.01658
G1 X204.241 Y170.295 E1.39957
G3 X204.476 Y169.996 I1.311 J.791 E.01183
G1 X172.915 Y138.435 E1.38645
G1 X173.449 Y138.435 E.01658
G1 X204.727 Y169.713 E1.37404
G3 X205.007 Y169.46 I1.406 J1.273 E.01176
G1 X173.983 Y138.435 E1.3629
G1 X174.516 Y138.435 E.01658
G1 X205.313 Y169.233 E1.35291
G3 X205.647 Y169.032 I1.166 J1.566 E.0121
G1 X175.05 Y138.435 E1.34412
G1 X175.584 Y138.435 E.01658
G1 X206.01 Y168.862 E1.33663
G3 X206.406 Y168.724 I.886 J1.91 E.01304
G1 X176.117 Y138.435 E1.33058
G1 X176.651 Y138.435 E.01658
G1 X206.84 Y168.625 E1.32621
G3 X207.321 Y168.571 I.507 J2.375 E.01504
G1 X177.184 Y138.435 E1.32387
G1 X177.718 Y138.435 E.01658
G1 X207.867 Y168.584 E1.32443
G3 X208.516 Y168.7 I-.253 J3.302 E.02052
G1 X178.252 Y138.435 E1.32951
G1 X178.785 Y138.435 E.01658
G1 X216.565 Y176.215 E1.65963
G1 X216.565 Y175.681 E.01658
G1 X179.319 Y138.435 E1.63619
G1 X179.853 Y138.435 E.01658
M73 P87 R2
G1 X216.565 Y175.147 E1.61275
G1 X216.565 Y174.614 E.01658
G1 X180.386 Y138.435 E1.5893
G1 X180.92 Y138.435 E.01658
G1 X216.565 Y174.08 E1.56586
G1 X216.565 Y173.546 E.01658
G1 X181.454 Y138.435 E1.54242
G1 X181.987 Y138.435 E.01658
G1 X216.565 Y173.013 E1.51897
G1 X216.565 Y172.479 E.01658
G1 X182.521 Y138.435 E1.49553
G1 X183.055 Y138.435 E.01658
G1 X216.565 Y171.945 E1.47209
G1 X216.565 Y171.412 E.01658
G1 X183.588 Y138.435 E1.44864
G1 X184.122 Y138.435 E.01658
G1 X216.565 Y170.878 E1.4252
G1 X216.565 Y170.344 E.01658
G1 X184.656 Y138.435 E1.40176
G1 X185.189 Y138.435 E.01658
G1 X216.565 Y169.811 E1.37831
G1 X216.565 Y169.277 E.01658
G1 X185.723 Y138.435 E1.35487
G1 X186.257 Y138.435 E.01658
G1 X216.565 Y168.743 E1.33143
G1 X216.565 Y168.21 E.01658
G1 X186.79 Y138.435 E1.30798
G1 X187.324 Y138.435 E.01658
G1 X216.565 Y167.676 E1.28454
G1 X216.565 Y167.142 E.01658
G1 X187.858 Y138.435 E1.2611
G1 X188.391 Y138.435 E.01658
G1 X216.565 Y166.609 E1.23765
G1 X216.565 Y166.075 E.01658
G1 X188.925 Y138.435 E1.21421
G1 X189.459 Y138.435 E.01658
G1 X216.565 Y165.541 E1.19077
G1 X216.565 Y165.008 E.01658
G1 X189.992 Y138.435 E1.16732
G1 X190.526 Y138.435 E.01658
G1 X216.565 Y164.474 E1.14388
G1 X216.565 Y163.941 E.01658
G1 X191.059 Y138.435 E1.12044
G1 X191.593 Y138.435 E.01658
G1 X216.565 Y163.407 E1.09699
G1 X216.565 Y162.873 E.01658
G1 X192.127 Y138.435 E1.07355
G1 X192.66 Y138.435 E.01658
G1 X216.565 Y162.34 E1.05011
G1 X216.565 Y161.806 E.01658
G1 X193.194 Y138.435 E1.02666
G1 X193.728 Y138.435 E.01658
G1 X216.565 Y161.272 E1.00322
G1 X216.565 Y160.739 E.01658
G1 X194.261 Y138.435 E.97978
G1 X194.795 Y138.435 E.01658
G1 X216.565 Y160.205 E.95633
G1 X216.565 Y159.671 E.01658
G1 X195.329 Y138.435 E.93289
G1 X195.862 Y138.435 E.01658
G1 X216.565 Y159.138 E.90945
G1 X216.565 Y158.604 E.01658
G1 X196.396 Y138.435 E.886
G1 X196.93 Y138.435 E.01658
G1 X216.565 Y158.07 E.86256
G1 X216.565 Y157.537 E.01658
G1 X197.463 Y138.435 E.83912
G1 X197.997 Y138.435 E.01658
G1 X216.565 Y157.003 E.81567
G1 X216.565 Y156.469 E.01658
G1 X198.531 Y138.435 E.79223
G1 X199.064 Y138.435 E.01658
G1 X216.565 Y155.936 E.76879
G1 X216.565 Y155.402 E.01658
G1 X199.598 Y138.435 E.74534
G1 X200.132 Y138.435 E.01658
G1 X216.565 Y154.868 E.7219
G1 X216.565 Y154.335 E.01658
G1 X200.665 Y138.435 E.69846
G1 X201.199 Y138.435 E.01658
G1 X216.565 Y153.801 E.67501
G1 X216.565 Y153.267 E.01658
G1 X201.733 Y138.435 E.65157
G1 X202.266 Y138.435 E.01658
G1 X216.565 Y152.734 E.62813
G1 X216.565 Y152.2 E.01658
G1 X202.8 Y138.435 E.60469
G1 X203.333 Y138.435 E.01658
G1 X216.565 Y151.666 E.58124
G1 X216.565 Y151.133 E.01658
G1 X203.867 Y138.435 E.5578
G1 X204.401 Y138.435 E.01658
G1 X216.565 Y150.599 E.53436
G1 X216.565 Y150.066 E.01658
G1 X204.934 Y138.435 E.51091
G1 X205.468 Y138.435 E.01658
G1 X216.565 Y149.532 E.48747
G1 X216.565 Y148.998 E.01658
G1 X206.002 Y138.435 E.46403
G1 X206.535 Y138.435 E.01658
G1 X216.565 Y148.465 E.44058
G1 X216.565 Y147.931 E.01658
G1 X207.069 Y138.435 E.41714
G1 X207.603 Y138.435 E.01658
G1 X216.565 Y147.397 E.3937
G1 X216.565 Y146.864 E.01658
G1 X208.136 Y138.435 E.37025
G1 X208.67 Y138.435 E.01658
G1 X216.565 Y146.33 E.34681
G1 X216.565 Y145.796 E.01658
G1 X209.204 Y138.435 E.32337
G1 X209.737 Y138.435 E.01658
G1 X216.565 Y145.263 E.29992
G1 X216.565 Y144.729 E.01658
G1 X210.271 Y138.435 E.27648
G1 X210.805 Y138.435 E.01658
G1 X216.565 Y144.195 E.25304
G1 X216.565 Y143.662 E.01658
G1 X211.338 Y138.435 E.22959
G1 X211.872 Y138.435 E.01658
G1 X216.565 Y143.128 E.20615
G1 X216.565 Y142.594 E.01658
M73 P88 R2
G1 X212.406 Y138.435 E.18271
G1 X212.939 Y138.435 E.01658
G1 X216.565 Y142.061 E.15926
G1 X216.565 Y141.527 E.01658
G1 X213.473 Y138.435 E.13582
G1 X214.007 Y138.435 E.01658
G1 X216.565 Y140.993 E.11238
G1 X216.565 Y140.46 E.01658
G1 X214.54 Y138.435 E.08893
G1 X215.074 Y138.435 E.01658
G1 X216.565 Y139.926 E.06549
G1 X216.565 Y139.392 E.01658
G1 X215.608 Y138.435 E.04205
G1 X216.141 Y138.435 E.01658
G1 X216.734 Y139.028 E.02606
M204 S10000
G1 X210.344 Y181.734 F60000
G1 F15000
M204 S8000
G1 X167.045 Y138.435 E1.90212
G1 X166.511 Y138.435 E.01658
G1 X209.641 Y181.565 E1.89466
G1 X209.107 Y181.565 E.01658
G1 X165.978 Y138.435 E1.89466
G1 X165.444 Y138.435 E.01658
G1 X208.573 Y181.565 E1.89466
G1 X208.04 Y181.565 E.01658
G1 X164.91 Y138.435 E1.89466
G1 X164.377 Y138.435 E.01658
G1 X207.506 Y181.565 E1.89466
G1 X206.972 Y181.565 E.01658
M73 P88 R1
G1 X163.843 Y138.435 E1.89466
G1 X163.309 Y138.435 E.01658
G1 X206.439 Y181.565 E1.89466
G1 X205.905 Y181.565 E.01658
G1 X162.776 Y138.435 E1.89466
G1 X162.242 Y138.435 E.01658
G1 X205.372 Y181.565 E1.89466
G1 X204.838 Y181.565 E.01658
G1 X161.709 Y138.435 E1.89466
G1 X161.175 Y138.435 E.01658
G1 X204.304 Y181.565 E1.89466
G1 X203.771 Y181.565 E.01658
G1 X160.641 Y138.435 E1.89466
G1 X160.108 Y138.435 E.01658
G1 X203.237 Y181.565 E1.89466
G1 X202.703 Y181.565 E.01658
G1 X159.574 Y138.435 E1.89466
G1 X159.04 Y138.435 E.01658
G1 X202.17 Y181.565 E1.89466
G1 X201.636 Y181.565 E.01658
G1 X158.507 Y138.435 E1.89466
G1 X157.973 Y138.435 E.01658
G1 X201.102 Y181.565 E1.89466
G1 X200.569 Y181.565 E.01658
G1 X157.439 Y138.435 E1.89466
G1 X156.906 Y138.435 E.01658
G1 X200.035 Y181.565 E1.89466
G1 X199.501 Y181.565 E.01658
G1 X156.372 Y138.435 E1.89466
G1 X155.838 Y138.435 E.01658
G1 X198.968 Y181.565 E1.89466
G1 X198.434 Y181.565 E.01658
G1 X155.305 Y138.435 E1.89466
G1 X154.771 Y138.435 E.01658
G1 X197.9 Y181.565 E1.89466
G1 X197.367 Y181.565 E.01658
G1 X154.237 Y138.435 E1.89466
G1 X153.704 Y138.435 E.01658
G1 X196.833 Y181.565 E1.89466
G1 X196.299 Y181.565 E.01658
G1 X153.17 Y138.435 E1.89466
G1 X152.636 Y138.435 E.01658
G1 X195.766 Y181.565 E1.89466
G1 X195.232 Y181.565 E.01658
G1 X152.103 Y138.435 E1.89466
G1 X151.569 Y138.435 E.01658
G1 X194.698 Y181.565 E1.89466
G1 X194.165 Y181.565 E.01658
G1 X151.035 Y138.435 E1.89466
G1 X150.502 Y138.435 E.01658
G1 X193.631 Y181.565 E1.89466
G1 X193.098 Y181.565 E.01658
G1 X149.968 Y138.435 E1.89466
G1 X149.434 Y138.435 E.01658
G1 X192.564 Y181.565 E1.89466
G1 X192.03 Y181.565 E.01658
G1 X148.901 Y138.435 E1.89466
M73 P89 R1
G1 X148.367 Y138.435 E.01658
G1 X191.497 Y181.565 E1.89466
G1 X190.963 Y181.565 E.01658
G1 X147.834 Y138.435 E1.89466
G1 X147.3 Y138.435 E.01658
G1 X190.429 Y181.565 E1.89466
G1 X189.896 Y181.565 E.01658
G1 X146.766 Y138.435 E1.89466
G1 X146.233 Y138.435 E.01658
G1 X189.362 Y181.565 E1.89466
G1 X188.828 Y181.565 E.01658
G1 X145.699 Y138.435 E1.89466
G1 X145.165 Y138.435 E.01658
G1 X188.295 Y181.565 E1.89466
G1 X187.761 Y181.565 E.01658
G1 X144.632 Y138.435 E1.89466
G1 X144.098 Y138.435 E.01658
G1 X187.227 Y181.565 E1.89466
G1 X186.694 Y181.565 E.01658
G1 X143.564 Y138.435 E1.89466
G1 X143.031 Y138.435 E.01658
G1 X186.16 Y181.565 E1.89466
G1 X185.626 Y181.565 E.01658
G1 X142.497 Y138.435 E1.89466
G1 X141.963 Y138.435 E.01658
G1 X185.093 Y181.565 E1.89466
G1 X184.559 Y181.565 E.01658
G1 X141.43 Y138.435 E1.89466
G1 X140.896 Y138.435 E.01658
G1 X184.025 Y181.565 E1.89466
G1 X183.492 Y181.565 E.01658
G1 X140.362 Y138.435 E1.89466
G1 X139.829 Y138.435 E.01658
G1 X182.958 Y181.565 E1.89466
G1 X182.424 Y181.565 E.01658
G1 X139.295 Y138.435 E1.89466
G1 X138.761 Y138.435 E.01658
G1 X181.891 Y181.565 E1.89466
G1 X181.357 Y181.565 E.01658
G1 X146.305 Y146.513 E1.53983
G3 X146.419 Y147.16 I-4.373 J1.103 E.02044
G1 X180.823 Y181.565 E1.51138
G1 X180.29 Y181.565 E.01658
G1 X146.426 Y147.701 E1.48763
G3 X146.373 Y148.181 I-2.427 J-.025 E.01504
G1 X179.756 Y181.565 E1.46653
G1 X179.223 Y181.565 E.01658
G1 X146.273 Y148.615 E1.44748
G3 X146.134 Y149.01 I-2.04 J-.495 E.01302
G1 X178.689 Y181.565 E1.43013
G1 X178.155 Y181.565 E.01658
G1 X145.962 Y149.371 E1.41424
G3 X145.76 Y149.703 I-1.756 J-.838 E.01209
G1 X177.622 Y181.565 E1.39965
G1 X177.088 Y181.565 E.01658
G1 X145.532 Y150.008 E1.38626
G3 X145.277 Y150.287 I-1.548 J-1.156 E.01175
G1 X176.554 Y181.565 E1.374
G1 X176.021 Y181.565 E.01658
G1 X144.99 Y150.534 E1.36317
G3 X144.688 Y150.766 I-1.052 J-1.054 E.01185
G1 X175.487 Y181.565 E1.35297
G1 X174.953 Y181.565 E.01658
G1 X144.355 Y150.966 E1.34417
G3 X143.992 Y151.137 I-1.034 J-1.726 E.01248
G1 X174.42 Y181.565 E1.33667
G1 X173.886 Y181.565 E.01658
G1 X143.596 Y151.275 E1.33061
G3 X143.163 Y151.375 I-.716 J-2.121 E.01385
G1 X173.352 Y181.565 E1.32623
G1 X172.819 Y181.565 E.01658
G1 X142.682 Y151.428 E1.32388
G3 X142.137 Y151.416 I-.165 J-4.864 E.01697
G1 X172.285 Y181.565 E1.32441
G1 X171.751 Y181.565 E.01658
G1 X141.227 Y151.04 E1.34093
; WIPE_START
G1 X141.934 Y151.747 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I1.186 J.275 P1  F60000
M73 P90 R1
G1 X143.742 Y143.949 Z2.6
G1 Z2.2
G1 E.4 F1800
G1 F15000
M204 S8000
G1 X138.228 Y138.435 E.24222
G1 X137.694 Y138.435 E.01658
G1 X142.84 Y143.581 E.22604
G2 X142.298 Y143.573 I-.343 J5.061 E.01683
G1 X137.16 Y138.435 E.2257
G1 X136.627 Y138.435 E.01658
G1 X141.82 Y143.628 E.22812
G2 X141.387 Y143.729 I.29 J2.214 E.01382
G1 X136.093 Y138.435 E.23257
G1 X135.56 Y138.435 E.01658
G1 X140.993 Y143.869 E.23868
G2 X140.631 Y144.041 I.678 J1.891 E.01246
G1 X135.026 Y138.435 E.24624
G1 X134.492 Y138.435 E.01658
G1 X140.299 Y144.242 E.25509
G2 X139.999 Y144.476 I.755 J1.28 E.01184
G1 X133.959 Y138.435 E.26535
G1 X133.435 Y138.435 E.01625
G1 X139.713 Y144.723 E.27601
G2 X139.459 Y145.004 I1.292 J1.424 E.01176
G1 X133.435 Y138.979 E.26464
G1 X133.435 Y139.513 E.01658
G1 X139.232 Y145.309 E.25463
G2 X139.031 Y145.643 I1.559 J1.165 E.0121
G1 X133.435 Y140.047 E.24583
G1 X133.435 Y140.58 E.01658
G1 X138.861 Y146.006 E.23833
G2 X138.723 Y146.402 I1.915 J.886 E.01305
G1 X133.435 Y141.114 E.23229
G1 X133.435 Y141.648 E.01658
G1 X138.624 Y146.837 E.22796
G2 X138.573 Y147.319 I2.385 J.498 E.01509
G1 X133.435 Y142.181 E.2257
G1 X133.435 Y142.715 E.01658
G1 X138.582 Y147.862 E.2261
G2 X138.702 Y148.515 I4.833 J-.549 E.02066
G1 X133.435 Y143.249 E.23137
G1 X133.435 Y143.782 E.01658
G1 X171.218 Y181.565 E1.65977
G1 X170.684 Y181.565 E.01658
G1 X133.435 Y144.316 E1.63633
G1 X133.435 Y144.85 E.01658
G1 X170.15 Y181.565 E1.61288
G1 X169.617 Y181.565 E.01658
G1 X133.435 Y145.383 E1.58944
G1 X133.435 Y145.917 E.01658
G1 X169.083 Y181.565 E1.566
G1 X168.549 Y181.565 E.01658
G1 X133.435 Y146.451 E1.54256
G1 X133.435 Y146.984 E.01658
G1 X168.016 Y181.565 E1.51911
G1 X167.482 Y181.565 E.01658
G1 X133.435 Y147.518 E1.49567
G1 X133.435 Y148.051 E.01658
G1 X166.948 Y181.565 E1.47223
G1 X166.415 Y181.565 E.01658
G1 X133.435 Y148.585 E1.44878
G1 X133.435 Y149.119 E.01658
G1 X165.881 Y181.565 E1.42534
G1 X165.348 Y181.565 E.01658
G1 X133.435 Y149.652 E1.4019
G1 X133.435 Y150.186 E.01658
G1 X164.814 Y181.565 E1.37845
G1 X164.28 Y181.565 E.01658
G1 X133.435 Y150.72 E1.35501
G1 X133.435 Y151.253 E.01658
G1 X163.747 Y181.565 E1.33157
G1 X163.213 Y181.565 E.01658
G1 X133.435 Y151.787 E1.30812
G1 X133.435 Y152.321 E.01658
G1 X162.679 Y181.565 E1.28468
G1 X162.146 Y181.565 E.01658
G1 X133.435 Y152.854 E1.26124
G1 X133.435 Y153.388 E.01658
G1 X161.612 Y181.565 E1.23779
G1 X161.078 Y181.565 E.01658
G1 X133.435 Y153.922 E1.21435
G1 X133.435 Y154.455 E.01658
G1 X160.545 Y181.565 E1.19091
G1 X160.011 Y181.565 E.01658
G1 X133.435 Y154.989 E1.16746
G1 X133.435 Y155.523 E.01658
G1 X159.477 Y181.565 E1.14402
G1 X158.944 Y181.565 E.01658
G1 X133.435 Y156.056 E1.12058
G1 X133.435 Y156.59 E.01658
G1 X158.41 Y181.565 E1.09713
G1 X157.876 Y181.565 E.01658
G1 X133.435 Y157.124 E1.07369
G1 X133.435 Y157.657 E.01658
G1 X157.343 Y181.565 E1.05025
G1 X156.809 Y181.565 E.01658
G1 X133.435 Y158.191 E1.0268
G1 X133.435 Y158.725 E.01658
G1 X156.275 Y181.565 E1.00336
G1 X155.742 Y181.565 E.01658
G1 X133.435 Y159.258 E.97992
G1 X133.435 Y159.792 E.01658
G1 X155.208 Y181.565 E.95647
G1 X154.674 Y181.565 E.01658
G1 X133.435 Y160.326 E.93303
G1 X133.435 Y160.859 E.01658
G1 X154.141 Y181.565 E.90959
G1 X153.607 Y181.565 E.01658
G1 X133.435 Y161.393 E.88614
G1 X133.435 Y161.926 E.01658
G1 X153.073 Y181.565 E.8627
G1 X152.54 Y181.565 E.01658
G1 X133.435 Y162.46 E.83926
G1 X133.435 Y162.994 E.01658
G1 X152.006 Y181.565 E.81581
G1 X151.473 Y181.565 E.01658
G1 X133.435 Y163.527 E.79237
G1 X133.435 Y164.061 E.01658
G1 X150.939 Y181.565 E.76893
G1 X150.405 Y181.565 E.01658
G1 X133.435 Y164.595 E.74548
G1 X133.435 Y165.128 E.01658
G1 X149.872 Y181.565 E.72204
G1 X149.338 Y181.565 E.01658
G1 X133.435 Y165.662 E.6986
G1 X133.435 Y166.196 E.01658
G1 X148.804 Y181.565 E.67515
G1 X148.271 Y181.565 E.01658
G1 X133.435 Y166.729 E.65171
G1 X133.435 Y167.263 E.01658
G1 X147.737 Y181.565 E.62827
G1 X147.203 Y181.565 E.01658
M73 P91 R1
G1 X133.435 Y167.797 E.60482
G1 X133.435 Y168.33 E.01658
G1 X146.67 Y181.565 E.58138
G1 X146.136 Y181.565 E.01658
G1 X133.435 Y168.864 E.55794
G1 X133.435 Y169.398 E.01658
G1 X145.602 Y181.565 E.5345
G1 X145.069 Y181.565 E.01658
G1 X133.435 Y169.931 E.51105
G1 X133.435 Y170.465 E.01658
G1 X144.535 Y181.565 E.48761
G1 X144.001 Y181.565 E.01658
G1 X133.435 Y170.999 E.46417
G1 X133.435 Y171.532 E.01658
G1 X143.468 Y181.565 E.44072
G1 X142.934 Y181.565 E.01658
G1 X133.435 Y172.066 E.41728
G1 X133.435 Y172.6 E.01658
G1 X142.4 Y181.565 E.39384
G1 X141.867 Y181.565 E.01658
G1 X133.435 Y173.133 E.37039
G1 X133.435 Y173.667 E.01658
G1 X141.333 Y181.565 E.34695
G1 X140.799 Y181.565 E.01658
G1 X133.435 Y174.201 E.32351
G1 X133.435 Y174.734 E.01658
G1 X140.266 Y181.565 E.30006
G1 X139.732 Y181.565 E.01658
G1 X133.435 Y175.268 E.27662
G1 X133.435 Y175.801 E.01658
G1 X139.199 Y181.565 E.25318
G1 X138.665 Y181.565 E.01658
G1 X133.435 Y176.335 E.22973
G1 X133.435 Y176.869 E.01658
G1 X138.131 Y181.565 E.20629
G1 X137.598 Y181.565 E.01658
G1 X133.435 Y177.402 E.18285
G1 X133.435 Y177.936 E.01658
G1 X137.064 Y181.565 E.1594
G1 X136.53 Y181.565 E.01658
G1 X133.435 Y178.47 E.13596
G1 X133.435 Y179.003 E.01658
G1 X135.997 Y181.565 E.11252
G1 X135.463 Y181.565 E.01658
G1 X133.435 Y179.537 E.08907
G1 X133.435 Y180.071 E.01658
G1 X134.929 Y181.565 E.06563
G1 X134.396 Y181.565 E.01658
G1 X133.435 Y180.604 E.04219
G1 X133.435 Y181.138 E.01658
G1 X134.032 Y181.734 E.0262
; WIPE_START
G1 X133.435 Y181.138 E-.32048
G1 X133.435 Y180.981 E-.05953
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
    

    

    
        M9711 M0 E0 U175 V250 Z2.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 12/12
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
M106 S175.95
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X209.884 Y170.354 F60000
G1 Z2.4
G1 E.4 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X210.059 Y170.562 E.00843
G3 X207.42 Y169.291 I-2.559 J1.938 E.53157
G1 X207.58 Y169.291 E.00497
G3 X209.845 Y170.308 I-.08 J3.209 E.07914
; COOLING_NODE: 1
; WIPE_START
M204 S8000
G1 X210.059 Y170.562 E-.126
G1 X210.239 Y170.826 E-.12158
G1 X210.392 Y171.107 E-.1216
G1 X210.403 Y171.133 E-.01081
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I.436 J-1.136 P1  F60000
G1 X141.179 Y144.574 Z2.8
G1 Z2.4
G1 E.4 F1800
G1 F12000
M204 S5000
G1 X141.18 Y144.574 E.00003
G3 X142.42 Y144.291 I1.32 J2.925 E.03975
G1 X142.58 Y144.291 E.00497
G3 X140.895 Y144.72 I-.08 J3.209 E.57132
G1 X141.126 Y144.602 E.00804
; COOLING_NODE: 2
; WIPE_START
M204 S8000
G1 X141.18 Y144.574 E-.0232
G1 X141.478 Y144.457 E-.12155
G1 X141.786 Y144.37 E-.12161
G1 X142.08 Y144.318 E-.11364
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.548 J1.086 P1  F60000
G1 X217.29 Y182.29 Z2.8
G1 Z2.4
G1 E.4 F1800
G1 F12000
M204 S5000
G1 X132.71 Y182.29 E2.62543
G1 X132.71 Y137.71 E1.3838
G1 X217.29 Y137.71 E2.62543
G1 X217.29 Y182.23 E1.38194
M204 S10000
G1 X217.083 Y181.642 F60000
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X216.642 Y182.083 E.01936
G1 X216.508 Y182.216
G1 X215.975 Y182.216
G1 X216.108 Y182.083
G1 X217.083 Y181.108 E.04277
G1 X217.216 Y180.975
G1 X217.216 Y180.441
G1 X217.083 Y180.575
G1 X215.575 Y182.083 E.06618
G1 X215.441 Y182.216
G1 X214.908 Y182.216
G1 X215.042 Y182.083
G1 X217.083 Y180.042 E.08959
G1 X217.216 Y179.908
G1 X217.216 Y179.375
G1 X217.083 Y179.509
G1 X214.509 Y182.083 E.113
G1 X214.375 Y182.216
G1 X213.842 Y182.216
G1 X213.975 Y182.083
G1 X217.083 Y178.975 E.13641
G1 X217.216 Y178.842
G1 X217.216 Y178.308
G1 X217.083 Y178.442
G1 X213.442 Y182.083 E.15982
G1 X213.308 Y182.216
G1 X212.775 Y182.216
G1 X212.909 Y182.083
G1 X217.083 Y177.909 E.18322
G1 X217.216 Y177.775
G1 X217.216 Y177.242
G1 X217.083 Y177.376
G1 X212.376 Y182.083 E.20663
G1 X212.242 Y182.216
G1 X211.709 Y182.216
G1 X211.842 Y182.083
G1 X217.083 Y176.842 E.23004
G1 X217.216 Y176.709
G1 X217.216 Y176.175
G1 X217.083 Y176.309
G1 X211.309 Y182.083 E.25345
G1 X211.175 Y182.216
G1 X210.642 Y182.216
G1 X210.776 Y182.083
G1 X217.083 Y175.776 E.27686
G1 X217.216 Y175.642
G1 X217.216 Y175.109
G1 X217.083 Y175.242
G1 X210.242 Y182.083 E.30027
G1 X210.109 Y182.216
G1 X209.576 Y182.216
G1 X209.709 Y182.083
G1 X217.083 Y174.709 E.32368
G1 X217.216 Y174.576
G1 X217.216 Y174.042
G1 X217.083 Y174.176
G1 X209.176 Y182.083 E.34709
G1 X209.042 Y182.216
G1 X208.509 Y182.216
G1 X208.643 Y182.083
G1 X217.083 Y173.643 E.3705
G1 X217.216 Y173.509
G1 X217.216 Y172.976
G1 X217.083 Y173.109
G1 X208.109 Y182.083 E.39391
G1 X207.976 Y182.216
G1 X207.443 Y182.216
G1 X207.576 Y182.083
G1 X217.083 Y172.576 E.41732
G1 X217.216 Y172.443
G1 X217.216 Y171.909
G1 X217.083 Y172.043
G1 X207.043 Y182.083 E.44072
G1 X206.909 Y182.216
G1 X206.376 Y182.216
G1 X206.51 Y182.083
G1 X217.083 Y171.51 E.46413
G1 X217.216 Y171.376
G1 X217.216 Y170.843
G1 X217.083 Y170.976
G1 X205.976 Y182.083 E.48754
G1 X205.843 Y182.216
G1 X205.31 Y182.216
G1 X205.443 Y182.083
G1 X217.083 Y170.443 E.51095
G1 X217.216 Y170.31
G1 X217.216 Y169.776
G1 X217.083 Y169.91
G1 X204.91 Y182.083 E.53436
G1 X204.776 Y182.216
G1 X204.243 Y182.216
G1 X204.377 Y182.083
G1 X217.083 Y169.377 E.55777
G1 X217.216 Y169.243
G1 X217.216 Y168.71
G1 X217.083 Y168.843
G1 X203.843 Y182.083 E.58118
G1 X203.71 Y182.216
G1 X203.176 Y182.216
G1 X203.31 Y182.083
G1 X217.083 Y168.31 E.60459
G1 X217.216 Y168.177
G1 X217.216 Y167.643
G1 X217.083 Y167.777
G1 X202.777 Y182.083 E.628
G1 X202.643 Y182.216
G1 X202.11 Y182.216
G1 X202.244 Y182.083
G1 X208.586 Y175.74 E.27841
G1 X208.719 Y175.607
G1 X208.034 Y175.759
G1 X207.9 Y175.893
G1 X201.71 Y182.083 E.27171
G1 X201.577 Y182.216
G1 X201.043 Y182.216
G1 X201.177 Y182.083
G1 X207.349 Y175.911 E.27093
G1 X207.483 Y175.777
G1 X207.003 Y175.724
G1 X206.869 Y175.857
G1 X200.644 Y182.083 E.27328
G1 X200.51 Y182.216
G1 X199.977 Y182.216
G1 X200.111 Y182.083
G1 X206.446 Y175.747 E.27813
G1 X206.58 Y175.613
G1 X206.197 Y175.463
G1 X206.063 Y175.597
G1 X199.577 Y182.083 E.28472
G1 X199.444 Y182.216
G1 X198.91 Y182.216
G1 X199.044 Y182.083
G1 X205.715 Y175.411 E.29286
G1 X205.849 Y175.278
G1 X205.533 Y175.06
G1 X205.4 Y175.194
G1 X198.511 Y182.083 E.3024
G1 X198.377 Y182.216
G1 X197.844 Y182.216
G1 X197.978 Y182.083
G1 X205.114 Y174.947 E.31326
G1 X205.247 Y174.813
G1 X204.993 Y174.534
G1 X204.86 Y174.667
G1 X197.444 Y182.083 E.32552
G1 X197.311 Y182.216
G1 X196.777 Y182.216
G1 X196.911 Y182.083
G1 X204.635 Y174.358 E.33908
G1 X204.769 Y174.225
G1 X204.576 Y173.884
G1 X204.442 Y174.018
G1 X196.378 Y182.083 E.35402
G1 X196.244 Y182.216
G1 X195.711 Y182.216
G1 X195.845 Y182.083
G1 X204.284 Y173.643 E.37046
G1 X204.417 Y173.51
G1 X204.297 Y173.097
G1 X204.164 Y173.23
G1 X195.311 Y182.083 E.3886
G1 X195.178 Y182.216
G1 X194.644 Y182.216
G1 X194.778 Y182.083
M73 P92 R1
G1 X204.096 Y172.765 E.40902
G1 X204.229 Y172.631
G1 X204.229 Y172.098
G1 X204.096 Y172.232
G1 X194.245 Y182.083 E.43244
G1 X194.111 Y182.216
G1 X193.578 Y182.216
G1 X193.711 Y182.083
G1 X204.22 Y171.575 E.46128
G1 X204.353 Y171.441
G1 X204.805 Y170.456
G1 X204.671 Y170.59
G1 X193.178 Y182.083 E.50451
; WIPE_START
M204 S8000
G1 X193.885 Y181.376 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I.633 J1.039 P1  F60000
G1 X217.083 Y167.244 Z2.8
G1 Z2.4
G1 E.4 F1800
G1 F12000
M204 S2000
G1 X210.733 Y173.593 E.27873
G1 X210.6 Y173.727
G1 X210.758 Y173.035
G1 X210.891 Y172.902
G1 X217.083 Y166.71 E.27178
G1 X217.216 Y166.577
G1 X217.216 Y166.043
G1 X217.083 Y166.177
G1 X210.91 Y172.35 E.27096
G1 X210.777 Y172.483
G1 X210.723 Y172.003
G1 X210.857 Y171.869
G1 X217.083 Y165.644 E.27329
G1 X217.216 Y165.51
G1 X217.216 Y164.977
G1 X217.083 Y165.111
G1 X210.748 Y171.445 E.27806
G1 X210.615 Y171.578
G1 X210.463 Y171.197
G1 X210.597 Y171.063
G1 X217.083 Y164.577 E.28472
G1 X217.216 Y164.444
G1 X217.216 Y163.91
G1 X217.083 Y164.044
G1 X210.41 Y170.716 E.2929
G1 X210.277 Y170.85
G1 X210.059 Y170.535
G1 X210.192 Y170.401
G1 X217.083 Y163.511 E.30247
G1 X217.216 Y163.377
G1 X217.216 Y162.844
G1 X217.083 Y162.978
G1 X209.944 Y170.116 E.31336
G1 X209.811 Y170.25
G1 X209.533 Y169.994
G1 X209.667 Y169.86
G1 X217.083 Y162.444 E.32553
G1 X217.216 Y162.311
G1 X217.216 Y161.777
G1 X217.083 Y161.911
G1 X209.36 Y169.633 E.339
G1 X209.227 Y169.767
G1 X208.886 Y169.574
G1 X209.02 Y169.441
G1 X217.083 Y161.378 E.35395
G1 X217.216 Y161.244
G1 X217.216 Y160.711
G1 X217.083 Y160.845
G1 X208.644 Y169.283 E.37045
G1 X208.51 Y169.417
G1 X208.095 Y169.299
G1 X208.229 Y169.165
G1 X217.083 Y160.311 E.38867
G1 X217.216 Y160.178
G1 X217.216 Y159.644
G1 X217.083 Y159.778
G1 X207.767 Y169.093 E.40893
G1 X207.634 Y169.227
G1 X207.097 Y169.231
G1 X207.23 Y169.097
G1 X217.083 Y159.245 E.4325
G1 X217.216 Y159.111
G1 X217.216 Y158.578
G1 X217.083 Y158.712
G1 X206.582 Y169.212 E.46097
G1 X206.448 Y169.346
G1 X205.459 Y169.802
G1 X205.592 Y169.669
G1 X217.083 Y158.178 E.50441
G1 X217.216 Y158.045
G1 X217.216 Y157.511
G1 X217.083 Y157.645
G1 X192.645 Y182.083 E1.07277
G1 X192.511 Y182.216
G1 X191.978 Y182.216
G1 X192.112 Y182.083
G1 X217.083 Y157.112 E1.09618
G1 X217.216 Y156.978
G1 X217.216 Y156.445
G1 X217.083 Y156.578
G1 X191.578 Y182.083 E1.11959
G1 X191.445 Y182.216
G1 X190.912 Y182.216
G1 X191.045 Y182.083
G1 X217.083 Y156.045 E1.143
G1 X217.216 Y155.912
G1 X217.216 Y155.378
G1 X217.083 Y155.512
G1 X190.512 Y182.083 E1.16641
G1 X190.378 Y182.216
G1 X189.845 Y182.216
G1 X189.979 Y182.083
G1 X217.083 Y154.979 E1.18982
G1 X217.216 Y154.845
G1 X217.216 Y154.312
G1 X217.083 Y154.445
G1 X189.445 Y182.083 E1.21322
G1 X189.312 Y182.216
G1 X188.779 Y182.216
G1 X188.912 Y182.083
G1 X217.083 Y153.912 E1.23663
G1 X217.216 Y153.779
G1 X217.216 Y153.245
G1 X217.083 Y153.379
G1 X188.379 Y182.083 E1.26004
G1 X188.245 Y182.216
G1 X187.712 Y182.216
G1 X187.846 Y182.083
G1 X217.083 Y152.846 E1.28345
G1 X217.216 Y152.712
G1 X217.216 Y152.179
G1 X217.083 Y152.312
G1 X187.312 Y182.083 E1.30686
G1 X187.179 Y182.216
G1 X186.646 Y182.216
G1 X186.779 Y182.083
G1 X217.083 Y151.779 E1.33027
G1 X217.216 Y151.646
G1 X217.216 Y151.112
G1 X217.083 Y151.246
G1 X186.246 Y182.083 E1.35368
G1 X186.112 Y182.216
G1 X185.579 Y182.216
G1 X185.713 Y182.083
G1 X217.083 Y150.713 E1.37709
G1 X217.216 Y150.579
G1 X217.216 Y150.046
G1 X217.083 Y150.179
G1 X185.179 Y182.083 E1.4005
G1 X185.046 Y182.216
G1 X184.512 Y182.216
G1 X184.646 Y182.083
G1 X217.083 Y149.646 E1.42391
G1 X217.216 Y149.512
G1 X217.216 Y148.979
G1 X217.083 Y149.113
G1 X184.113 Y182.083 E1.44731
G1 X183.979 Y182.216
G1 X183.446 Y182.216
G1 X183.58 Y182.083
G1 X217.083 Y148.58 E1.47072
G1 X217.216 Y148.446
G1 X217.216 Y147.913
G1 X217.083 Y148.046
G1 X183.046 Y182.083 E1.49413
G1 X182.913 Y182.216
G1 X182.379 Y182.216
G1 X182.513 Y182.083
G1 X217.083 Y147.513 E1.51754
G1 X217.216 Y147.379
G1 X217.216 Y146.846
G1 X217.083 Y146.98
G1 X181.98 Y182.083 E1.54095
G1 X181.846 Y182.216
G1 X181.313 Y182.216
G1 X181.447 Y182.083
G1 X217.083 Y146.447 E1.56436
G1 X217.216 Y146.313
G1 X217.216 Y145.78
G1 X217.083 Y145.913
G1 X180.913 Y182.083 E1.58777
G1 X180.78 Y182.216
G1 X180.246 Y182.216
G1 X180.38 Y182.083
G1 X217.083 Y145.38 E1.61118
G1 X217.216 Y145.246
G1 X217.216 Y144.713
G1 X217.083 Y144.847
M73 P93 R1
G1 X179.847 Y182.083 E1.63459
G1 X179.713 Y182.216
G1 X179.18 Y182.216
G1 X179.314 Y182.083
G1 X217.083 Y144.314 E1.658
G1 X217.216 Y144.18
G1 X217.216 Y143.647
G1 X217.083 Y143.78
G1 X178.78 Y182.083 E1.68141
G1 X178.647 Y182.216
G1 X178.113 Y182.216
G1 X178.247 Y182.083
G1 X217.083 Y143.247 E1.70481
G1 X217.216 Y143.113
G1 X217.216 Y142.58
G1 X217.083 Y142.714
G1 X177.714 Y182.083 E1.72822
G1 X177.58 Y182.216
G1 X177.047 Y182.216
G1 X177.181 Y182.083
G1 X217.083 Y142.181 E1.75163
G1 X217.216 Y142.047
G1 X217.216 Y141.514
G1 X217.083 Y141.647
G1 X176.647 Y182.083 E1.77504
G1 X176.514 Y182.216
G1 X175.98 Y182.216
G1 X176.114 Y182.083
G1 X217.083 Y141.114 E1.79845
G1 X217.216 Y140.98
G1 X217.216 Y140.447
G1 X217.083 Y140.581
G1 X175.581 Y182.083 E1.82186
G1 X175.447 Y182.216
G1 X174.914 Y182.216
G1 X175.047 Y182.083
G1 X217.083 Y140.047 E1.84527
G1 X217.216 Y139.914
G1 X217.216 Y139.381
G1 X217.083 Y139.514
G1 X174.514 Y182.083 E1.86868
G1 X174.381 Y182.216
G1 X173.847 Y182.216
G1 X173.981 Y182.083
G1 X217.083 Y138.981 E1.89209
G1 X217.216 Y138.847
G1 X217.216 Y138.314
G1 X217.083 Y138.448
G1 X173.448 Y182.083 E1.9155
G1 X173.314 Y182.216
G1 X172.781 Y182.216
G1 X172.914 Y182.083
G1 X217.08 Y137.917 E1.93878
G1 X217.213 Y137.784
G1 X216.68 Y137.784
G1 X216.546 Y137.917
G1 X172.381 Y182.083 E1.93878
G1 X172.248 Y182.216
G1 X171.714 Y182.216
G1 X171.848 Y182.083
G1 X216.013 Y137.917 E1.93878
G1 X216.147 Y137.784
G1 X215.614 Y137.784
G1 X215.48 Y137.917
G1 X171.315 Y182.083 E1.93878
G1 X171.181 Y182.216
G1 X170.648 Y182.216
G1 X170.781 Y182.083
G1 X214.947 Y137.917 E1.93878
G1 X215.08 Y137.784
G1 X214.547 Y137.784
G1 X214.413 Y137.917
G1 X170.248 Y182.083 E1.93878
G1 X170.115 Y182.216
G1 X169.581 Y182.216
G1 X169.715 Y182.083
G1 X213.88 Y137.917 E1.93878
G1 X214.014 Y137.784
G1 X213.481 Y137.784
G1 X213.347 Y137.917
G1 X169.182 Y182.083 E1.93878
G1 X169.048 Y182.216
G1 X168.515 Y182.216
G1 X168.648 Y182.083
G1 X212.814 Y137.917 E1.93878
G1 X212.947 Y137.784
G1 X212.414 Y137.784
G1 X212.28 Y137.917
G1 X168.115 Y182.083 E1.93878
G1 X167.981 Y182.216
G1 X167.448 Y182.216
G1 X167.582 Y182.083
G1 X211.747 Y137.917 E1.93878
G1 X211.881 Y137.784
G1 X211.348 Y137.784
G1 X211.214 Y137.917
G1 X167.049 Y182.083 E1.93878
G1 X166.915 Y182.216
G1 X166.382 Y182.216
G1 X166.515 Y182.083
G1 X210.681 Y137.917 E1.93878
G1 X210.814 Y137.784
G1 X210.281 Y137.784
G1 X210.147 Y137.917
G1 X165.982 Y182.083 E1.93878
G1 X165.848 Y182.216
G1 X165.315 Y182.216
G1 X165.449 Y182.083
M73 P94 R1
G1 X209.614 Y137.917 E1.93878
G1 X209.748 Y137.784
G1 X209.214 Y137.784
G1 X209.081 Y137.917
G1 X164.916 Y182.083 E1.93878
G1 X164.782 Y182.216
G1 X164.249 Y182.216
G1 X164.382 Y182.083
G1 X208.548 Y137.917 E1.93878
G1 X208.681 Y137.784
G1 X208.148 Y137.784
G1 X208.014 Y137.917
M73 P94 R0
G1 X163.849 Y182.083 E1.93878
G1 X163.715 Y182.216
G1 X163.182 Y182.216
G1 X163.316 Y182.083
G1 X207.481 Y137.917 E1.93878
G1 X207.615 Y137.784
G1 X207.081 Y137.784
G1 X206.948 Y137.917
G1 X162.783 Y182.083 E1.93878
G1 X162.649 Y182.216
G1 X162.116 Y182.216
G1 X162.249 Y182.083
G1 X206.415 Y137.917 E1.93878
G1 X206.548 Y137.784
G1 X206.015 Y137.784
G1 X205.881 Y137.917
G1 X161.716 Y182.083 E1.93878
G1 X161.582 Y182.216
G1 X161.049 Y182.216
G1 X161.183 Y182.083
G1 X205.348 Y137.917 E1.93878
G1 X205.482 Y137.784
G1 X204.948 Y137.784
G1 X204.815 Y137.917
G1 X160.65 Y182.083 E1.93878
G1 X160.516 Y182.216
G1 X159.983 Y182.216
G1 X160.116 Y182.083
G1 X204.282 Y137.917 E1.93878
G1 X204.415 Y137.784
G1 X203.882 Y137.784
G1 X203.748 Y137.917
G1 X159.583 Y182.083 E1.93878
G1 X159.449 Y182.216
G1 X158.916 Y182.216
G1 X159.05 Y182.083
G1 X203.215 Y137.917 E1.93878
G1 X203.349 Y137.784
G1 X202.815 Y137.784
G1 X202.682 Y137.917
G1 X158.516 Y182.083 E1.93878
G1 X158.383 Y182.216
G1 X157.85 Y182.216
G1 X157.983 Y182.083
G1 X202.149 Y137.917 E1.93878
G1 X202.282 Y137.784
G1 X201.749 Y137.784
G1 X201.615 Y137.917
G1 X157.45 Y182.083 E1.93878
G1 X157.316 Y182.216
G1 X156.783 Y182.216
G1 X156.917 Y182.083
G1 X201.082 Y137.917 E1.93878
G1 X201.216 Y137.784
G1 X200.682 Y137.784
G1 X200.549 Y137.917
G1 X156.383 Y182.083 E1.93878
G1 X156.25 Y182.216
G1 X155.717 Y182.216
G1 X155.85 Y182.083
G1 X200.015 Y137.917 E1.93878
G1 X200.149 Y137.784
G1 X199.616 Y137.784
G1 X199.482 Y137.917
G1 X155.317 Y182.083 E1.93878
G1 X155.183 Y182.216
G1 X154.65 Y182.216
G1 X154.784 Y182.083
G1 X198.949 Y137.917 E1.93878
G1 X199.083 Y137.784
G1 X198.549 Y137.784
G1 X198.416 Y137.917
G1 X154.25 Y182.083 E1.93878
G1 X154.117 Y182.216
G1 X153.584 Y182.216
G1 X153.717 Y182.083
G1 X197.882 Y137.917 E1.93878
G1 X198.016 Y137.784
G1 X197.483 Y137.784
G1 X197.349 Y137.917
G1 X153.184 Y182.083 E1.93878
G1 X153.05 Y182.216
G1 X152.517 Y182.216
G1 X152.651 Y182.083
G1 X196.816 Y137.917 E1.93878
G1 X196.95 Y137.784
G1 X196.416 Y137.784
G1 X196.283 Y137.917
G1 X152.117 Y182.083 E1.93878
G1 X151.984 Y182.216
M73 P95 R0
G1 X151.451 Y182.216
G1 X151.584 Y182.083
G1 X195.749 Y137.917 E1.93878
G1 X195.883 Y137.784
G1 X195.35 Y137.784
G1 X195.216 Y137.917
G1 X151.051 Y182.083 E1.93878
G1 X150.917 Y182.216
G1 X150.384 Y182.216
G1 X150.518 Y182.083
G1 X194.683 Y137.917 E1.93878
G1 X194.817 Y137.784
G1 X194.283 Y137.784
G1 X194.15 Y137.917
G1 X149.984 Y182.083 E1.93878
G1 X149.851 Y182.216
G1 X149.317 Y182.216
G1 X149.451 Y182.083
G1 X193.616 Y137.917 E1.93878
G1 X193.75 Y137.784
G1 X193.217 Y137.784
G1 X193.083 Y137.917
G1 X148.918 Y182.083 E1.93878
G1 X148.784 Y182.216
G1 X148.251 Y182.216
G1 X148.385 Y182.083
G1 X192.55 Y137.917 E1.93878
G1 X192.684 Y137.784
G1 X192.15 Y137.784
G1 X192.017 Y137.917
G1 X147.851 Y182.083 E1.93878
G1 X147.718 Y182.216
G1 X147.184 Y182.216
G1 X147.318 Y182.083
G1 X191.483 Y137.917 E1.93878
G1 X191.617 Y137.784
G1 X191.084 Y137.784
G1 X190.95 Y137.917
G1 X146.785 Y182.083 E1.93878
G1 X146.651 Y182.216
G1 X146.118 Y182.216
G1 X146.252 Y182.083
G1 X190.417 Y137.917 E1.93878
G1 X190.55 Y137.784
G1 X190.017 Y137.784
G1 X189.884 Y137.917
G1 X145.718 Y182.083 E1.93878
G1 X145.585 Y182.216
G1 X145.051 Y182.216
G1 X145.185 Y182.083
G1 X189.35 Y137.917 E1.93878
G1 X189.484 Y137.784
G1 X188.951 Y137.784
G1 X188.817 Y137.917
G1 X144.652 Y182.083 E1.93878
G1 X144.518 Y182.216
G1 X143.985 Y182.216
G1 X144.119 Y182.083
G1 X188.284 Y137.917 E1.93878
G1 X188.417 Y137.784
G1 X187.884 Y137.784
G1 X187.751 Y137.917
G1 X143.585 Y182.083 E1.93878
G1 X143.452 Y182.216
G1 X142.918 Y182.216
G1 X143.052 Y182.083
G1 X187.217 Y137.917 E1.93878
G1 X187.351 Y137.784
G1 X186.818 Y137.784
G1 X186.684 Y137.917
G1 X142.519 Y182.083 E1.93878
G1 X142.385 Y182.216
G1 X141.852 Y182.216
G1 X141.986 Y182.083
G1 X186.151 Y137.917 E1.93878
G1 X186.284 Y137.784
G1 X185.751 Y137.784
G1 X185.618 Y137.917
G1 X141.452 Y182.083 E1.93878
G1 X141.319 Y182.216
G1 X140.785 Y182.216
G1 X140.919 Y182.083
G1 X185.084 Y137.917 E1.93878
G1 X185.218 Y137.784
G1 X184.685 Y137.784
G1 X184.551 Y137.917
G1 X140.386 Y182.083 E1.93878
G1 X140.252 Y182.216
G1 X139.719 Y182.216
G1 X139.852 Y182.083
G1 X184.018 Y137.917 E1.93878
G1 X184.151 Y137.784
G1 X183.618 Y137.784
G1 X183.484 Y137.917
G1 X139.319 Y182.083 E1.93878
G1 X139.186 Y182.216
G1 X138.652 Y182.216
G1 X138.786 Y182.083
G1 X182.951 Y137.917 E1.93878
G1 X183.085 Y137.784
G1 X182.552 Y137.784
G1 X182.418 Y137.917
M73 P96 R0
G1 X138.253 Y182.083 E1.93878
G1 X138.119 Y182.216
G1 X137.586 Y182.216
G1 X137.719 Y182.083
G1 X181.885 Y137.917 E1.93878
G1 X182.018 Y137.784
G1 X181.485 Y137.784
G1 X181.351 Y137.917
G1 X137.186 Y182.083 E1.93878
G1 X137.053 Y182.216
G1 X136.519 Y182.216
G1 X136.653 Y182.083
G1 X180.818 Y137.917 E1.93878
G1 X180.952 Y137.784
G1 X180.419 Y137.784
G1 X180.285 Y137.917
G1 X136.12 Y182.083 E1.93878
G1 X135.986 Y182.216
G1 X135.453 Y182.216
G1 X135.586 Y182.083
G1 X179.752 Y137.917 E1.93878
G1 X179.885 Y137.784
G1 X179.352 Y137.784
G1 X179.218 Y137.917
G1 X135.053 Y182.083 E1.93878
G1 X134.92 Y182.216
G1 X134.386 Y182.216
G1 X134.52 Y182.083
G1 X178.685 Y137.917 E1.93878
G1 X178.819 Y137.784
G1 X178.286 Y137.784
G1 X178.152 Y137.917
G1 X133.987 Y182.083 E1.93878
G1 X133.853 Y182.216
G1 X133.32 Y182.216
G1 X133.453 Y182.083
G1 X177.619 Y137.917 E1.93878
G1 X177.752 Y137.784
G1 X177.219 Y137.784
G1 X177.085 Y137.917
G1 X132.92 Y182.083 E1.93878
G1 X132.786 Y182.216
G1 X132.784 Y181.686
G1 X132.917 Y181.552
G1 X176.552 Y137.917 E1.91549
G1 X176.686 Y137.784
G1 X176.153 Y137.784
G1 X176.019 Y137.917
G1 X132.917 Y181.019 E1.89208
G1 X132.784 Y181.153
G1 X132.784 Y180.619
G1 X132.917 Y180.486
G1 X175.486 Y137.917 E1.86867
G1 X175.619 Y137.784
G1 X175.086 Y137.784
G1 X174.952 Y137.917
G1 X132.917 Y179.952 E1.84526
G1 X132.784 Y180.086
G1 X132.784 Y179.553
G1 X132.917 Y179.419
G1 X174.419 Y137.917 E1.82185
G1 X174.553 Y137.784
G1 X174.019 Y137.784
G1 X173.886 Y137.917
G1 X132.917 Y178.886 E1.79845
G1 X132.784 Y179.019
G1 X132.784 Y178.486
G1 X132.917 Y178.353
G1 X173.353 Y137.917 E1.77504
G1 X173.486 Y137.784
G1 X172.953 Y137.784
G1 X172.819 Y137.917
G1 X132.917 Y177.819 E1.75163
G1 X132.784 Y177.953
G1 X132.784 Y177.42
G1 X132.917 Y177.286
G1 X172.286 Y137.917 E1.72822
G1 X172.42 Y137.784
G1 X171.886 Y137.784
G1 X171.753 Y137.917
G1 X132.917 Y176.753 E1.70481
G1 X132.784 Y176.886
G1 X132.784 Y176.353
G1 X132.917 Y176.22
G1 X171.22 Y137.917 E1.6814
G1 X171.353 Y137.784
G1 X170.82 Y137.784
G1 X170.686 Y137.917
G1 X132.917 Y175.686 E1.65799
G1 X132.784 Y175.82
G1 X132.784 Y175.287
G1 X132.917 Y175.153
G1 X170.153 Y137.917 E1.63458
G1 X170.287 Y137.784
G1 X169.753 Y137.784
G1 X169.62 Y137.917
G1 X132.917 Y174.62 E1.61117
G1 X132.784 Y174.753
G1 X132.784 Y174.22
G1 X132.917 Y174.087
G1 X169.087 Y137.917 E1.58776
G1 X169.22 Y137.784
G1 X168.687 Y137.784
G1 X168.553 Y137.917
G1 X132.917 Y173.553 E1.56435
G1 X132.784 Y173.687
G1 X132.784 Y173.154
G1 X132.917 Y173.02
G1 X168.02 Y137.917 E1.54095
G1 X168.154 Y137.784
G1 X167.62 Y137.784
G1 X167.487 Y137.917
M73 P97 R0
G1 X132.917 Y172.487 E1.51754
G1 X132.784 Y172.62
G1 X132.784 Y172.087
G1 X132.917 Y171.954
G1 X166.954 Y137.917 E1.49413
G1 X167.087 Y137.784
G1 X166.554 Y137.784
G1 X166.42 Y137.917
G1 X132.917 Y171.42 E1.47072
G1 X132.784 Y171.554
G1 X132.784 Y171.021
G1 X132.917 Y170.887
G1 X165.887 Y137.917 E1.44731
G1 X166.021 Y137.784
G1 X165.487 Y137.784
G1 X165.354 Y137.917
G1 X132.917 Y170.354 E1.4239
G1 X132.784 Y170.487
G1 X132.784 Y169.954
G1 X132.917 Y169.82
G1 X164.82 Y137.917 E1.40049
G1 X164.954 Y137.784
G1 X164.421 Y137.784
G1 X164.287 Y137.917
G1 X132.917 Y169.287 E1.37708
G1 X132.784 Y169.421
G1 X132.784 Y168.888
G1 X132.917 Y168.754
G1 X163.754 Y137.917 E1.35367
G1 X163.888 Y137.784
G1 X163.354 Y137.784
G1 X163.221 Y137.917
G1 X132.917 Y168.221 E1.33026
G1 X132.784 Y168.354
G1 X132.784 Y167.821
G1 X132.917 Y167.687
G1 X162.687 Y137.917 E1.30685
G1 X162.821 Y137.784
G1 X162.288 Y137.784
G1 X162.154 Y137.917
G1 X132.917 Y167.154 E1.28345
G1 X132.784 Y167.288
G1 X132.784 Y166.755
G1 X132.917 Y166.621
G1 X161.621 Y137.917 E1.26004
G1 X161.755 Y137.784
G1 X161.221 Y137.784
G1 X161.088 Y137.917
G1 X132.917 Y166.088 E1.23663
G1 X132.784 Y166.221
G1 X132.784 Y165.688
G1 X132.917 Y165.554
G1 X160.554 Y137.917 E1.21322
G1 X160.688 Y137.784
G1 X160.155 Y137.784
G1 X160.021 Y137.917
G1 X132.917 Y165.021 E1.18981
G1 X132.784 Y165.155
G1 X132.784 Y164.622
G1 X132.917 Y164.488
G1 X159.488 Y137.917 E1.1664
G1 X159.622 Y137.784
G1 X159.088 Y137.784
G1 X158.955 Y137.917
G1 X132.917 Y163.955 E1.14299
G1 X132.784 Y164.088
G1 X132.784 Y163.555
G1 X132.917 Y163.421
G1 X158.421 Y137.917 E1.11958
G1 X158.555 Y137.784
G1 X158.022 Y137.784
G1 X157.888 Y137.917
G1 X132.917 Y162.888 E1.09617
G1 X132.784 Y163.022
G1 X132.784 Y162.489
G1 X132.917 Y162.355
G1 X157.355 Y137.917 E1.07276
G1 X157.489 Y137.784
G1 X156.955 Y137.784
G1 X156.822 Y137.917
G1 X145.34 Y149.399 E.50404
G1 X145.206 Y149.533
G1 X145.655 Y148.55
G1 X145.789 Y148.417
G1 X156.288 Y137.917 E.46091
G1 X156.422 Y137.784
G1 X155.889 Y137.784
G1 X155.755 Y137.917
G1 X145.904 Y147.768 E.43243
G1 X145.771 Y147.902
G1 X145.771 Y147.368
G1 X145.904 Y147.235
G1 X155.222 Y137.917 E.40902
G1 X155.355 Y137.784
G1 X154.822 Y137.784
G1 X154.689 Y137.917
G1 X145.836 Y146.77 E.3886
G1 X145.703 Y146.903
G1 X145.583 Y146.49
G1 X145.716 Y146.356
G1 X154.155 Y137.917 E.37046
G1 X154.289 Y137.784
G1 X153.756 Y137.784
G1 X153.622 Y137.917
G1 X145.558 Y145.982 E.35402
G1 X145.424 Y146.116
G1 X145.231 Y145.775
G1 X145.365 Y145.642
G1 X153.089 Y137.917 E.33908
G1 X153.222 Y137.784
G1 X152.689 Y137.784
G1 X152.556 Y137.917
G1 X145.14 Y145.333 E.32551
G1 X145.007 Y145.466
G1 X144.753 Y145.187
G1 X144.886 Y145.053
G1 X152.022 Y137.917 E.31326
G1 X152.156 Y137.784
G1 X151.623 Y137.784
G1 X151.489 Y137.917
G1 X144.6 Y144.806 E.3024
G1 X144.467 Y144.94
G1 X144.151 Y144.722
G1 X144.284 Y144.589
G1 X150.956 Y137.917 E.29286
G1 X151.089 Y137.784
G1 X150.556 Y137.784
G1 X150.423 Y137.917
G1 X143.937 Y144.403 E.28472
G1 X143.803 Y144.537
G1 X143.42 Y144.387
G1 X143.554 Y144.253
G1 X149.889 Y137.917 E.27812
G1 X150.023 Y137.784
G1 X149.49 Y137.784
G1 X149.356 Y137.917
G1 X143.131 Y144.143 E.27328
G1 X142.997 Y144.276
G1 X142.517 Y144.223
G1 X142.651 Y144.089
G1 X148.823 Y137.917 E.27093
G1 X148.956 Y137.784
G1 X148.423 Y137.784
G1 X148.289 Y137.917
G1 X142.1 Y144.107 E.27171
G1 X141.966 Y144.241
G1 X141.28 Y144.393
G1 X141.414 Y144.26
G1 X147.756 Y137.917 E.27841
; WIPE_START
M204 S8000
G1 X147.049 Y138.624 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-1.187 J-.268 P1  F60000
G1 X144.403 Y150.336 Z2.8
G1 Z2.4
G1 E.4 F1800
G1 F12000
M204 S2000
G1 X132.917 Y161.822 E.50418
G1 X132.784 Y161.955
G1 X132.784 Y161.422
G1 X132.917 Y161.288
G1 X143.418 Y150.788 E.46096
G1 X143.552 Y150.654
G1 X142.903 Y150.769
G1 X142.77 Y150.903
G1 X132.917 Y160.755 E.4325
G1 X132.784 Y160.889
G1 X132.784 Y160.355
G1 X132.917 Y160.222
G1 X142.233 Y150.907 E.40892
G1 X142.366 Y150.773
G1 X141.905 Y150.701
G1 X141.771 Y150.835
G1 X132.917 Y159.689 E.38866
G1 X132.784 Y159.822
G1 X132.784 Y159.289
G1 X132.917 Y159.155
G1 X141.356 Y150.717 E.37044
G1 X141.49 Y150.583
G1 X141.114 Y150.425
G1 X140.98 Y150.559
G1 X132.917 Y158.622 E.35395
G1 X132.784 Y158.756
G1 X132.784 Y158.222
G1 X132.917 Y158.089
G1 X140.64 Y150.367 E.33899
G1 X140.773 Y150.233
G1 X140.466 Y150.006
G1 X140.333 Y150.14
G1 X132.917 Y157.556 E.32553
G1 X132.784 Y157.689
G1 X132.784 Y157.156
G1 X132.917 Y157.022
G1 X140.056 Y149.884 E.31336
G1 X140.189 Y149.75
G1 X139.941 Y149.465
G1 X139.808 Y149.599
G1 X132.917 Y156.489 E.30247
G1 X132.784 Y156.623
G1 X132.784 Y156.089
G1 X132.917 Y155.956
M73 P98 R0
G1 X139.59 Y149.284 E.2929
G1 X139.723 Y149.15
G1 X139.537 Y148.803
G1 X139.403 Y148.937
G1 X132.917 Y155.423 E.28472
G1 X132.784 Y155.556
G1 X132.784 Y155.023
G1 X132.917 Y154.889
G1 X139.252 Y148.555 E.27806
G1 X139.385 Y148.421
G1 X139.277 Y147.997
G1 X139.143 Y148.13
G1 X132.917 Y154.356 E.27329
G1 X132.784 Y154.49
G1 X132.784 Y153.956
G1 X132.917 Y153.823
G1 X139.09 Y147.65 E.27096
G1 X139.223 Y147.517
G1 X139.242 Y146.965
G1 X139.109 Y147.098
G1 X132.917 Y153.289 E.27178
G1 X132.784 Y153.423
G1 X132.784 Y152.89
G1 X132.917 Y152.756
G1 X139.265 Y146.408 E.27865
; WIPE_START
M204 S8000
G1 X138.558 Y147.116 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.817 J-.902 P1  F60000
G1 X132.917 Y152.223 Z2.8
G1 Z2.4
G1 E.4 F1800
G1 F12000
M204 S2000
G1 X147.223 Y137.917 E.62799
G1 X147.357 Y137.784
G1 X146.823 Y137.784
G1 X146.69 Y137.917
G1 X132.917 Y151.69 E.60458
G1 X132.784 Y151.823
G1 X132.784 Y151.29
G1 X132.917 Y151.156
G1 X146.156 Y137.917 E.58117
G1 X146.29 Y137.784
G1 X145.757 Y137.784
G1 X145.623 Y137.917
G1 X132.917 Y150.623 E.55776
G1 X132.784 Y150.757
G1 X132.784 Y150.224
G1 X132.917 Y150.09
G1 X145.09 Y137.917 E.53436
G1 X145.224 Y137.784
G1 X144.69 Y137.784
G1 X144.557 Y137.917
G1 X132.917 Y149.557 E.51095
G1 X132.784 Y149.69
G1 X132.784 Y149.157
G1 X132.917 Y149.023
G1 X144.023 Y137.917 E.48754
G1 X144.157 Y137.784
G1 X143.624 Y137.784
G1 X143.49 Y137.917
G1 X132.917 Y148.49 E.46413
G1 X132.784 Y148.624
G1 X132.784 Y148.091
G1 X132.917 Y147.957
G1 X142.957 Y137.917 E.44072
G1 X143.091 Y137.784
G1 X142.557 Y137.784
G1 X142.424 Y137.917
G1 X132.917 Y147.424 E.41731
G1 X132.784 Y147.557
G1 X132.784 Y147.024
G1 X132.917 Y146.89
G1 X141.89 Y137.917 E.3939
G1 X142.024 Y137.784
G1 X141.491 Y137.784
G1 X141.357 Y137.917
G1 X132.917 Y146.357 E.37049
G1 X132.784 Y146.491
G1 X132.784 Y145.958
G1 X132.917 Y145.824
G1 X140.824 Y137.917 E.34708
G1 X140.958 Y137.784
G1 X140.424 Y137.784
G1 X140.291 Y137.917
G1 X132.917 Y145.291 E.32367
G1 X132.784 Y145.424
G1 X132.784 Y144.891
G1 X132.917 Y144.757
G1 X139.757 Y137.917 E.30026
G1 X139.891 Y137.784
G1 X139.358 Y137.784
G1 X139.224 Y137.917
G1 X132.917 Y144.224 E.27686
G1 X132.784 Y144.358
G1 X132.784 Y143.824
G1 X132.917 Y143.691
G1 X138.691 Y137.917 E.25345
G1 X138.824 Y137.784
G1 X138.291 Y137.784
G1 X138.158 Y137.917
G1 X132.917 Y143.158 E.23004
G1 X132.784 Y143.291
G1 X132.784 Y142.758
G1 X132.917 Y142.624
G1 X137.624 Y137.917 E.20663
G1 X137.758 Y137.784
G1 X137.225 Y137.784
G1 X137.091 Y137.917
G1 X132.917 Y142.091 E.18322
G1 X132.784 Y142.225
G1 X132.784 Y141.691
G1 X132.917 Y141.558
G1 X136.558 Y137.917 E.15981
G1 X136.691 Y137.784
G1 X136.158 Y137.784
G1 X136.025 Y137.917
G1 X132.917 Y141.025 E.1364
G1 X132.784 Y141.158
G1 X132.784 Y140.625
G1 X132.917 Y140.491
G1 X135.491 Y137.917 E.11299
G1 X135.625 Y137.784
G1 X135.092 Y137.784
G1 X134.958 Y137.917
G1 X132.917 Y139.958 E.08958
G1 X132.784 Y140.092
G1 X132.784 Y139.558
G1 X132.917 Y139.425
G1 X134.425 Y137.917 E.06617
G1 X134.558 Y137.784
G1 X134.025 Y137.784
G1 X133.892 Y137.917
G1 X132.917 Y138.892 E.04276
G1 X132.784 Y139.025
G1 X132.784 Y138.492
G1 X132.917 Y138.358
G1 X133.358 Y137.917 E.01936
; WIPE_START
M204 S8000
G1 X132.917 Y138.358 E-.23695
G1 X132.784 Y138.492 E-.07182
G1 X132.784 Y138.679 E-.07123
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.901 J.818 P1  F60000
G1 X139.434 Y146 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.102448
G1 F15000
M204 S8000
G1 X139.378 Y146.079 E.00047
; LINE_WIDTH: 0.141682
G2 X139.198 Y146.342 I5.062 J3.651 E.00259
; WIPE_START
G1 X139.378 Y146.079 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.65 J1.029 P1  F60000
G1 X145.164 Y149.733 Z2.8
G1 Z2.4
G1 E.4 F1800
; LINE_WIDTH: 0.199478
G1 F15000
M204 S8000
G1 X144.92 Y149.986 E.00453
G1 X144.463 Y150.397 E.00792
; WIPE_START
G1 X144.92 Y149.986 E-.24177
G1 X145.164 Y149.733 E-.13823
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.387 J1.154 P1  F60000
G1 X205.303 Y169.909 Z2.8
G1 Z2.4
G1 E.4 F1800
; LINE_WIDTH: 0.188531
G1 F15000
M204 S8000
M73 P99 R0
G1 X205.203 Y169.895 E.0012
G1 X204.848 Y170.257 E.00608
; WIPE_START
G1 X205.203 Y169.895 E-.31714
G1 X205.303 Y169.909 E-.06286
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
    

    

    
        M9711 M0 E0 U175 V250 Z2.8 S11 C10 O0 T3000
    

    
    
    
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
G1 Z2.8 F900 ; lower z a little
M1002 judge_flag timelapse_record_flag
M622 J1
    G150.3
    M400 ; wait all motion done
    M991 S0 P-1 ;end smooth timelapse at safe pos
    M400 S5 ;wait for last picture to be taken
M623  ;end of "timelapse_record_flag"

G90
G1 Z12.4 F900 ; lower z a little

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

    
        G1 Z101.2 F600
        G1 Z99.2
    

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

