; HEADER_BLOCK_START
; BambuStudio 02.07.01.57
; model printing time: 9m 3s; total estimated time: 14m 11s
; total layer number: 60
; total filament length [mm] : 1138.72
; total filament volume [cm^3] : 2738.94
; total filament weight [g] : 3.45
; filament_density: 1.26
; filament_diameter: 1.75
; max_z_height: 12.00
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
    
M73 P1 R13
    G1 E-3 F1800
    M400 P500
    G150.2
    G150.1


G91
M73 P3 R13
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
M73 P34 R9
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
    G29 A1 O X160.608 Y144 I30.9662 J35.4509 R 
    M400
M623
    
M622 J2
    M1002 gcode_claim_action : 1
    
        G29.20 A4
        G29 A2 O X160.608 Y144 I30.9662 J35.4509 R
    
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
M73 P35 R9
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
; layer num/total_layer_count: 1/60
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
M106 P2 S0
; OBJECT_ID: 15
G1 X172.293 Y166.139 F60000
M204 S6000
M73 P36 R9
G1 Z.4
G1 Z.2
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F3000
M204 S500
G1 X169.246 Y166.139 E.09458
G1 X169.246 Y167.017 E.02722
G1 X172.123 Y167.017 E.08932
G1 X172.123 Y167.894 E.02722
G1 X169.516 Y167.894 E.08093
G1 X169.516 Y168.771 E.02722
G1 X172.123 Y168.771 E.08093
G1 X172.123 Y169.648 E.02722
G1 X169.516 Y169.648 E.08093
G1 X169.516 Y170.525 E.02722
G1 X172.123 Y170.525 E.08093
G1 X172.123 Y171.402 E.02722
G1 X169.516 Y171.402 E.08093
G1 X169.516 Y172.279 E.02722
G1 X172.123 Y172.279 E.08093
G1 X172.123 Y173.156 E.02722
G1 X169.516 Y173.156 E.08093
G1 X169.516 Y174.033 E.02722
G1 X172.123 Y174.033 E.08093
G1 X172.123 Y174.91 E.02722
G1 X169.516 Y174.91 E.08093
G1 X169.516 Y175.787 E.02722
G1 X172.123 Y175.787 E.08093
G1 X172.123 Y176.664 E.02722
G1 X169.076 Y176.664 E.09458
; WIPE_START
G1 X170.076 Y176.664 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I-.495 J-1.112 P1  F60000
G1 X164.843 Y178.995 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X164.843 Y176.861 E.08029
G1 X165.351 Y176.861 E.01911
G1 X165.351 Y178.79 E.07255
G1 X165.859 Y178.79 E.01911
G1 X165.859 Y176.861 E.07255
G1 X166.366 Y176.861 E.01911
G1 X166.366 Y178.79 E.07255
G1 X166.874 Y178.79 E.01911
G1 X166.874 Y176.861 E.07255
G1 X167.382 Y176.861 E.01911
G1 X167.382 Y178.79 E.07255
G1 X167.89 Y178.79 E.01911
G1 X167.89 Y176.861 E.07255
G1 X168.396 Y176.861 E.01903
G1 X168.398 Y178.79 E.07255
G1 X168.906 Y178.79 E.01911
G1 X168.906 Y178.112 E.02548
G1 X169.414 Y178.112 E.01911
G1 X169.414 Y178.79 E.02548
G1 X169.921 Y178.79 E.01911
G1 X169.921 Y178.112 E.02548
G1 X170.429 Y178.112 E.01911
G1 X170.429 Y178.79 E.02548
G1 X170.937 Y178.79 E.01911
G1 X170.937 Y178.112 E.02548
G1 X171.445 Y178.112 E.01911
G1 X171.445 Y178.79 E.02548
G1 X171.953 Y178.79 E.01911
G1 X171.953 Y178.112 E.02548
G1 X172.461 Y178.112 E.01911
G1 X172.461 Y178.79 E.02548
G1 X172.969 Y178.79 E.01911
G1 X172.969 Y164.227 E.54793
G1 X173.476 Y164.227 E.01911
G1 X173.476 Y178.79 E.54793
G1 X173.984 Y178.79 E.01911
M73 P36 R8
G1 X173.984 Y164.227 E.54793
G1 X174.492 Y164.227 E.01911
G1 X174.492 Y178.79 E.54793
G1 X175 Y178.79 E.01911
G1 X175 Y164.227 E.54793
G1 X175.508 Y164.227 E.01911
G1 X175.508 Y178.79 E.54793
G1 X176.016 Y178.79 E.01911
G1 X176.016 Y164.227 E.54793
G1 X176.524 Y164.227 E.01911
G1 X176.524 Y178.79 E.54793
G1 X177.031 Y178.79 E.01911
G1 X177.031 Y164.227 E.54793
G1 X177.539 Y164.227 E.01911
G1 X177.539 Y178.79 E.54793
G1 X178.047 Y178.79 E.01911
M73 P37 R8
G1 X178.047 Y164.227 E.54793
G1 X178.555 Y164.227 E.01911
G1 X178.555 Y178.79 E.54793
G1 X179.063 Y178.79 E.01911
G1 X179.063 Y164.227 E.54793
G1 X179.571 Y164.227 E.01911
G1 X179.571 Y178.79 E.54793
G1 X180.079 Y178.79 E.01911
G1 X180.079 Y164.227 E.54793
G1 X180.586 Y164.227 E.01911
G1 X180.586 Y178.79 E.54793
G1 X181.094 Y178.79 E.01911
G1 X181.094 Y164.227 E.54793
G1 X181.602 Y164.227 E.01911
G1 X181.602 Y178.79 E.54793
G1 X182.11 Y178.79 E.01911
G1 X182.11 Y164.227 E.54793
G1 X182.618 Y164.227 E.01911
G1 X182.618 Y178.79 E.54793
G1 X183.126 Y178.79 E.01911
G1 X183.126 Y164.227 E.54793
G1 X183.634 Y164.227 E.01911
G1 X183.634 Y178.79 E.54793
G1 X184.141 Y178.79 E.01911
G1 X184.141 Y164.227 E.54793
G1 X184.649 Y164.227 E.01911
G1 X184.649 Y178.79 E.54793
G1 X185.157 Y178.79 E.01911
G1 X185.157 Y164.227 E.54793
G1 X185.665 Y164.227 E.01911
G1 X185.665 Y178.79 E.54793
G1 X186.173 Y178.79 E.01911
G1 X186.173 Y164.227 E.54793
G1 X186.681 Y164.227 E.01911
G1 X186.681 Y178.79 E.54793
G1 X187.189 Y178.79 E.01911
G1 X187.189 Y164.227 E.54793
G1 X187.697 Y164.227 E.01911
G1 X187.697 Y178.79 E.54793
G1 X188.204 Y178.79 E.01911
G1 X188.204 Y164.227 E.54793
G1 X188.712 Y164.227 E.01911
M73 P38 R8
G1 X188.712 Y178.79 E.54793
G1 X189.22 Y178.79 E.01911
G1 X189.22 Y164.227 E.54793
G1 X189.728 Y164.227 E.01911
G1 X189.728 Y178.79 E.54793
G1 X190.236 Y178.79 E.01911
G1 X190.236 Y164.227 E.54793
G1 X190.744 Y164.227 E.01911
G1 X190.744 Y178.995 E.55567
M204 S6000
G1 X191.324 Y179.132 F60000
G1 F3000
M204 S500
G1 X191.324 Y163.816 E.57631
G1 X169.158 Y163.816 E.83403
G3 X168.894 Y164.45 I-.449 J.185 E.02871
G1 X164.43 Y164.45 E.16796
G1 X164.43 Y167.55 E.11664
G1 X168.807 Y167.55 E.16469
G1 X168.807 Y165.315 E.08408
G1 X172.562 Y165.315 E.14127
G1 X172.562 Y177.701 E.46603
G1 X168.807 Y177.701 E.14127
G1 X168.807 Y176.45 E.04707
G1 X164.43 Y176.45 E.16469
G1 X164.43 Y179.201 E.10351
G1 X191.324 Y179.201 E1.01191
M204 S6000
G1 X172.461 Y165.11 F60000
G1 F3000
M204 S500
G1 X172.461 Y164.227 E.03321
G1 X171.953 Y164.227 E.01911
G1 X171.953 Y164.904 E.02548
G1 X171.445 Y164.904 E.01911
G1 X171.445 Y164.227 E.02548
G1 X170.937 Y164.227 E.01911
G1 X170.937 Y164.904 E.02548
G1 X170.429 Y164.904 E.01911
G1 X170.429 Y164.227 E.02548
G1 X169.921 Y164.227 E.01911
G1 X169.921 Y164.904 E.02548
G1 X169.414 Y164.904 E.01911
G1 X169.414 Y164.512 E.01474
G1 X169.064 Y164.861 E.01857
G1 X168.906 Y164.861 E.00598
G1 X168.906 Y164.904 E.00161
G1 X167.89 Y164.861 E.03825
G1 X167.89 Y167.139 E.08569
G1 X167.382 Y167.139 E.01911
G1 X167.382 Y164.861 E.08569
G1 X166.874 Y164.861 E.01911
G1 X166.874 Y167.139 E.08569
G1 X166.366 Y167.139 E.01911
G1 X166.366 Y164.861 E.08569
G1 X165.859 Y164.861 E.01911
G1 X165.859 Y167.139 E.08569
G1 X165.351 Y167.139 E.01911
G1 X165.351 Y164.861 E.08569
G1 X164.843 Y164.861 E.01911
G1 X164.843 Y167.344 E.09342
; WIPE_START
G1 X164.843 Y166.344 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I-.726 J-.976 P1  F60000
G1 X161.465 Y168.857 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X167.924 Y168.857 E.24303
G1 X167.924 Y175.143 E.23651
G1 X161.465 Y175.143 E.24303
G1 X161.465 Y168.917 E.23426
M204 S6000
G1 X161.008 Y168.4 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X168.381 Y168.4 E.27743
G1 X168.381 Y175.6 E.27091
G1 X161.008 Y175.6 E.27743
G1 X161.008 Y168.46 E.26865
; WIPE_START
G1 X162.008 Y168.452 E-.38
; WIPE_END
M73 P39 R8
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I-.149 J1.208 P1  F60000
G1 X166.778 Y169.04 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51846
G1 F6300
M204 S500
G1 X167.535 Y169.797 E.04193
G1 X167.535 Y170.47 E.02633
G1 X166.311 Y169.246 E.06778
G1 X165.639 Y169.246 E.02633
G1 X167.535 Y171.142 E.10501
G1 X167.535 Y171.815 E.02633
G1 X164.966 Y169.246 E.14224
G1 X164.294 Y169.246 E.02633
G1 X167.535 Y172.487 E.17947
G1 X167.535 Y173.16 E.02633
G1 X163.621 Y169.246 E.2167
G1 X162.949 Y169.246 E.02633
G1 X167.535 Y173.832 E.25393
G1 X167.535 Y174.505 E.02633
G1 X162.276 Y169.246 E.29116
G1 X161.853 Y169.246 E.01655
G1 X161.853 Y169.495 E.00977
G1 X167.113 Y174.755 E.29116
G1 X166.44 Y174.755 E.02633
G1 X161.853 Y170.168 E.25393
G1 X161.853 Y170.84 E.02633
G1 X165.768 Y174.755 E.2167
G1 X165.095 Y174.755 E.02633
G1 X161.853 Y171.513 E.17947
G1 X161.853 Y172.185 E.02633
G1 X164.423 Y174.755 E.14224
G1 X163.75 Y174.755 E.02633
G1 X161.853 Y172.858 E.10501
G1 X161.853 Y173.53 E.02633
G1 X163.077 Y174.755 E.06778
G1 X162.405 Y174.755 E.02633
G1 X161.647 Y173.997 E.04193
; WIPE_START
G1 X162.355 Y174.704 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.099 J.522 P1  F60000
G1 X167.851 Y163.143 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X161.465 Y163.143 E.24028
G1 X161.465 Y156.857 E.23651
G1 X167.851 Y156.857 E.24028
G1 X167.851 Y163.083 E.23426
M204 S6000
G1 X168.308 Y163.6 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X161.008 Y163.6 E.27467
G1 X161.008 Y156.4 E.27091
G1 X168.308 Y156.4 E.27467
G1 X168.308 Y163.54 E.26865
; WIPE_START
G1 X167.308 Y163.548 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.212 J-.111 P1  F60000
G1 X166.711 Y157.04 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51559
G1 F6300
M204 S500
G1 X167.462 Y157.791 E.04134
G1 X167.462 Y158.46 E.02601
G1 X166.248 Y157.245 E.06681
G1 X165.58 Y157.245 E.02601
G1 X167.462 Y159.128 E.10359
G1 X167.462 Y159.797 E.02601
G1 X164.911 Y157.245 E.14038
G1 X164.243 Y157.245 E.02601
G1 X167.462 Y160.465 E.17716
G1 X167.462 Y161.133 E.02601
G1 X163.574 Y157.245 E.21394
G1 X162.906 Y157.245 E.02601
G1 X167.462 Y161.802 E.25072
G1 X167.462 Y162.47 E.02601
G1 X162.237 Y157.245 E.28751
G1 X161.853 Y157.245 E.01495
G1 X161.853 Y157.53 E.01106
G1 X167.078 Y162.755 E.2875
G1 X166.409 Y162.755 E.02601
G1 X161.853 Y158.198 E.25072
G1 X161.853 Y158.867 E.02601
G1 X165.741 Y162.755 E.21393
G1 X165.073 Y162.755 E.02601
G1 X161.853 Y159.535 E.17715
G1 X161.853 Y160.204 E.02601
G1 X164.404 Y162.755 E.14037
G1 X163.736 Y162.755 E.02601
G1 X161.853 Y160.872 E.10359
G1 X161.853 Y161.541 E.02601
M73 P40 R8
G1 X163.067 Y162.755 E.0668
G1 X162.399 Y162.755 E.02601
G1 X161.647 Y162.003 E.04134
; WIPE_START
G1 X162.355 Y162.71 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.101 J.519 P1  F60000
G1 X167.808 Y151.143 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X161.465 Y151.143 E.23869
G1 X161.465 Y144.857 E.23651
G1 X167.808 Y144.857 E.23869
G1 X167.808 Y151.083 E.23426
M204 S6000
G1 X168.265 Y151.6 F60000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X161.008 Y151.6 E.27308
G1 X161.008 Y144.4 E.27091
G1 X168.265 Y144.4 E.27308
G1 X168.265 Y151.54 E.26865
; WIPE_START
G1 X167.265 Y151.548 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G17
G3 Z.6 I1.212 J-.11 P1  F60000
G1 X166.672 Y145.04 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51392
G1 F6300
M204 S500
G1 X167.42 Y145.788 E.041
G1 X167.42 Y146.454 E.02583
G1 X166.212 Y145.245 E.06625
G1 X165.546 Y145.245 E.02583
G1 X167.42 Y147.12 E.10277
G1 X167.42 Y147.786 E.02583
G1 X164.88 Y145.245 E.1393
G1 X164.213 Y145.245 E.02583
G1 X167.42 Y148.452 E.17582
G1 X167.42 Y149.118 E.02583
G1 X163.547 Y145.245 E.21234
G1 X162.881 Y145.245 E.02583
G1 X167.42 Y149.784 E.24887
G1 X167.42 Y150.45 E.02583
G1 X162.215 Y145.245 E.28539
G1 X161.853 Y145.245 E.01403
G1 X161.853 Y145.55 E.01179
G1 X167.058 Y150.755 E.2854
G1 X166.392 Y150.755 E.02583
G1 X161.853 Y146.216 E.24887
G1 X161.853 Y146.882 E.02583
G1 X165.726 Y150.755 E.21235
G1 X165.06 Y150.755 E.02583
G1 X161.853 Y147.548 E.17583
G1 X161.853 Y148.214 E.02583
G1 X164.394 Y150.755 E.1393
G1 X163.728 Y150.755 E.02583
G1 X161.853 Y148.88 E.10278
G1 X161.853 Y149.546 E.02583
G1 X163.062 Y150.755 E.06626
G1 X162.395 Y150.755 E.02583
G1 X161.647 Y150.007 E.04101
; WIPE_START
G1 X162.355 Y150.714 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z0.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 2/60
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
M106 S255
M106 P2 S191
; open powerlost recovery
M1003 S1
; OBJECT_ID: 15
M204 S10000
G1 X169.738 Y165.584 F60000
G1 Z.4
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X169.738 Y167.502 E.05954
G1 X170.012 Y167.777 E.01205
G1 X170.012 Y176.223 E.26217
G1 X169.738 Y176.498 E.01205
G1 X169.738 Y177.263 E.02375
G1 X170.615 Y177.263 E.02722
G1 X170.615 Y165.754 E.35724
G1 X171.492 Y165.754 E.02722
G1 X171.492 Y177.432 E.3625
; WIPE_START
G1 X171.492 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I1.212 J.114 P1  F60000
G1 X172.5 Y165.754 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.52413
G1 X189.385 Y168.631 E.08931
G1 X172.5 Y168.631 E.52413
G1 X172.5 Y171.508 E.08931
G1 X189.385 Y171.508 E.52413
G1 X189.385 Y174.385 E.08931
G1 X172.5 Y174.385 E.52413
G1 X172.5 Y177.262 E.08931
G1 X189.385 Y177.262 E.52413
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I.37 J-1.16 P1  F60000
G1 X161.21 Y168.602 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X168.525 Y168.602 E.24514
G1 X168.525 Y175.398 E.22773
G1 X161.21 Y175.398 E.24514
G1 X161.21 Y168.662 E.22572
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X163.412 Y168.21 E.08053
G1 X163.812 Y168.21 E.01242
G1 F10730.384
G1 X164.212 Y168.21 E.01242
G1 F9484.967
G1 X164.612 Y168.21 E.01242
G1 F8316.35
G1 X165.012 Y168.21 E.01242
G1 F7224.532
G1 X165.412 Y168.21 E.01242
G1 F6209.515
G1 X165.812 Y168.21 E.01242
G1 F5271.298
G1 X166.212 Y168.21 E.01242
G1 F4409.88
G1 X166.612 Y168.21 E.01242
G1 F3625.263
G1 X167.012 Y168.21 E.01242
G1 F2917.445
G1 X167.412 Y168.21 E.01242
G1 F2286.428
G1 X167.812 Y168.21 E.01242
G1 F1732.211
G1 X168.212 Y168.21 E.01242
G1 F1254.793
G1 X168.612 Y168.21 E.01242
G1 F854.176
G1 X168.917 Y168.21 E.00948
G1 F600
G1 X168.917 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X168.612 Y175.79 E.00948
G1 F1254.793
M73 P41 R8
G1 X168.212 Y175.79 E.01242
G1 F1732.211
G1 X167.812 Y175.79 E.01242
G1 F2286.428
G1 X167.412 Y175.79 E.01242
G1 F2917.445
G1 X167.012 Y175.79 E.01242
G1 F3625.263
G1 X166.612 Y175.79 E.01242
G1 F4409.88
G1 X166.212 Y175.79 E.01242
G1 F5271.298
G1 X165.812 Y175.79 E.01242
G1 F6209.515
G1 X165.412 Y175.79 E.01242
G1 F7224.532
G1 X165.012 Y175.79 E.01242
G1 F8316.35
G1 X164.612 Y175.79 E.01242
G1 F9484.967
G1 X164.212 Y175.79 E.01242
G1 F10730.384
G1 X163.812 Y175.79 E.01242
G1 F12000
G1 X163.412 Y175.79 E.01242
G1 X160.818 Y175.79 E.08053
G1 X160.818 Y168.27 E.23343
; WIPE_START
M204 S8000
G1 X161.817 Y168.247 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I-1.027 J.654 P1  F60000
G1 X162.148 Y168.766 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42568
G1 F15000
M204 S8000
G1 X161.543 Y169.37 E.02695
G1 X161.543 Y169.912 E.01706
G1 X162.519 Y168.935 E.04351
G1 X163.061 Y168.935 E.01706
G1 X161.543 Y170.453 E.06763
G1 X161.543 Y170.994 E.01706
G1 X163.602 Y168.935 E.09175
G1 X164.143 Y168.935 E.01706
G1 X161.543 Y171.536 E.11587
G1 X161.543 Y172.077 E.01706
G1 X164.685 Y168.935 E.13999
G1 X165.226 Y168.935 E.01706
G1 X161.543 Y172.618 E.16411
G1 X161.543 Y173.159 E.01706
G1 X165.767 Y168.935 E.18823
G1 X166.308 Y168.935 E.01706
G1 X161.543 Y173.701 E.21235
G1 X161.543 Y174.242 E.01706
G1 X166.85 Y168.935 E.23647
G1 X167.391 Y168.935 E.01706
G1 X161.543 Y174.783 E.26059
G1 X161.543 Y175.065 E.00887
G1 X161.803 Y175.065 E.00819
G1 X167.932 Y168.935 E.27313
G1 X168.192 Y168.935 E.00818
G1 X168.192 Y169.217 E.00887
G1 X162.344 Y175.065 E.26058
G1 X162.885 Y175.065 E.01706
G1 X168.192 Y169.758 E.23646
G1 X168.192 Y170.299 E.01706
G1 X163.427 Y175.065 E.21234
G1 X163.968 Y175.065 E.01706
G1 X168.192 Y170.841 E.18822
G1 X168.192 Y171.382 E.01706
G1 X164.509 Y175.065 E.1641
G1 X165.051 Y175.065 E.01706
G1 X168.192 Y171.923 E.13998
G1 X168.192 Y172.465 E.01706
G1 X165.592 Y175.065 E.11586
G1 X166.133 Y175.065 E.01706
G1 X168.192 Y173.006 E.09174
G1 X168.192 Y173.547 E.01706
G1 X166.675 Y175.065 E.06762
G1 X167.216 Y175.065 E.01706
G1 X168.192 Y174.089 E.0435
G1 X168.192 Y174.63 E.01706
G1 X167.587 Y175.234 E.02694
; WIPE_START
G1 X168.192 Y174.63 E-.32494
G1 X168.192 Y174.485 E-.05507
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I1.217 J.012 P1  F60000
G1 X168.306 Y163.398 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.23778
G1 X161.21 Y156.602 E.22773
G1 X168.306 Y156.602 E.23778
G1 X168.306 Y163.338 E.22572
M204 S250
G1 X168.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y163.79 E.23967
G1 X160.818 Y156.21 E.23529
G1 X164.539 Y156.21 E.1155
G1 X164.939 Y156.21 E.01242
G1 F10964.179
G1 X165.339 Y156.21 E.01242
G1 F9704.851
G1 X165.739 Y156.21 E.01242
G1 F8522.323
G1 X166.139 Y156.21 E.01242
G1 F7416.595
G1 X166.539 Y156.21 E.01242
G1 F6387.667
G1 X166.939 Y156.21 E.01242
G1 F5435.539
G1 X167.339 Y156.21 E.01242
G1 F4560.211
G1 X167.739 Y156.21 E.01242
G1 F3761.683
G1 X168.139 Y156.21 E.01242
G1 F3039.955
G1 X168.539 Y156.21 E.01242
G1 F2395.027
G1 X168.698 Y156.21 E.00494
G1 F2160
G1 X168.698 Y163.79 E.23529
G1 F2304.912
G1 X168.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X167.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I1.109 J-.501 P1  F60000
G1 X167.348 Y163.234 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.43516
G1 F15000
M204 S8000
G1 X167.972 Y162.61 E.02853
G1 X167.972 Y162.055 E.01791
G1 X166.963 Y163.065 E.04611
G1 X166.408 Y163.065 E.01791
G1 X167.972 Y161.5 E.07144
G1 X167.972 Y160.946 E.01791
G1 X165.853 Y163.065 E.09677
G1 X165.299 Y163.065 E.01791
G1 X167.972 Y160.391 E.1221
G1 X167.972 Y159.836 E.01791
G1 X164.744 Y163.065 E.14743
G1 X164.189 Y163.065 E.01791
G1 X167.972 Y159.281 E.17276
G1 X167.972 Y158.727 E.01791
G1 X163.634 Y163.065 E.19809
G1 X163.08 Y163.065 E.01791
G1 X167.972 Y158.172 E.22342
G1 X167.972 Y157.617 E.01791
G1 X162.525 Y163.065 E.24875
G1 X161.97 Y163.065 E.01791
G1 X167.972 Y157.063 E.27408
G1 X167.972 Y156.935 E.00411
G1 X167.545 Y156.935 E.0138
G1 X161.543 Y162.937 E.27408
G1 X161.543 Y162.383 E.01791
G1 X166.99 Y156.935 E.24875
G1 X166.436 Y156.935 E.01791
G1 X161.543 Y161.828 E.22342
G1 X161.543 Y161.273 E.01791
G1 X165.881 Y156.935 E.19809
G1 X165.326 Y156.935 E.01791
G1 X161.543 Y160.719 E.17276
G1 X161.543 Y160.164 E.01791
G1 X164.772 Y156.935 E.14743
G1 X164.217 Y156.935 E.01791
G1 X161.543 Y159.609 E.1221
G1 X161.543 Y159.054 E.01791
G1 X163.662 Y156.935 E.09677
G1 X163.107 Y156.935 E.01791
G1 X161.543 Y158.5 E.07144
G1 X161.543 Y157.945 E.01791
G1 X162.553 Y156.935 E.04611
G1 X161.998 Y156.935 E.01791
G1 X161.373 Y157.56 E.02853
; WIPE_START
G1 X161.998 Y156.935 E-.33575
G1 X162.114 Y156.935 E-.04425
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I.821 J.899 P1  F60000
G1 X168.179 Y151.398 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.23354
G1 X161.21 Y144.602 E.22773
G1 X168.179 Y144.602 E.23354
G1 X168.179 Y151.338 E.22572
M204 S250
G1 X168.571 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X168.496 Y151.79 E.00231
G1 X160.818 Y151.79 E.23835
G1 X160.818 Y144.21 E.23529
G1 X166.496 Y144.21 E.17627
G1 X166.896 Y144.21 E.01242
G1 F11487.801
G1 X167.296 Y144.21 E.01242
G1 F10197.847
G1 X167.696 Y144.21 E.01242
G1 F8984.692
G1 X168.096 Y144.21 E.01242
G1 F7848.337
G1 X168.496 Y144.21 E.01242
G1 F6788.782
G1 X168.571 Y144.21 E.00231
G1 F6600
G1 X168.571 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X168.496 Y151.79 E-.03634
G1 X167.592 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z.8 I1.019 J-.666 P1  F60000
G1 X167.229 Y151.234 Z.8
G1 Z.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.43142
G1 F15000
M204 S8000
G1 X167.846 Y150.618 E.0279
G1 X167.846 Y150.068 E.01757
G1 X166.849 Y151.065 E.04507
G1 X166.3 Y151.065 E.01757
G1 X167.846 Y149.519 E.06992
G1 X167.846 Y148.969 E.01757
G1 X165.75 Y151.065 E.09477
G1 X165.201 Y151.065 E.01757
G1 X167.846 Y148.42 E.11962
G1 X167.846 Y147.871 E.01757
G1 X164.651 Y151.065 E.14447
G1 X164.102 Y151.065 E.01757
G1 X167.846 Y147.321 E.16932
G1 X167.846 Y146.772 E.01757
G1 X163.553 Y151.065 E.19417
G1 X163.003 Y151.065 E.01757
G1 X167.846 Y146.222 E.21902
G1 X167.846 Y145.673 E.01757
G1 X162.454 Y151.065 E.24387
G1 X161.904 Y151.065 E.01757
G1 X167.846 Y145.123 E.26871
G1 X167.846 Y144.935 E.00602
G1 X167.484 Y144.935 E.01155
G1 X161.543 Y150.877 E.26872
G1 X161.543 Y150.327 E.01757
G1 X166.935 Y144.935 E.24387
G1 X166.386 Y144.935 E.01757
G1 X161.543 Y149.778 E.21902
G1 X161.543 Y149.228 E.01757
G1 X165.836 Y144.935 E.19417
G1 X165.287 Y144.935 E.01757
G1 X161.543 Y148.679 E.16933
G1 X161.543 Y148.13 E.01757
G1 X164.737 Y144.935 E.14448
G1 X164.188 Y144.935 E.01757
G1 X161.543 Y147.58 E.11963
G1 X161.543 Y147.031 E.01757
G1 X163.639 Y144.935 E.09478
G1 X163.089 Y144.935 E.01757
G1 X161.543 Y146.481 E.06993
G1 X161.543 Y145.932 E.01757
G1 X162.54 Y144.935 E.04508
G1 X161.99 Y144.935 E.01757
G1 X161.373 Y145.552 E.02791
; WIPE_START
G1 X161.99 Y144.935 E-.33157
G1 X162.118 Y144.935 E-.04843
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
    

    

    
        M9711 M0 E0 U257 V159 Z0.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 3/60
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
G1 X172.5 Y165.754 F60000
G1 Z.6
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.52413
G1 X189.385 Y168.631 E.08931
G1 X172.5 Y168.631 E.52413
G1 X172.5 Y171.508 E.08931
G1 X189.385 Y171.508 E.52413
G1 X189.385 Y174.385 E.08931
G1 X172.5 Y174.385 E.52413
G1 X172.5 Y177.262 E.08931
G1 X189.385 Y177.262 E.52413
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I.038 J-1.216 P1  F60000
G1 X169.076 Y176.664 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X172.123 Y176.664 E.09458
G1 X172.123 Y175.787 E.02722
G1 X170.209 Y175.787 E.05943
G1 X170.209 Y174.91 E.02722
G1 X172.123 Y174.91 E.05943
G1 X172.123 Y174.033 E.02722
G1 X170.209 Y174.033 E.05943
G1 X170.209 Y173.156 E.02722
G1 X172.123 Y173.156 E.05943
G1 X172.123 Y172.279 E.02722
G1 X170.209 Y172.279 E.05943
G1 X170.209 Y171.402 E.02722
G1 X172.123 Y171.402 E.05943
G1 X172.123 Y170.525 E.02722
G1 X170.209 Y170.525 E.05943
G1 X170.209 Y169.648 E.02722
G1 X172.123 Y169.648 E.05943
G1 X172.123 Y168.771 E.02722
G1 X170.209 Y168.771 E.05943
G1 X170.209 Y167.894 E.02722
G1 X172.123 Y167.894 E.05943
G1 X172.123 Y167.017 E.02722
G1 X169.246 Y167.017 E.08932
G1 X169.246 Y166.139 E.02722
G1 X172.293 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X171.293 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I-.289 J-1.182 P1  F60000
M73 P42 R8
G1 X161.21 Y168.602 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X168.872 Y168.602 E.25675
G1 X168.872 Y175.398 E.22773
G1 X161.21 Y175.398 E.25675
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10664
M204 S5000
G1 X163.758 Y168.21 E.09128
G1 X164.158 Y168.21 E.01242
G1 X164.558 Y168.21 E.01242
G1 F9484.967
G1 X164.958 Y168.21 E.01242
G1 F8316.35
G1 X165.358 Y168.21 E.01242
G1 F7224.532
G1 X165.758 Y168.21 E.01242
G1 F6209.515
G1 X166.158 Y168.21 E.01242
G1 F5271.298
G1 X166.558 Y168.21 E.01242
G1 F4409.88
G1 X166.958 Y168.21 E.01242
G1 F3625.263
G1 X167.358 Y168.21 E.01242
G1 F2917.445
G1 X167.758 Y168.21 E.01242
G1 F2286.428
G1 X168.158 Y168.21 E.01242
G1 F1732.211
G1 X168.558 Y168.21 E.01242
G1 F1254.793
G1 X168.958 Y168.21 E.01242
G1 F854.176
G1 X169.264 Y168.21 E.00948
G1 F600
G1 X169.264 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X168.958 Y175.79 E.00948
G1 F1254.793
G1 X168.558 Y175.79 E.01242
G1 F1732.211
G1 X168.158 Y175.79 E.01242
G1 F2286.428
G1 X167.758 Y175.79 E.01242
G1 F2917.445
G1 X167.358 Y175.79 E.01242
G1 F3625.263
G1 X166.958 Y175.79 E.01242
G1 F4409.88
G1 X166.558 Y175.79 E.01242
G1 F5271.298
G1 X166.158 Y175.79 E.01242
G1 F6209.515
G1 X165.758 Y175.79 E.01242
G1 F7224.532
G1 X165.358 Y175.79 E.01242
G1 F8316.35
G1 X164.958 Y175.79 E.01242
G1 F9484.967
G1 X164.558 Y175.79 E.01242
G1 F10664
G1 X164.158 Y175.79 E.01242
G1 X163.758 Y175.79 E.01242
G1 X160.818 Y175.79 E.09128
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.817 Y168.25 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I-1.216 J.056 P1  F60000
G1 X162.136 Y175.234 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42038
G1 F15000
M204 S8000
G1 X161.543 Y174.641 E.02608
G1 X161.543 Y174.107 E.01659
G1 X162.501 Y175.065 E.04208
G1 X163.034 Y175.065 E.01659
G1 X161.543 Y173.573 E.06554
G1 X161.543 Y173.04 E.01659
G1 X163.568 Y175.065 E.08899
G1 X164.102 Y175.065 E.01659
G1 X161.543 Y172.506 E.11245
G1 X161.543 Y171.972 E.01659
G1 X164.636 Y175.065 E.13591
G1 X165.17 Y175.065 E.01659
G1 X161.543 Y171.438 E.15936
G1 X161.543 Y170.904 E.01659
G1 X165.703 Y175.065 E.18282
G1 X166.237 Y175.065 E.01659
G1 X161.543 Y170.371 E.20628
G1 X161.543 Y169.837 E.01659
G1 X166.771 Y175.065 E.22974
G1 X167.305 Y175.065 E.01659
G1 X161.543 Y169.303 E.25319
G1 X161.543 Y168.935 E.01142
G1 X161.709 Y168.935 E.00516
G1 X167.839 Y175.065 E.26935
G1 X168.372 Y175.065 E.01659
G1 X162.243 Y168.935 E.26935
G1 X162.777 Y168.935 E.01659
G1 X168.539 Y174.697 E.25319
G1 X168.539 Y174.163 E.01659
G1 X163.31 Y168.935 E.22973
G1 X163.844 Y168.935 E.01659
G1 X168.539 Y173.629 E.20628
G1 X168.539 Y173.096 E.01659
G1 X164.378 Y168.935 E.18282
G1 X164.912 Y168.935 E.01659
G1 X168.539 Y172.562 E.15936
G1 X168.539 Y172.028 E.01659
G1 X165.446 Y168.935 E.1359
G1 X165.98 Y168.935 E.01659
G1 X168.539 Y171.494 E.11245
G1 X168.539 Y170.96 E.01659
G1 X166.513 Y168.935 E.08899
G1 X167.047 Y168.935 E.01659
G1 X168.539 Y170.427 E.06553
G1 X168.539 Y169.893 E.01659
G1 X167.581 Y168.935 E.04208
G1 X168.115 Y168.935 E.01659
G1 X168.708 Y169.529 E.02608
; COOLING_NODE: 1
; WIPE_START
G1 X168.115 Y168.935 E-.3189
G1 X167.954 Y168.935 E-.0611
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I1.211 J.121 P1  F60000
G1 X168.506 Y163.398 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.24449
G1 X161.21 Y156.602 E.22773
G1 X168.506 Y156.602 E.24449
G1 X168.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X168.898 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X168.739 Y163.79 E.00494
G1 F6674.092
G1 X168.339 Y163.79 E.01242
G1 F7724.985
G1 X167.939 Y163.79 E.01242
G1 F8852.677
G1 X167.539 Y163.79 E.01242
G1 F10057.169
G1 X167.139 Y163.79 E.01242
G1 F10664
G1 X166.739 Y163.79 E.01242
G1 X166.339 Y163.79 E.01242
G1 X160.818 Y163.79 E.17138
G1 X160.818 Y156.21 E.23529
G1 X164.739 Y156.21 E.12171
G1 X165.139 Y156.21 E.01242
G1 X165.539 Y156.21 E.01242
G1 F9704.851
G1 X165.939 Y156.21 E.01242
G1 F8522.323
G1 X166.339 Y156.21 E.01242
G1 F7416.595
G1 X166.739 Y156.21 E.01242
G1 F6387.667
G1 X167.139 Y156.21 E.01242
G1 F5435.539
G1 X167.539 Y156.21 E.01242
G1 F4560.211
G1 X167.939 Y156.21 E.01242
G1 F3761.683
G1 X168.339 Y156.21 E.01242
G1 F3039.955
G1 X168.739 Y156.21 E.01242
G1 F2395.027
G1 X168.898 Y156.21 E.00494
G1 F2160
G1 X168.898 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X168.739 Y163.79 E-.06458
G1 X168.339 Y163.79 E-.152
G1 X167.939 Y163.79 E-.152
G1 X167.909 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I1.214 J.084 P1  F60000
G1 X168.342 Y157.539 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42513
G1 F15000
M204 S8000
G1 X167.739 Y156.935 E.02685
G1 X167.198 Y156.935 E.01701
G1 X168.172 Y157.91 E.04335
G1 X168.172 Y158.45 E.01701
G1 X166.658 Y156.935 E.0674
G1 X166.117 Y156.935 E.01701
G1 X168.172 Y158.991 E.09145
G1 X168.172 Y159.531 E.01701
G1 X165.577 Y156.935 E.11551
G1 X165.036 Y156.935 E.01701
G1 X168.172 Y160.072 E.13956
G1 X168.172 Y160.612 E.01701
G1 X164.496 Y156.935 E.16361
G1 X163.955 Y156.935 E.01701
G1 X168.172 Y161.153 E.18766
G1 X168.172 Y161.693 E.01701
G1 X163.414 Y156.935 E.21171
G1 X162.874 Y156.935 E.01701
G1 X168.172 Y162.234 E.23576
G1 X168.172 Y162.774 E.01701
G1 X162.333 Y156.935 E.25981
G1 X161.793 Y156.935 E.01701
G1 X167.922 Y163.065 E.27274
G1 X167.382 Y163.065 E.01701
G1 X161.543 Y157.226 E.25981
G1 X161.543 Y157.766 E.01701
G1 X166.841 Y163.065 E.23576
G1 X166.301 Y163.065 E.01701
G1 X161.543 Y158.307 E.21171
G1 X161.543 Y158.847 E.01701
G1 X165.76 Y163.065 E.18766
G1 X165.22 Y163.065 E.01701
G1 X161.543 Y159.388 E.16361
G1 X161.543 Y159.928 E.01701
G1 X164.679 Y163.065 E.13955
G1 X164.139 Y163.065 E.01701
G1 X161.543 Y160.469 E.1155
G1 X161.543 Y161.009 E.01701
G1 X163.598 Y163.065 E.09145
G1 X163.058 Y163.065 E.01701
G1 X161.543 Y161.55 E.0674
G1 X161.543 Y162.091 E.01701
G1 X162.517 Y163.065 E.04335
G1 X161.977 Y163.065 E.01701
G1 X161.373 Y162.461 E.02685
; COOLING_NODE: 2
; WIPE_START
G1 X161.977 Y163.065 E-.32428
G1 X162.123 Y163.065 E-.05572
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I1.076 J.569 P1  F60000
G1 X168.294 Y151.398 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.23741
G1 X161.21 Y144.602 E.22773
G1 X168.294 Y144.602 E.23741
G1 X168.294 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X168.686 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10664
M204 S5000
G1 X168.612 Y151.79 E.00231
G1 X160.818 Y151.79 E.24194
G1 X160.818 Y144.21 E.23529
G1 X166.612 Y144.21 E.17986
G1 X167.012 Y144.21 E.01242
G1 X167.412 Y144.21 E.01242
G1 F10197.847
G1 X167.812 Y144.21 E.01242
G1 F8984.692
G1 X168.212 Y144.21 E.01242
G1 F7848.337
G1 X168.612 Y144.21 E.01242
G1 F6788.782
G1 X168.686 Y144.21 E.00231
G1 F6600
G1 X168.686 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X168.612 Y151.79 E-.03634
G1 X167.708 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1 I1.214 J.082 P1  F60000
G1 X168.131 Y145.559 Z1
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.43483
G1 F15000
M204 S8000
G1 X167.507 Y144.935 E.02847
G1 X166.953 Y144.935 E.01788
G1 X167.961 Y145.944 E.04602
G1 X167.961 Y146.498 E.01788
G1 X166.398 Y144.935 E.07131
G1 X165.844 Y144.935 E.01788
G1 X167.961 Y147.052 E.09659
G1 X167.961 Y147.607 E.01788
G1 X165.29 Y144.935 E.12188
G1 X164.736 Y144.935 E.01788
G1 X167.961 Y148.161 E.14717
G1 X167.961 Y148.715 E.01788
G1 X164.181 Y144.935 E.17246
G1 X163.627 Y144.935 E.01788
G1 X167.961 Y149.269 E.19774
G1 X167.961 Y149.824 E.01788
G1 X163.073 Y144.935 E.22303
G1 X162.519 Y144.935 E.01788
G1 X167.961 Y150.378 E.24832
G1 X167.961 Y150.932 E.01788
G1 X161.964 Y144.935 E.2736
G1 X161.543 Y144.935 E.0136
G1 X161.543 Y145.068 E.00429
G1 X167.54 Y151.065 E.2736
G1 X166.985 Y151.065 E.01788
G1 X161.543 Y145.622 E.24831
G1 X161.543 Y146.177 E.01788
G1 X166.431 Y151.065 E.22302
G1 X165.877 Y151.065 E.01788
G1 X161.543 Y146.731 E.19774
G1 X161.543 Y147.285 E.01788
G1 X165.323 Y151.065 E.17245
G1 X164.768 Y151.065 E.01788
G1 X161.543 Y147.839 E.14716
G1 X161.543 Y148.394 E.01788
G1 X164.214 Y151.065 E.12188
G1 X163.66 Y151.065 E.01788
G1 X161.543 Y148.948 E.09659
G1 X161.543 Y149.502 E.01788
G1 X163.106 Y151.065 E.0713
G1 X162.551 Y151.065 E.01788
G1 X161.543 Y150.056 E.04601
G1 X161.543 Y150.611 E.01788
G1 X162.167 Y151.234 E.02847
; WIPE_START
G1 X161.543 Y150.611 E-.33531
G1 X161.543 Y150.493 E-.04469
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
    

    

    
        M9711 M0 E0 U257 V159 Z1 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 4/60
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
; OBJECT_ID: 15
G1 X169.738 Y165.584 F60000
G1 Z.8
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X169.738 Y167.462 E.05827
G1 X170.043 Y167.462 E.00949
G2 X170.327 Y167.612 I.217 J-.067 E.01108
G1 X170.555 Y167.839 E.00999
G1 X170.555 Y176.161 E.25831
G1 X170.327 Y176.388 E.00999
G1 X170.193 Y176.388 E.00417
G3 X169.738 Y176.538 I-.303 J-.153 E.01654
G1 X169.738 Y177.263 E.02248
G1 X170.615 Y177.263 E.02722
G1 X170.615 Y165.754 E.35724
G1 X171.492 Y165.754 E.02722
G1 X171.492 Y177.432 E.3625
; WIPE_START
G1 X171.492 Y176.432 E-.38
; WIPE_END
M73 P43 R8
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I1.212 J.114 P1  F60000
G1 X172.5 Y165.754 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.52413
G1 X189.385 Y168.631 E.08931
G1 X172.5 Y168.631 E.52413
G1 X172.5 Y171.508 E.08931
G1 X189.385 Y171.508 E.52413
G1 X189.385 Y174.385 E.08931
G1 X172.5 Y174.385 E.52413
G1 X172.5 Y177.262 E.08931
G1 X189.385 Y177.262 E.52413
; COOLING_NODE: 0
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I.37 J-1.16 P1  F60000
G1 X161.21 Y168.602 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F11841
M204 S8000
G1 X169.218 Y168.602 E.26836
G1 X169.218 Y175.398 E.22773
G1 X161.21 Y175.398 E.26836
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10659
M204 S5000
G1 X164.105 Y168.21 E.10203
G1 X164.505 Y168.21 E.01242
G1 X164.905 Y168.21 E.01242
G1 F9484.967
G1 X165.305 Y168.21 E.01242
G1 F8316.35
G1 X165.705 Y168.21 E.01242
G1 F7224.532
G1 X166.105 Y168.21 E.01242
G1 F6209.515
G1 X166.505 Y168.21 E.01242
G1 F5271.298
G1 X166.905 Y168.21 E.01242
G1 F4409.88
G1 X167.305 Y168.21 E.01242
G1 F3625.263
G1 X167.705 Y168.21 E.01242
G1 F2917.445
G1 X168.105 Y168.21 E.01242
G1 F2286.428
G1 X168.505 Y168.21 E.01242
G1 F1732.211
G1 X168.905 Y168.21 E.01242
G1 F1254.793
G1 X169.305 Y168.21 E.01242
G1 F854.176
G1 X169.61 Y168.21 E.00948
G1 F600
G1 X169.61 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X169.305 Y175.79 E.00948
G1 F1254.793
G1 X168.905 Y175.79 E.01242
G1 F1732.211
G1 X168.505 Y175.79 E.01242
G1 F2286.428
G1 X168.105 Y175.79 E.01242
G1 F2917.445
G1 X167.705 Y175.79 E.01242
G1 F3625.263
G1 X167.305 Y175.79 E.01242
G1 F4409.88
G1 X166.905 Y175.79 E.01242
G1 F5271.298
G1 X166.505 Y175.79 E.01242
G1 F6209.515
G1 X166.105 Y175.79 E.01242
G1 F7224.532
G1 X165.705 Y175.79 E.01242
G1 F8316.35
G1 X165.305 Y175.79 E.01242
G1 F9484.967
G1 X164.905 Y175.79 E.01242
G1 F10659
G1 X164.505 Y175.79 E.01242
G1 X164.105 Y175.79 E.01242
G1 X160.818 Y175.79 E.10203
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.252 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I-1.169 J-.337 P1  F60000
G1 X161.375 Y169.787 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F11841
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X168.098 Y170.74 E.20423
G1 X168.098 Y174.578 E.12861
G1 X167.443 Y175.233 E.03102
M204 S10000
G1 X168.836 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F11841
M204 S8000
G1 X168.479 Y168.984 E.01047
G1 X168.479 Y175.016 E.17712
G1 X168.836 Y175.016 E.01047
G1 X168.836 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X168.836 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I1.217 J-.024 P1  F60000
G1 X168.706 Y163.398 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F11841
M204 S8000
G1 X161.21 Y163.398 E.25119
G1 X161.21 Y156.602 E.22773
G1 X168.706 Y156.602 E.25119
G1 X168.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X168.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10659
M204 S5000
G1 X160.818 Y163.79 E.25208
G1 X160.818 Y156.21 E.23529
G1 X164.939 Y156.21 E.12792
G1 X165.339 Y156.21 E.01242
G1 X165.739 Y156.21 E.01242
G1 F9704.851
G1 X166.139 Y156.21 E.01242
G1 F8522.323
G1 X166.539 Y156.21 E.01242
G1 F7416.595
G1 X166.939 Y156.21 E.01242
G1 F6387.667
G1 X167.339 Y156.21 E.01242
G1 F5435.539
G1 X167.739 Y156.21 E.01242
G1 F4560.211
G1 X168.139 Y156.21 E.01242
G1 F3761.683
G1 X168.539 Y156.21 E.01242
G1 F3039.955
G1 X168.939 Y156.21 E.01242
G1 F2395.027
G1 X169.098 Y156.21 E.00494
G1 F2160
G1 X169.098 Y163.79 E.23529
G1 F2304.912
G1 X168.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X167.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I1.144 J.416 P1  F60000
G1 X168.292 Y162.984 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F11841
M204 S8000
G1 X168.292 Y157.076 E.20455
M204 S10000
G1 X162.881 Y156.767 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F11841
M204 S8000
G1 X161.558 Y158.09 E.06269
G1 X161.558 Y161.928 E.12861
G1 X166.536 Y156.95 E.2359
G1 X167.878 Y156.95 E.04498
G1 X167.878 Y159.446 E.08363
G1 X164.091 Y163.233 E.17946
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X164.798 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I1.158 J.376 P1  F60000
G1 X168.41 Y151.398 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F11841
M204 S8000
G1 X161.21 Y151.398 E.24127
G1 X161.21 Y144.602 E.22773
G1 X168.41 Y144.602 E.24127
G1 X168.41 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X168.802 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10659
M204 S5000
G1 X168.727 Y151.79 E.00231
G1 X160.818 Y151.79 E.24552
G1 X160.818 Y144.21 E.23529
G1 X166.727 Y144.21 E.18344
G1 X167.127 Y144.21 E.01242
G1 X167.527 Y144.21 E.01242
G1 F10197.847
G1 X167.927 Y144.21 E.01242
G1 F8984.692
G1 X168.327 Y144.21 E.01242
G1 F7848.337
G1 X168.727 Y144.21 E.01242
G1 F6788.782
G1 X168.802 Y144.21 E.00231
G1 F6600
G1 X168.802 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X168.727 Y151.79 E-.03634
G1 X167.823 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.2 I.206 J-1.199 P1  F60000
M73 P43 R7
G1 X164.577 Y151.233 Z1.2
G1 Z.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F11841
M204 S8000
G1 X168.062 Y147.749 E.16512
G1 X168.062 Y144.95 E.09377
G1 X167.022 Y144.95 E.03484
G1 X161.558 Y150.414 E.25893
G1 X161.558 Y146.576 E.12861
G1 X163.367 Y144.767 E.08573
; WIPE_START
G1 F18423.913
G1 X162.66 Y145.474 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z1.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 5/60
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 15
G1 X172.5 Y165.754 F60000
G1 Z1
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.52413
G1 X189.385 Y168.631 E.08931
G1 X172.5 Y168.631 E.52413
G1 X172.5 Y171.508 E.08931
G1 X189.385 Y171.508 E.52413
G1 X189.385 Y174.385 E.08931
G1 X172.5 Y174.385 E.52413
G1 X172.5 Y177.262 E.08931
G1 X189.385 Y177.262 E.52413
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I.038 J-1.216 P1  F60000
G1 X169.076 Y176.664 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X172.123 Y176.664 E.09458
G1 X172.123 Y175.787 E.02722
G1 X170.901 Y175.787 E.03792
G1 X170.901 Y174.91 E.02722
G1 X172.123 Y174.91 E.03792
G1 X172.123 Y174.033 E.02722
G1 X170.901 Y174.033 E.03792
G1 X170.901 Y173.156 E.02722
G1 X172.123 Y173.156 E.03792
G1 X172.123 Y172.279 E.02722
G1 X170.901 Y172.279 E.03792
G1 X170.901 Y171.402 E.02722
G1 X172.123 Y171.402 E.03792
G1 X172.123 Y170.525 E.02722
G1 X170.901 Y170.525 E.03792
G1 X170.901 Y169.648 E.02722
G1 X172.123 Y169.648 E.03792
G1 X172.123 Y168.771 E.02722
G1 X170.901 Y168.771 E.03792
G1 X170.901 Y167.894 E.02722
G1 X172.123 Y167.894 E.03792
G1 X172.123 Y167.017 E.02722
G1 X169.246 Y167.017 E.08932
G1 X169.246 Y166.139 E.02722
G1 X172.293 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X171.293 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-.289 J-1.182 P1  F60000
G1 X161.21 Y168.602 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F11310
M204 S8000
G1 X169.564 Y168.602 E.27997
G1 X169.564 Y175.398 E.22773
G1 X161.21 Y175.398 E.27997
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10669
M204 S5000
G1 X164.451 Y168.21 E.11279
G1 X164.851 Y168.21 E.01242
M73 P44 R7
G1 X165.251 Y168.21 E.01242
G1 F9484.967
G1 X165.651 Y168.21 E.01242
G1 F8316.35
G1 X166.051 Y168.21 E.01242
G1 F7224.532
G1 X166.451 Y168.21 E.01242
G1 F6209.515
G1 X166.851 Y168.21 E.01242
G1 F5271.298
G1 X167.251 Y168.21 E.01242
G1 F4409.88
G1 X167.651 Y168.21 E.01242
G1 F3625.263
G1 X168.051 Y168.21 E.01242
G1 F2917.445
G1 X168.451 Y168.21 E.01242
G1 F2286.428
G1 X168.851 Y168.21 E.01242
G1 F1732.211
G1 X169.251 Y168.21 E.01242
G1 F1254.793
G1 X169.651 Y168.21 E.01242
G1 F854.176
G1 X169.957 Y168.21 E.00948
G1 F600
G1 X169.957 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X169.651 Y175.79 E.00948
G1 F1254.793
G1 X169.251 Y175.79 E.01242
G1 F1732.211
G1 X168.851 Y175.79 E.01242
G1 F2286.428
G1 X168.451 Y175.79 E.01242
G1 F2917.445
G1 X168.051 Y175.79 E.01242
G1 F3625.263
G1 X167.651 Y175.79 E.01242
G1 F4409.88
G1 X167.251 Y175.79 E.01242
G1 F5271.298
G1 X166.851 Y175.79 E.01242
G1 F6209.515
G1 X166.451 Y175.79 E.01242
G1 F7224.532
G1 X166.051 Y175.79 E.01242
G1 F8316.35
G1 X165.651 Y175.79 E.01242
G1 F9484.967
G1 X165.251 Y175.79 E.01242
G1 F10669
G1 X164.851 Y175.79 E.01242
G1 X164.451 Y175.79 E.01242
G1 X160.818 Y175.79 E.11279
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.253 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F11310
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X168.627 Y172.817 E.18325
M204 S10000
G1 X169.183 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F11310
M204 S8000
G1 X168.826 Y168.984 E.01047
G1 X168.826 Y175.016 E.17712
G1 X169.183 Y175.016 E.01047
G1 X169.183 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X169.183 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I1.216 J-.051 P1  F60000
G1 X168.906 Y163.398 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F11310
M204 S8000
G1 X161.21 Y163.398 E.25789
G1 X161.21 Y156.602 E.22773
G1 X168.906 Y156.602 E.25789
G1 X168.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X169.298 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X169.139 Y163.79 E.00494
G1 F6674.092
G1 X168.739 Y163.79 E.01242
G1 F7724.985
G1 X168.339 Y163.79 E.01242
G1 F8852.677
G1 X167.939 Y163.79 E.01242
G1 F10057.169
G1 X167.539 Y163.79 E.01242
G1 F10669
G1 X167.139 Y163.79 E.01242
G1 X166.739 Y163.79 E.01242
G1 X160.818 Y163.79 E.18379
G1 X160.818 Y156.21 E.23529
G1 X165.139 Y156.21 E.13413
G1 X165.539 Y156.21 E.01242
G1 X165.939 Y156.21 E.01242
G1 F9704.851
G1 X166.339 Y156.21 E.01242
G1 F8522.323
G1 X166.739 Y156.21 E.01242
G1 F7416.595
G1 X167.139 Y156.21 E.01242
G1 F6387.667
G1 X167.539 Y156.21 E.01242
G1 F5435.539
G1 X167.939 Y156.21 E.01242
G1 F4560.211
G1 X168.339 Y156.21 E.01242
G1 F3761.683
G1 X168.739 Y156.21 E.01242
G1 F3039.955
G1 X169.139 Y156.21 E.01242
G1 F2395.027
G1 X169.298 Y156.21 E.00494
G1 F2160
G1 X169.298 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X169.139 Y163.79 E-.06458
G1 X168.739 Y163.79 E-.152
G1 X168.339 Y163.79 E-.152
G1 X168.309 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I1.187 J.27 P1  F60000
G1 X168.492 Y162.984 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F11310
M204 S8000
G1 X168.492 Y157.076 E.20455
M204 S10000
G1 X168.261 Y160.937 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F11310
M204 S8000
G1 X164.274 Y156.95 E.18894
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I1.051 J.614 P1  F60000
G1 X168.525 Y151.398 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
G1 F11310
M204 S8000
G1 X161.21 Y151.398 E.24514
G1 X161.21 Y144.602 E.22773
G1 X168.525 Y144.602 E.24514
G1 X168.525 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X168.917 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10669
M204 S5000
G1 X168.843 Y151.79 E.00231
G1 X160.818 Y151.79 E.24911
G1 X160.818 Y144.21 E.23529
G1 X166.843 Y144.21 E.18703
G1 X167.243 Y144.21 E.01242
G1 X167.643 Y144.21 E.01242
G1 F10197.847
G1 X168.043 Y144.21 E.01242
G1 F8984.692
G1 X168.443 Y144.21 E.01242
G1 F7848.337
G1 X168.843 Y144.21 E.01242
G1 F6788.782
G1 X168.917 Y144.21 E.00231
G1 F6600
G1 X168.917 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X168.843 Y151.79 E-.03634
G1 X167.938 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.4 I1.214 J.084 P1  F60000
G1 X168.36 Y145.684 Z1.4
G1 Z1
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F11310
M204 S8000
G1 X167.626 Y144.95 E.03478
G1 X163.788 Y144.95 E.12861
G1 X168.177 Y149.339 E.20798
G1 X168.177 Y151.05 E.05733
G1 X166.05 Y151.05 E.07129
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z1.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 6/60
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 15
G1 X169.738 Y165.584 F60000
G1 Z1.2
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X169.738 Y167.462 E.05827
G1 X170.615 Y167.462 E.02722
G1 X170.615 Y165.754 E.053
G1 X171.492 Y165.754 E.02722
G1 X171.492 Y177.432 E.3625
M204 S10000
G1 X170.615 Y177.432 F60000
G1 F4800
M204 S8000
G1 X170.615 Y176.538 E.02775
G1 X169.738 Y176.538 E.02722
G1 X169.738 Y177.432 E.02775
; WIPE_START
G1 X169.738 Y176.538 E-.33966
G1 X169.844 Y176.538 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I1.182 J.291 P1  F60000
G1 X172.5 Y165.754 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.52413
G1 X189.385 Y168.631 E.08931
G1 X172.5 Y168.631 E.52413
G1 X172.5 Y171.508 E.08931
G1 X189.385 Y171.508 E.52413
G1 X189.385 Y174.385 E.08931
G1 X172.5 Y174.385 E.52413
G1 X172.5 Y177.262 E.08931
G1 X189.385 Y177.262 E.52413
; COOLING_NODE: 0
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I.37 J-1.16 P1  F60000
G1 X161.21 Y168.602 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F10473
M204 S8000
G1 X169.911 Y168.602 E.29158
G1 X169.911 Y175.398 E.22773
G1 X161.21 Y175.398 E.29158
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10473
M204 S5000
G1 X164.798 Y168.21 E.12354
G1 X165.198 Y168.21 E.01242
G1 X165.598 Y168.21 E.01242
G1 F9484.967
G1 X165.998 Y168.21 E.01242
G1 F8316.35
G1 X166.398 Y168.21 E.01242
G1 F7224.532
G1 X166.798 Y168.21 E.01242
G1 F6209.515
G1 X167.198 Y168.21 E.01242
G1 F5271.298
G1 X167.598 Y168.21 E.01242
G1 F4409.88
G1 X167.998 Y168.21 E.01242
G1 F3625.263
G1 X168.398 Y168.21 E.01242
G1 F2917.445
G1 X168.798 Y168.21 E.01242
G1 F2286.428
G1 X169.198 Y168.21 E.01242
G1 F1732.211
G1 X169.598 Y168.21 E.01242
G1 F1254.793
G1 X169.998 Y168.21 E.01242
G1 F854.176
G1 X170.303 Y168.21 E.00948
G1 F600
G1 X170.303 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X169.998 Y175.79 E.00948
G1 F1254.793
G1 X169.598 Y175.79 E.01242
G1 F1732.211
G1 X169.198 Y175.79 E.01242
G1 F2286.428
G1 X168.798 Y175.79 E.01242
G1 F2917.445
G1 X168.398 Y175.79 E.01242
G1 F3625.263
G1 X167.998 Y175.79 E.01242
G1 F4409.88
G1 X167.598 Y175.79 E.01242
G1 F5271.298
G1 X167.198 Y175.79 E.01242
G1 F6209.515
G1 X166.798 Y175.79 E.01242
G1 F7224.532
G1 X166.398 Y175.79 E.01242
G1 F8316.35
G1 X165.998 Y175.79 E.01242
G1 F9484.967
G1 X165.598 Y175.79 E.01242
G1 F10473
G1 X165.198 Y175.79 E.01242
G1 X164.798 Y175.79 E.01242
G1 X160.818 Y175.79 E.12354
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.255 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I-1.169 J-.338 P1  F60000
G1 X161.375 Y169.787 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F10473
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X168.791 Y170.047 E.23706
G1 X168.791 Y173.885 E.12861
G1 X167.443 Y175.233 E.06386
M204 S10000
G1 X169.529 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F10473
M204 S8000
G1 X169.172 Y168.984 E.01047
G1 X169.172 Y175.016 E.17712
G1 X169.529 Y175.016 E.01047
G1 X169.529 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X169.529 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I1.215 J-.077 P1  F60000
G1 X169.106 Y163.398 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F10473
M204 S8000
G1 X161.21 Y163.398 E.26459
M73 P45 R7
G1 X161.21 Y156.602 E.22773
G1 X169.106 Y156.602 E.26459
G1 X169.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X169.339 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10473
M204 S5000
G1 X160.818 Y163.79 E.2645
G1 X160.818 Y156.21 E.23529
G1 X165.339 Y156.21 E.14034
G1 X165.739 Y156.21 E.01242
G1 X166.139 Y156.21 E.01242
G1 F9704.851
G1 X166.539 Y156.21 E.01242
G1 F8522.323
G1 X166.939 Y156.21 E.01242
G1 F7416.595
G1 X167.339 Y156.21 E.01242
G1 F6387.667
G1 X167.739 Y156.21 E.01242
G1 F5435.539
G1 X168.139 Y156.21 E.01242
G1 F4560.211
G1 X168.539 Y156.21 E.01242
G1 F3761.683
G1 X168.939 Y156.21 E.01242
G1 F3039.955
G1 X169.339 Y156.21 E.01242
G1 F2395.027
G1 X169.498 Y156.21 E.00494
G1 F2160
G1 X169.498 Y163.79 E.23529
G1 F2304.912
G1 X169.399 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X168.399 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I1.144 J.416 P1  F60000
G1 X168.692 Y162.984 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F10473
M204 S8000
G1 X168.692 Y157.076 E.20455
M204 S10000
G1 X167.929 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F10473
M204 S8000
G1 X168.278 Y162.884 E.01654
G1 X168.278 Y159.046 E.12861
G1 X164.274 Y163.05 E.18974
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I.834 J.887 P1  F60000
G1 X168.641 Y151.398 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F10473
M204 S8000
G1 X161.21 Y151.398 E.24901
G1 X161.21 Y144.602 E.22773
G1 X168.641 Y144.602 E.24901
G1 X168.641 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X169.033 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10473
M204 S5000
G1 X168.958 Y151.79 E.00231
G1 X160.818 Y151.79 E.25269
G1 X160.818 Y144.21 E.23529
G1 X166.958 Y144.21 E.19061
G1 X167.358 Y144.21 E.01242
G1 X167.758 Y144.21 E.01242
G1 F10197.847
G1 X168.158 Y144.21 E.01242
G1 F8984.692
G1 X168.558 Y144.21 E.01242
G1 F7848.337
G1 X168.958 Y144.21 E.01242
G1 F6788.782
G1 X169.033 Y144.21 E.00231
G1 F6600
G1 X169.033 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X168.958 Y151.79 E-.03634
G1 X168.054 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.6 I.193 J-1.202 P1  F60000
G1 X164.577 Y151.233 Z1.6
G1 Z1.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F10473
M204 S8000
G1 X168.292 Y147.518 E.17607
G1 X168.292 Y144.95 E.08603
G1 X167.022 Y144.95 E.04258
G1 X161.558 Y150.414 E.25893
G1 X161.558 Y146.576 E.12861
G1 X163.367 Y144.767 E.08573
; WIPE_START
G1 F18423.913
G1 X162.66 Y145.474 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z1.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 7/60
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 15
G1 X173.057 Y165.754 F60000
G1 Z1.4
G1 E.4 F1800
M106 S255
; FEATURE: Support transition
; LINE_WIDTH: 0.42
G1 F3000
M204 S8000
G1 X172.5 Y165.754 E.0173
G1 X172.5 Y177.263 E.35724
G1 X173.246 Y177.263 E.02315
G1 X173.246 Y165.754 E.35724
G1 X174.123 Y165.754 E.02722
G1 X174.123 Y177.263 E.35724
G1 X175 Y177.263 E.02722
G1 X175 Y165.754 E.35724
M204 S10000
G1 X175.377 Y165.754 F60000
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.43483
G1 X189.385 Y168.631 E.08931
G1 X175.377 Y168.631 E.43483
G1 X175.377 Y171.508 E.08931
G1 X189.385 Y171.508 E.43483
G1 X189.385 Y174.385 E.08931
G1 X175.377 Y174.385 E.43483
G1 X175.377 Y177.262 E.08931
G1 X189.385 Y177.262 E.43483
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I.038 J-1.216 P1  F60000
G1 X169.076 Y176.664 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X172.123 Y176.664 E.09458
G1 X172.123 Y175.787 E.02722
G1 X171.594 Y175.787 E.01642
G1 X171.594 Y174.91 E.02722
G1 X172.123 Y174.91 E.01642
G1 X172.123 Y174.033 E.02722
G1 X171.594 Y174.033 E.01642
G1 X171.594 Y173.156 E.02722
G1 X172.123 Y173.156 E.01642
G1 X172.123 Y172.279 E.02722
G1 X171.594 Y172.279 E.01642
G1 X171.594 Y171.402 E.02722
G1 X172.123 Y171.402 E.01642
G1 X172.123 Y170.525 E.02722
G1 X171.594 Y170.525 E.01642
G1 X171.594 Y169.648 E.02722
G1 X172.123 Y169.648 E.01642
G1 X172.123 Y168.771 E.02722
G1 X171.594 Y168.771 E.01642
G1 X171.594 Y167.894 E.02722
G1 X172.123 Y167.894 E.01642
G1 X172.123 Y167.017 E.02722
G1 X169.246 Y167.017 E.08932
G1 X169.246 Y166.139 E.02722
G1 X172.293 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X171.293 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-.289 J-1.182 P1  F60000
G1 X161.21 Y168.602 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X170.257 Y168.602 E.30319
G1 X170.257 Y175.398 E.22773
G1 X161.21 Y175.398 E.30319
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10765
M204 S5000
G1 X165.144 Y168.21 E.13429
G1 X165.544 Y168.21 E.01242
G1 F10730.384
G1 X165.944 Y168.21 E.01242
G1 F9484.967
G1 X166.344 Y168.21 E.01242
G1 F8316.35
G1 X166.744 Y168.21 E.01242
G1 F7224.532
G1 X167.144 Y168.21 E.01242
G1 F6209.515
G1 X167.544 Y168.21 E.01242
G1 F5271.298
G1 X167.944 Y168.21 E.01242
G1 F4409.88
G1 X168.344 Y168.21 E.01242
G1 F3625.263
G1 X168.744 Y168.21 E.01242
G1 F2917.445
G1 X169.144 Y168.21 E.01242
G1 F2286.428
G1 X169.544 Y168.21 E.01242
G1 F1732.211
G1 X169.944 Y168.21 E.01242
G1 F1254.793
G1 X170.344 Y168.21 E.01242
G1 F854.176
G1 X170.649 Y168.21 E.00948
G1 F600
G1 X170.649 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X170.344 Y175.79 E.00948
G1 F1254.793
G1 X169.944 Y175.79 E.01242
G1 F1732.211
G1 X169.544 Y175.79 E.01242
G1 F2286.428
G1 X169.144 Y175.79 E.01242
G1 F2917.445
G1 X168.744 Y175.79 E.01242
G1 F3625.263
G1 X168.344 Y175.79 E.01242
G1 F4409.88
G1 X167.944 Y175.79 E.01242
G1 F5271.298
G1 X167.544 Y175.79 E.01242
G1 F6209.515
G1 X167.144 Y175.79 E.01242
G1 F7224.532
G1 X166.744 Y175.79 E.01242
G1 F8316.35
G1 X166.344 Y175.79 E.01242
G1 F9484.967
G1 X165.944 Y175.79 E.01242
G1 F10730.384
G1 X165.544 Y175.79 E.01242
G1 F10765
G1 X165.144 Y175.79 E.01242
G1 X160.818 Y175.79 E.13429
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.256 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X169.137 Y175.05 E.07088
G1 X169.137 Y173.327 E.05773
G1 X164.76 Y168.95 E.2074
G1 X168.598 Y168.95 E.12861
G1 X169.32 Y169.672 E.0342
M204 S10000
G1 X169.875 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X169.519 Y168.984 E.01047
G1 X169.519 Y175.016 E.17712
G1 X169.875 Y175.016 E.01047
G1 X169.875 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 X169.875 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I1.213 J-.104 P1  F60000
G1 X169.306 Y163.398 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.2713
G1 X161.21 Y156.602 E.22773
G1 X169.306 Y156.602 E.2713
G1 X169.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X169.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10765
M204 S5000
G1 X160.818 Y163.79 E.27071
G1 X160.818 Y156.21 E.23529
G1 X165.539 Y156.21 E.14654
G1 X165.939 Y156.21 E.01242
G1 X166.339 Y156.21 E.01242
G1 F9704.851
G1 X166.739 Y156.21 E.01242
G1 F8522.323
G1 X167.139 Y156.21 E.01242
G1 F7416.595
G1 X167.539 Y156.21 E.01242
G1 F6387.667
G1 X167.939 Y156.21 E.01242
G1 F5435.539
G1 X168.339 Y156.21 E.01242
G1 F4560.211
G1 X168.739 Y156.21 E.01242
G1 F3761.683
G1 X169.139 Y156.21 E.01242
G1 F3039.955
G1 X169.539 Y156.21 E.01242
G1 F2395.027
G1 X169.698 Y156.21 E.00494
G1 F2160
G1 X169.698 Y163.79 E.23529
G1 F2304.912
G1 X169.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X168.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I1.144 J.416 P1  F60000
G1 X168.892 Y162.984 Z1.8
M73 P46 R7
G1 Z1.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X168.892 Y157.076 E.20455
M204 S10000
G1 X168.661 Y157.499 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X168.112 Y156.95 E.02601
G1 X164.274 Y156.95 E.12861
G1 X168.478 Y161.154 E.19922
G1 X168.478 Y163.05 E.06352
G1 X166.536 Y163.05 E.06509
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I1.047 J.62 P1  F60000
G1 X168.756 Y151.398 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.25288
G1 X161.21 Y144.602 E.22773
G1 X168.756 Y144.602 E.25288
G1 X168.756 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X169.148 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10765
M204 S5000
G1 X169.074 Y151.79 E.00231
G1 X160.818 Y151.79 E.25628
G1 X160.818 Y144.21 E.23529
G1 X167.074 Y144.21 E.19419
G1 X167.474 Y144.21 E.01242
G1 X167.874 Y144.21 E.01242
G1 F10197.847
G1 X168.274 Y144.21 E.01242
G1 F8984.692
G1 X168.674 Y144.21 E.01242
G1 F7848.337
G1 X169.074 Y144.21 E.01242
G1 F6788.782
G1 X169.148 Y144.21 E.00231
G1 F6600
G1 X169.148 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X169.074 Y151.79 E-.03634
G1 X168.169 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z1.8 I1.214 J.087 P1  F60000
G1 X168.591 Y145.915 Z1.8
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X167.626 Y144.95 E.04572
G1 X163.788 Y144.95 E.12861
G1 X168.408 Y149.57 E.21893
G1 X168.408 Y151.05 E.04959
G1 X166.05 Y151.05 E.07903
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z1.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 8/60
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
; OBJECT_ID: 15
G1 X169.738 Y165.584 F60000
G1 Z1.6
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X169.738 Y167.462 E.05828
G1 X170.615 Y167.462 E.02722
G1 X170.615 Y165.754 E.05301
G1 X171.492 Y165.754 E.02722
G1 X171.492 Y167.765 E.06241
M204 S10000
G1 X175.377 Y165.754 F60000
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.43483
G1 X189.385 Y168.631 E.08931
G1 X175.377 Y168.631 E.43483
G1 X175.377 Y171.508 E.08931
G1 X189.385 Y171.508 E.43483
G1 X189.385 Y174.385 E.08931
G1 X175.377 Y174.385 E.43483
G1 X175.377 Y177.262 E.08931
G1 X189.385 Y177.262 E.43483
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-.015 J-1.217 P1  F60000
G1 X175 Y177.432 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X175 Y165.754 E.36251
G1 X174.123 Y165.754 E.02722
G1 X174.123 Y177.263 E.35724
G1 X173.246 Y177.263 E.02722
G1 X173.246 Y165.754 E.35724
G1 X172.369 Y165.754 E.02722
G1 X172.369 Y177.263 E.35724
G1 X171.492 Y177.263 E.02722
G1 X171.492 Y176.475 E.02444
G1 X171.429 Y176.538 E.00276
G1 X170.615 Y176.538 E.02527
G1 X170.615 Y177.263 E.02248
G1 X169.738 Y177.263 E.02722
G1 X169.738 Y176.369 E.02775
; COOLING_NODE: 0
; WIPE_START
G1 X169.738 Y177.263 E-.33974
G1 X169.844 Y177.263 E-.04027
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I.862 J-.859 P1  F60000
G1 X161.21 Y168.602 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17082
M204 S8000
G1 X170.604 Y168.602 E.31479
G1 X170.604 Y175.398 E.22773
G1 X161.21 Y175.398 E.31479
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10848
M204 S5000
G1 X165.49 Y168.21 E.14504
G1 X165.89 Y168.21 E.01242
G1 F10730.384
G1 X166.29 Y168.21 E.01242
G1 F9484.967
G1 X166.69 Y168.21 E.01242
G1 F8316.35
G1 X167.09 Y168.21 E.01242
G1 F7224.532
G1 X167.49 Y168.21 E.01242
G1 F6209.515
G1 X167.89 Y168.21 E.01242
G1 F5271.298
G1 X168.29 Y168.21 E.01242
G1 F4409.88
G1 X168.69 Y168.21 E.01242
G1 F3625.263
G1 X169.09 Y168.21 E.01242
G1 F2917.445
G1 X169.49 Y168.21 E.01242
G1 F2286.428
G1 X169.89 Y168.21 E.01242
G1 F1732.211
G1 X170.29 Y168.21 E.01242
G1 F1254.793
G1 X170.69 Y168.21 E.01242
G1 F854.176
G1 X170.996 Y168.21 E.00948
G1 F600
G1 X170.996 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X170.69 Y175.79 E.00948
G1 F1254.793
G1 X170.29 Y175.79 E.01242
G1 F1732.211
G1 X169.89 Y175.79 E.01242
G1 F2286.428
G1 X169.49 Y175.79 E.01242
G1 F2917.445
G1 X169.09 Y175.79 E.01242
G1 F3625.263
G1 X168.69 Y175.79 E.01242
G1 F4409.88
G1 X168.29 Y175.79 E.01242
G1 F5271.298
G1 X167.89 Y175.79 E.01242
G1 F6209.515
G1 X167.49 Y175.79 E.01242
G1 F7224.532
G1 X167.09 Y175.79 E.01242
G1 F8316.35
G1 X166.69 Y175.79 E.01242
G1 F9484.967
G1 X166.29 Y175.79 E.01242
G1 F10730.384
G1 X165.89 Y175.79 E.01242
G1 F10848
G1 X165.49 Y175.79 E.01242
G1 X160.818 Y175.79 E.14504
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.257 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I-1.169 J-.338 P1  F60000
G1 X161.375 Y169.787 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17082
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.483 Y169.355 E.26989
G1 X169.483 Y173.193 E.12861
G1 X167.443 Y175.233 E.09669
M204 S10000
G1 X170.222 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X169.865 Y168.984 E.01047
G1 X169.865 Y175.016 E.17712
G1 X170.222 Y175.016 E.01047
G1 X170.222 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 X170.222 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I1.21 J-.13 P1  F60000
G1 X169.506 Y163.398 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17082
M204 S8000
G1 X161.21 Y163.398 E.278
G1 X161.21 Y156.602 E.22773
G1 X169.506 Y156.602 E.278
G1 X169.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X169.898 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X169.739 Y163.79 E.00494
G1 F6674.092
G1 X169.339 Y163.79 E.01242
G1 F7724.985
G1 X168.939 Y163.79 E.01242
G1 F8852.677
G1 X168.539 Y163.79 E.01242
G1 F10057.169
G1 X168.139 Y163.79 E.01242
G1 F10848
G1 X167.739 Y163.79 E.01242
G1 X167.339 Y163.79 E.01242
G1 X160.818 Y163.79 E.20242
G1 X160.818 Y156.21 E.23529
G1 X165.739 Y156.21 E.15275
G1 X166.139 Y156.21 E.01242
G1 X166.539 Y156.21 E.01242
G1 F9704.851
G1 X166.939 Y156.21 E.01242
G1 F8522.323
G1 X167.339 Y156.21 E.01242
G1 F7416.595
G1 X167.739 Y156.21 E.01242
G1 F6387.667
G1 X168.139 Y156.21 E.01242
G1 F5435.539
G1 X168.539 Y156.21 E.01242
G1 F4560.211
G1 X168.939 Y156.21 E.01242
G1 F3761.683
G1 X169.339 Y156.21 E.01242
G1 F3039.955
G1 X169.739 Y156.21 E.01242
G1 F2395.027
G1 X169.898 Y156.21 E.00494
G1 F2160
G1 X169.898 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X169.739 Y163.79 E-.06458
G1 X169.339 Y163.79 E-.152
G1 X168.939 Y163.79 E-.152
G1 X168.909 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I1.187 J.27 P1  F60000
G1 X169.092 Y162.984 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X169.092 Y157.076 E.20455
M204 S10000
G1 X167.929 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17082
M204 S8000
G1 X168.678 Y162.484 E.03549
G1 X168.678 Y158.646 E.12861
G1 X164.274 Y163.05 E.2087
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2 I.818 J.901 P1  F60000
G1 X168.872 Y151.398 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F17082
M204 S8000
G1 X161.21 Y151.398 E.25675
G1 X161.21 Y144.602 E.22773
G1 X168.872 Y144.602 E.25675
G1 X168.872 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X169.264 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10848
M204 S5000
G1 X169.189 Y151.79 E.00231
G1 X160.818 Y151.79 E.25986
G1 X160.818 Y144.21 E.23529
G1 X167.189 Y144.21 E.19778
G1 X167.589 Y144.21 E.01242
G1 X167.989 Y144.21 E.01242
G1 F10197.847
G1 X168.389 Y144.21 E.01242
G1 F8984.692
G1 X168.789 Y144.21 E.01242
G1 F7848.337
G1 X169.189 Y144.21 E.01242
G1 F6788.782
G1 X169.264 Y144.21 E.00231
G1 F6600
G1 X169.264 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X169.189 Y151.79 E-.03634
G1 X168.285 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P47 R7
G3 Z2 I.181 J-1.203 P1  F60000
G1 X164.577 Y151.233 Z2
G1 Z1.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17082
M204 S8000
G1 X168.523 Y147.287 E.18701
G1 X168.523 Y144.95 E.07829
G1 X167.022 Y144.95 E.05032
G1 X161.558 Y150.414 E.25893
G1 X161.558 Y146.576 E.12861
G1 X163.367 Y144.767 E.08573
; WIPE_START
G1 F18423.913
G1 X162.66 Y145.474 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 9/60
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
; OBJECT_ID: 15
G1 X175.377 Y165.754 F60000
G1 Z1.8
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.43483
G1 X189.385 Y168.631 E.08931
G1 X175.377 Y168.631 E.43483
G1 X175.377 Y171.508 E.08931
G1 X189.385 Y171.508 E.43483
G1 X189.385 Y174.385 E.08931
G1 X175.377 Y174.385 E.43483
G1 X175.377 Y177.262 E.08931
G1 X189.385 Y177.262 E.43483
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I.784 J-.931 P1  F60000
G1 X175.17 Y166.139 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X169.246 Y166.139 E.18389
G1 X169.246 Y167.017 E.02722
G1 X175 Y167.017 E.17862
G1 X175 Y167.894 E.02722
G1 X172.287 Y167.894 E.08422
G1 X172.287 Y168.771 E.02722
G1 X175 Y168.771 E.08422
G1 X175 Y169.648 E.02722
G1 X172.287 Y169.648 E.08422
G1 X172.287 Y170.525 E.02722
G1 X175 Y170.525 E.08422
G1 X175 Y171.402 E.02722
G1 X172.287 Y171.402 E.08422
G1 X172.287 Y172.279 E.02722
G1 X175 Y172.279 E.08422
G1 X175 Y173.156 E.02722
G1 X172.287 Y173.156 E.08422
G1 X172.287 Y174.033 E.02722
G1 X175 Y174.033 E.08422
G1 X175 Y174.91 E.02722
G1 X172.287 Y174.91 E.08422
G1 X172.287 Y175.787 E.02722
G1 X175 Y175.787 E.08422
G1 X175 Y176.664 E.02722
G1 X169.076 Y176.664 E.18389
; COOLING_NODE: 0
; WIPE_START
G1 X170.076 Y176.664 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I.819 J-.9 P1  F60000
G1 X161.21 Y168.602 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15991
M204 S8000
G1 X170.95 Y168.602 E.3264
G1 X170.95 Y175.398 E.22773
G1 X161.21 Y175.398 E.3264
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10941
M204 S5000
G1 X165.837 Y168.21 E.1558
G1 X166.237 Y168.21 E.01242
G1 F10730.384
G1 X166.637 Y168.21 E.01242
G1 F9484.967
G1 X167.037 Y168.21 E.01242
G1 F8316.35
G1 X167.437 Y168.21 E.01242
G1 F7224.532
G1 X167.837 Y168.21 E.01242
G1 F6209.515
G1 X168.237 Y168.21 E.01242
G1 F5271.298
G1 X168.637 Y168.21 E.01242
G1 F4409.88
G1 X169.037 Y168.21 E.01242
G1 F3625.263
G1 X169.437 Y168.21 E.01242
G1 F2917.445
G1 X169.837 Y168.21 E.01242
G1 F2286.428
G1 X170.237 Y168.21 E.01242
G1 F1732.211
G1 X170.637 Y168.21 E.01242
G1 F1254.793
G1 X171.037 Y168.21 E.01242
G1 F854.176
G1 X171.342 Y168.21 E.00948
G1 F600
G1 X171.342 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X171.037 Y175.79 E.00948
G1 F1254.793
G1 X170.637 Y175.79 E.01242
G1 F1732.211
G1 X170.237 Y175.79 E.01242
G1 F2286.428
G1 X169.837 Y175.79 E.01242
G1 F2917.445
G1 X169.437 Y175.79 E.01242
G1 F3625.263
G1 X169.037 Y175.79 E.01242
G1 F4409.88
G1 X168.637 Y175.79 E.01242
G1 F5271.298
G1 X168.237 Y175.79 E.01242
G1 F6209.515
G1 X167.837 Y175.79 E.01242
G1 F7224.532
G1 X167.437 Y175.79 E.01242
G1 F8316.35
G1 X167.037 Y175.79 E.01242
G1 F9484.967
G1 X166.637 Y175.79 E.01242
G1 F10730.384
G1 X166.237 Y175.79 E.01242
G1 F10941
G1 X165.837 Y175.79 E.01242
G1 X160.818 Y175.79 E.1558
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.258 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15991
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X169.83 Y175.05 E.09409
G1 X169.83 Y174.02 E.03452
G1 X164.76 Y168.95 E.24024
G1 X168.598 Y168.95 E.12861
G1 X170.013 Y170.365 E.06703
M204 S10000
G1 X170.568 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X170.212 Y168.984 E.01047
G1 X170.212 Y175.016 E.17712
G1 X170.568 Y175.016 E.01047
G1 X170.568 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 X170.568 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I1.207 J-.157 P1  F60000
G1 X169.706 Y163.398 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15991
M204 S8000
G1 X161.21 Y163.398 E.2847
G1 X161.21 Y156.602 E.22773
G1 X169.706 Y156.602 E.2847
G1 X169.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X169.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10941
M204 S5000
G1 X160.818 Y163.79 E.28312
G1 X160.818 Y156.21 E.23529
G1 X165.939 Y156.21 E.15896
G1 X166.339 Y156.21 E.01242
G1 X166.739 Y156.21 E.01242
G1 F9704.851
G1 X167.139 Y156.21 E.01242
G1 F8522.323
G1 X167.539 Y156.21 E.01242
G1 F7416.595
G1 X167.939 Y156.21 E.01242
G1 F6387.667
G1 X168.339 Y156.21 E.01242
G1 F5435.539
G1 X168.739 Y156.21 E.01242
G1 F4560.211
G1 X169.139 Y156.21 E.01242
G1 F3761.683
G1 X169.539 Y156.21 E.01242
G1 F3039.955
G1 X169.939 Y156.21 E.01242
G1 F2395.027
G1 X170.098 Y156.21 E.00494
G1 F2160
G1 X170.098 Y163.79 E.23529
G1 F2304.912
G1 X169.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X168.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I1.144 J.416 P1  F60000
G1 X169.292 Y162.984 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X169.292 Y157.076 E.20455
M204 S10000
G1 X169.061 Y157.899 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15991
M204 S8000
G1 X168.112 Y156.95 E.04497
G1 X164.274 Y156.95 E.12861
G1 X168.878 Y161.554 E.21817
G1 X168.878 Y163.05 E.05012
G1 X166.536 Y163.05 E.07849
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I1.038 J.635 P1  F60000
G1 X168.987 Y151.398 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F15991
M204 S8000
G1 X161.21 Y151.398 E.26062
G1 X161.21 Y144.602 E.22773
G1 X168.987 Y144.602 E.26062
G1 X168.987 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X169.379 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10941
M204 S5000
G1 X169.305 Y151.79 E.00231
G1 X160.818 Y151.79 E.26344
G1 X160.818 Y144.21 E.23529
G1 X167.305 Y144.21 E.20136
G1 X167.705 Y144.21 E.01242
G1 X168.105 Y144.21 E.01242
G1 F10197.847
G1 X168.505 Y144.21 E.01242
G1 F8984.692
G1 X168.905 Y144.21 E.01242
G1 F7848.337
G1 X169.305 Y144.21 E.01242
G1 F6788.782
G1 X169.379 Y144.21 E.00231
G1 F6600
G1 X169.379 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X169.305 Y151.79 E-.03634
G1 X168.4 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.2 I1.214 J.091 P1  F60000
G1 X168.822 Y146.146 Z2.2
G1 Z1.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15991
M204 S8000
G1 X167.626 Y144.95 E.05667
G1 X163.788 Y144.95 E.12861
G1 X168.639 Y149.801 E.22987
G1 X168.639 Y151.05 E.04185
G1 X166.05 Y151.05 E.08676
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z2.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 10/60
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 15
G1 X175.377 Y165.754 F60000
G1 Z2
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.43483
G1 X189.385 Y168.631 E.08931
G1 X175.377 Y168.631 E.43483
G1 X175.377 Y171.508 E.08931
G1 X189.385 Y171.508 E.43483
G1 X189.385 Y174.385 E.08931
G1 X175.377 Y174.385 E.43483
G1 X175.377 Y177.262 E.08931
G1 X189.385 Y177.262 E.43483
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-.015 J-1.217 P1  F60000
M73 P48 R7
G1 X175 Y177.432 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X175 Y165.754 E.3625
G1 X174.123 Y165.754 E.02722
G1 X174.123 Y177.263 E.35724
G1 X173.246 Y177.263 E.02722
G1 X173.246 Y165.754 E.35724
G1 X172.369 Y165.754 E.02722
G1 X172.369 Y167.612 E.05766
G1 X172.633 Y167.839 E.01083
G1 X172.633 Y176.161 E.25831
G1 X172.369 Y176.388 E.01083
G1 X172.369 Y177.432 E.0324
; COOLING_NODE: 0
; WIPE_START
G1 X172.369 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I.699 J-.996 P1  F60000
G1 X161.21 Y168.602 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14689
M204 S8000
G1 X171.297 Y168.602 E.33801
G1 X171.297 Y175.398 E.22773
G1 X161.21 Y175.398 E.33801
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11035
M204 S5000
G1 X166.183 Y168.21 E.16655
G1 X166.583 Y168.21 E.01242
G1 F10730.384
G1 X166.983 Y168.21 E.01242
G1 F9484.967
G1 X167.383 Y168.21 E.01242
G1 F8316.35
G1 X167.783 Y168.21 E.01242
G1 F7224.532
G1 X168.183 Y168.21 E.01242
G1 F6209.515
G1 X168.583 Y168.21 E.01242
G1 F5271.298
G1 X168.983 Y168.21 E.01242
G1 F4409.88
G1 X169.383 Y168.21 E.01242
G1 F3625.263
G1 X169.783 Y168.21 E.01242
G1 F2917.445
G1 X170.183 Y168.21 E.01242
G1 F2286.428
G1 X170.583 Y168.21 E.01242
G1 F1732.211
G1 X170.983 Y168.21 E.01242
G1 F1254.793
G1 X171.383 Y168.21 E.01242
G1 F854.176
G1 X171.689 Y168.21 E.00948
G1 F600
G1 X171.689 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X171.383 Y175.79 E.00948
G1 F1254.793
G1 X170.983 Y175.79 E.01242
G1 F1732.211
G1 X170.583 Y175.79 E.01242
G1 F2286.428
G1 X170.183 Y175.79 E.01242
G1 F2917.445
G1 X169.783 Y175.79 E.01242
G1 F3625.263
G1 X169.383 Y175.79 E.01242
G1 F4409.88
G1 X168.983 Y175.79 E.01242
G1 F5271.298
G1 X168.583 Y175.79 E.01242
G1 F6209.515
G1 X168.183 Y175.79 E.01242
G1 F7224.532
G1 X167.783 Y175.79 E.01242
G1 F8316.35
G1 X167.383 Y175.79 E.01242
G1 F9484.967
G1 X166.983 Y175.79 E.01242
G1 F10730.384
G1 X166.583 Y175.79 E.01242
G1 F11035
G1 X166.183 Y175.79 E.01242
G1 X160.818 Y175.79 E.16655
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.259 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I-1.169 J-.339 P1  F60000
G1 X161.375 Y169.787 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14689
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X170.176 Y168.95 E.00967
G1 X170.176 Y172.5 E.11894
G1 X167.443 Y175.233 E.12952
M204 S10000
G1 X170.915 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F14689
M204 S8000
G1 X170.558 Y168.984 E.01047
G1 X170.558 Y175.016 E.17712
G1 X170.915 Y175.016 E.01047
G1 X170.915 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X170.915 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I1.203 J-.183 P1  F60000
G1 X169.906 Y163.398 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14689
M204 S8000
G1 X161.21 Y163.398 E.2914
G1 X161.21 Y156.602 E.22773
G1 X169.906 Y156.602 E.2914
G1 X169.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X170.298 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X170.139 Y163.79 E.00494
G1 F6674.092
G1 X169.739 Y163.79 E.01242
G1 F7724.985
G1 X169.339 Y163.79 E.01242
G1 F8852.677
G1 X168.939 Y163.79 E.01242
G1 F10057.169
G1 X168.539 Y163.79 E.01242
G1 F11035
G1 X168.139 Y163.79 E.01242
G1 X167.739 Y163.79 E.01242
G1 X160.818 Y163.79 E.21483
G1 X160.818 Y156.21 E.23529
G1 X166.139 Y156.21 E.16517
G1 X166.539 Y156.21 E.01242
G1 F10964.179
G1 X166.939 Y156.21 E.01242
G1 F9704.851
G1 X167.339 Y156.21 E.01242
G1 F8522.323
G1 X167.739 Y156.21 E.01242
G1 F7416.595
G1 X168.139 Y156.21 E.01242
G1 F6387.667
G1 X168.539 Y156.21 E.01242
G1 F5435.539
G1 X168.939 Y156.21 E.01242
G1 F4560.211
G1 X169.339 Y156.21 E.01242
G1 F3761.683
G1 X169.739 Y156.21 E.01242
G1 F3039.955
G1 X170.139 Y156.21 E.01242
G1 F2395.027
G1 X170.298 Y156.21 E.00494
G1 F2160
G1 X170.298 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X170.139 Y163.79 E-.06458
G1 X169.739 Y163.79 E-.152
G1 X169.339 Y163.79 E-.152
G1 X169.309 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I1.187 J.27 P1  F60000
G1 X169.492 Y162.984 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F14689
M204 S8000
G1 X169.492 Y157.076 E.20455
M204 S10000
G1 X167.929 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14689
M204 S8000
G1 X169.078 Y162.084 E.05445
G1 X169.078 Y158.246 E.12861
G1 X164.274 Y163.05 E.22765
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I.803 J.914 P1  F60000
G1 X169.103 Y151.398 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F14689
M204 S8000
G1 X161.21 Y151.398 E.26449
G1 X161.21 Y144.602 E.22773
G1 X169.103 Y144.602 E.26449
G1 X169.103 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X169.495 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11035
M204 S5000
G1 X169.42 Y151.79 E.00231
G1 X160.818 Y151.79 E.26703
G1 X160.818 Y144.21 E.23529
G1 X167.42 Y144.21 E.20495
G1 X167.82 Y144.21 E.01242
G1 X168.22 Y144.21 E.01242
G1 F10197.847
G1 X168.62 Y144.21 E.01242
G1 F8984.692
G1 X169.02 Y144.21 E.01242
G1 F7848.337
G1 X169.42 Y144.21 E.01242
G1 F6788.782
G1 X169.495 Y144.21 E.00231
G1 F6600
G1 X169.495 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X169.42 Y151.79 E-.03634
G1 X168.516 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.4 I1.198 J-.216 P1  F60000
G1 X168.415 Y151.233 Z2.4
G1 Z2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14689
M204 S8000
G1 X168.754 Y150.894 E.01607
G1 X168.754 Y147.056 E.12861
G1 X164.76 Y151.05 E.18927
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z2.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 11/60
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
; OBJECT_ID: 15
G1 X175.377 Y165.754 F60000
G1 Z2.2
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.43483
G1 X189.385 Y168.631 E.08931
G1 X175.377 Y168.631 E.43483
G1 X175.377 Y171.508 E.08931
G1 X189.385 Y171.508 E.43483
G1 X189.385 Y174.385 E.08931
G1 X175.377 Y174.385 E.43483
G1 X175.377 Y177.262 E.08931
G1 X189.385 Y177.262 E.43483
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I.044 J-1.216 P1  F60000
G1 X171.953 Y176.664 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X175 Y176.664 E.09458
G1 X175 Y175.787 E.02722
G1 X172.98 Y175.787 E.06271
G1 X172.98 Y174.91 E.02722
G1 X175 Y174.91 E.06271
G1 X175 Y174.033 E.02722
G1 X172.98 Y174.033 E.06271
G1 X172.98 Y173.156 E.02722
G1 X175 Y173.156 E.06271
G1 X175 Y172.279 E.02722
G1 X172.98 Y172.279 E.06271
G1 X172.98 Y171.402 E.02722
G1 X175 Y171.402 E.06271
G1 X175 Y170.525 E.02722
G1 X172.98 Y170.525 E.06271
G1 X172.98 Y169.648 E.02722
G1 X175 Y169.648 E.06271
G1 X175 Y168.771 E.02722
G1 X172.98 Y168.771 E.06271
G1 X172.98 Y167.894 E.02722
G1 X175 Y167.894 E.06271
G1 X175 Y167.017 E.02722
G1 X172.123 Y167.017 E.08932
G1 X172.123 Y166.139 E.02722
G1 X175.17 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X174.17 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-.227 J-1.196 P1  F60000
G1 X161.21 Y168.602 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13239
M204 S8000
G1 X171.643 Y168.602 E.34962
G1 X171.643 Y175.398 E.22773
G1 X161.21 Y175.398 E.34962
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11125
M204 S5000
G1 X166.53 Y168.21 E.1773
G1 X166.93 Y168.21 E.01242
G1 F10730.384
G1 X167.33 Y168.21 E.01242
G1 F9484.967
G1 X167.73 Y168.21 E.01242
G1 F8316.35
G1 X168.13 Y168.21 E.01242
G1 F7224.532
G1 X168.53 Y168.21 E.01242
G1 F6209.515
G1 X168.93 Y168.21 E.01242
G1 F5271.298
G1 X169.33 Y168.21 E.01242
G1 F4409.88
G1 X169.73 Y168.21 E.01242
G1 F3625.263
G1 X170.13 Y168.21 E.01242
G1 F2917.445
M73 P49 R7
G1 X170.53 Y168.21 E.01242
G1 F2286.428
G1 X170.93 Y168.21 E.01242
G1 F1732.211
G1 X171.33 Y168.21 E.01242
G1 F1254.793
G1 X171.73 Y168.21 E.01242
G1 F854.176
G1 X172.035 Y168.21 E.00948
G1 F600
G1 X172.035 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X171.73 Y175.79 E.00948
G1 F1254.793
G1 X171.33 Y175.79 E.01242
G1 F1732.211
G1 X170.93 Y175.79 E.01242
G1 F2286.428
G1 X170.53 Y175.79 E.01242
G1 F2917.445
G1 X170.13 Y175.79 E.01242
G1 F3625.263
G1 X169.73 Y175.79 E.01242
G1 F4409.88
G1 X169.33 Y175.79 E.01242
G1 F5271.298
G1 X168.93 Y175.79 E.01242
G1 F6209.515
G1 X168.53 Y175.79 E.01242
G1 F7224.532
G1 X168.13 Y175.79 E.01242
G1 F8316.35
G1 X167.73 Y175.79 E.01242
G1 F9484.967
G1 X167.33 Y175.79 E.01242
G1 F10730.384
G1 X166.93 Y175.79 E.01242
G1 F11125
G1 X166.53 Y175.79 E.01242
G1 X160.818 Y175.79 E.1773
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.26 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13239
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X170.523 Y175.05 E.11731
G1 X170.523 Y174.712 E.0113
G1 X164.76 Y168.95 E.27307
G1 X168.598 Y168.95 E.12861
G1 X170.706 Y171.058 E.09987
M204 S10000
G1 X171.261 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F13239
M204 S8000
G1 X170.904 Y168.984 E.01047
G1 X170.904 Y175.016 E.17712
G1 X171.261 Y175.016 E.01047
G1 X171.261 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X171.261 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I1.199 J-.208 P1  F60000
G1 X170.106 Y163.398 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13239
M204 S8000
G1 X161.21 Y163.398 E.2981
G1 X161.21 Y156.602 E.22773
G1 X170.106 Y156.602 E.2981
G1 X170.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X170.339 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11125
M204 S5000
G1 X160.818 Y163.79 E.29554
G1 X160.818 Y156.21 E.23529
G1 X166.339 Y156.21 E.17138
G1 X166.739 Y156.21 E.01242
G1 F10964.179
G1 X167.139 Y156.21 E.01242
G1 F9704.851
G1 X167.539 Y156.21 E.01242
G1 F8522.323
G1 X167.939 Y156.21 E.01242
G1 F7416.595
G1 X168.339 Y156.21 E.01242
G1 F6387.667
G1 X168.739 Y156.21 E.01242
G1 F5435.539
G1 X169.139 Y156.21 E.01242
G1 F4560.211
G1 X169.539 Y156.21 E.01242
G1 F3761.683
G1 X169.939 Y156.21 E.01242
G1 F3039.955
G1 X170.339 Y156.21 E.01242
G1 F2395.027
G1 X170.498 Y156.21 E.00494
G1 F2160
G1 X170.498 Y163.79 E.23529
G1 F2304.912
G1 X170.399 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X169.399 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I1.144 J.416 P1  F60000
G1 X169.692 Y162.984 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F13239
M204 S8000
G1 X169.692 Y157.076 E.20455
M204 S10000
G1 X169.461 Y158.299 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13239
M204 S8000
G1 X168.112 Y156.95 E.06393
G1 X164.274 Y156.95 E.12861
G1 X169.278 Y161.954 E.23713
G1 X169.278 Y163.05 E.03671
G1 X166.536 Y163.05 E.0919
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I1.028 J.651 P1  F60000
G1 X169.218 Y151.398 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F13239
M204 S8000
G1 X161.21 Y151.398 E.26836
G1 X161.21 Y144.602 E.22773
G1 X169.218 Y144.602 E.26836
G1 X169.218 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X169.61 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11125
M204 S5000
G1 X169.536 Y151.79 E.00231
G1 X160.818 Y151.79 E.27061
G1 X160.818 Y144.21 E.23529
G1 X167.536 Y144.21 E.20853
G1 X167.936 Y144.21 E.01242
G1 X168.336 Y144.21 E.01242
G1 F10197.847
G1 X168.736 Y144.21 E.01242
G1 F8984.692
G1 X169.136 Y144.21 E.01242
G1 F7848.337
G1 X169.536 Y144.21 E.01242
G1 F6788.782
G1 X169.61 Y144.21 E.00231
G1 F6600
G1 X169.61 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X169.536 Y151.79 E-.03634
G1 X168.631 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.6 I1.213 J.095 P1  F60000
G1 X169.053 Y146.377 Z2.6
G1 Z2.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13239
M204 S8000
G1 X167.626 Y144.95 E.06761
G1 X163.788 Y144.95 E.12861
G1 X168.87 Y150.032 E.24082
G1 X168.87 Y151.05 E.03411
G1 X166.05 Y151.05 E.0945
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z2.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 12/60
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
; OBJECT_ID: 15
G1 X172.369 Y167.631 F60000
G1 Z2.4
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X172.369 Y165.754 E.05827
G1 X173.246 Y165.754 E.02722
G1 X173.246 Y177.263 E.35724
G1 X174.123 Y177.263 E.02722
G1 X174.123 Y165.754 E.35724
G1 X175 Y165.754 E.02722
G1 X175 Y177.432 E.3625
; WIPE_START
G1 X175 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-.432 J-1.138 P1  F60000
G1 X172.369 Y177.432 Z2.8
G1 Z2.4
G1 E.4 F1800
G1 F4800
M204 S8000
G1 X172.369 Y176.369 E.03301
; WIPE_START
G1 X172.369 Y177.369 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I1.178 J.305 P1  F60000
G1 X175.377 Y165.754 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.43483
G1 X189.385 Y168.631 E.08931
G1 X175.377 Y168.631 E.43483
G1 X175.377 Y171.508 E.08931
G1 X189.385 Y171.508 E.43483
G1 X189.385 Y174.385 E.08931
G1 X175.377 Y174.385 E.43483
G1 X175.377 Y177.262 E.08931
G1 X189.385 Y177.262 E.43483
; COOLING_NODE: 0
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I.37 J-1.16 P1  F60000
G1 X161.21 Y168.602 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14336
M204 S8000
G1 X171.989 Y168.602 E.36123
G1 X171.989 Y175.398 E.22773
G1 X161.21 Y175.398 E.36123
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11210
M204 S5000
G1 X166.876 Y168.21 E.18805
G1 X167.276 Y168.21 E.01242
G1 F10730.384
G1 X167.676 Y168.21 E.01242
G1 F9484.967
G1 X168.076 Y168.21 E.01242
G1 F8316.35
G1 X168.476 Y168.21 E.01242
G1 F7224.532
G1 X168.876 Y168.21 E.01242
G1 F6209.515
G1 X169.276 Y168.21 E.01242
G1 F5271.298
G1 X169.676 Y168.21 E.01242
G1 F4409.88
G1 X170.076 Y168.21 E.01242
G1 F3625.263
G1 X170.476 Y168.21 E.01242
G1 F2917.445
G1 X170.876 Y168.21 E.01242
G1 F2286.428
G1 X171.276 Y168.21 E.01242
G1 F1732.211
G1 X171.676 Y168.21 E.01242
G1 F1254.793
G1 X172.076 Y168.21 E.01242
G1 F854.176
G1 X172.381 Y168.21 E.00948
G1 F600
G1 X172.381 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X172.076 Y175.79 E.00948
G1 F1254.793
G1 X171.676 Y175.79 E.01242
G1 F1732.211
G1 X171.276 Y175.79 E.01242
G1 F2286.428
G1 X170.876 Y175.79 E.01242
G1 F2917.445
G1 X170.476 Y175.79 E.01242
G1 F3625.263
G1 X170.076 Y175.79 E.01242
G1 F4409.88
G1 X169.676 Y175.79 E.01242
G1 F5271.298
G1 X169.276 Y175.79 E.01242
G1 F6209.515
G1 X168.876 Y175.79 E.01242
G1 F7224.532
G1 X168.476 Y175.79 E.01242
G1 F8316.35
G1 X168.076 Y175.79 E.01242
G1 F9484.967
G1 X167.676 Y175.79 E.01242
G1 F10730.384
G1 X167.276 Y175.79 E.01242
G1 F11210
G1 X166.876 Y175.79 E.01242
G1 X160.818 Y175.79 E.18805
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.26 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I-1.169 J-.339 P1  F60000
G1 X161.375 Y169.787 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14336
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X170.869 Y168.95 E.03289
G1 X170.869 Y171.807 E.09573
G1 X167.443 Y175.233 E.16236
M204 S10000
M73 P50 R7
G1 X171.607 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F14336
M204 S8000
G1 X171.251 Y168.984 E.01047
G1 X171.251 Y175.016 E.17712
G1 X171.607 Y175.016 E.01047
G1 X171.607 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X171.607 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I1.194 J-.234 P1  F60000
G1 X170.306 Y163.398 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14336
M204 S8000
G1 X161.21 Y163.398 E.30481
G1 X161.21 Y156.602 E.22773
G1 X170.306 Y156.602 E.30481
G1 X170.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X170.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11210
M204 S5000
G1 X160.818 Y163.79 E.30175
G1 X160.818 Y156.21 E.23529
G1 X166.539 Y156.21 E.17758
G1 X166.939 Y156.21 E.01242
G1 F10964.179
G1 X167.339 Y156.21 E.01242
G1 F9704.851
G1 X167.739 Y156.21 E.01242
G1 F8522.323
G1 X168.139 Y156.21 E.01242
G1 F7416.595
G1 X168.539 Y156.21 E.01242
G1 F6387.667
G1 X168.939 Y156.21 E.01242
G1 F5435.539
G1 X169.339 Y156.21 E.01242
G1 F4560.211
G1 X169.739 Y156.21 E.01242
G1 F3761.683
G1 X170.139 Y156.21 E.01242
G1 F3039.955
G1 X170.539 Y156.21 E.01242
G1 F2395.027
G1 X170.698 Y156.21 E.00494
G1 F2160
G1 X170.698 Y163.79 E.23529
G1 F2304.912
G1 X170.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X169.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I1.144 J.416 P1  F60000
G1 X169.892 Y162.984 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F14336
M204 S8000
G1 X169.892 Y157.076 E.20455
M204 S10000
G1 X167.929 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14336
M204 S8000
G1 X169.478 Y161.684 E.0734
G1 X169.478 Y157.846 E.12861
G1 X164.274 Y163.05 E.24661
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I.788 J.927 P1  F60000
G1 X169.334 Y151.398 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F14336
M204 S8000
G1 X161.21 Y151.398 E.27223
G1 X161.21 Y144.602 E.22773
G1 X169.334 Y144.602 E.27223
G1 X169.334 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X169.726 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11210
M204 S5000
G1 X169.651 Y151.79 E.00231
G1 X160.818 Y151.79 E.2742
G1 X160.818 Y144.21 E.23529
G1 X167.651 Y144.21 E.21212
G1 X168.051 Y144.21 E.01242
G1 X168.451 Y144.21 E.01242
G1 F10197.847
G1 X168.851 Y144.21 E.01242
G1 F8984.692
G1 X169.251 Y144.21 E.01242
G1 F7848.337
G1 X169.651 Y144.21 E.01242
G1 F6788.782
G1 X169.726 Y144.21 E.00231
G1 F6600
G1 X169.726 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X169.651 Y151.79 E-.03634
G1 X168.747 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z2.8 I1.046 J-.622 P1  F60000
G1 X168.415 Y151.233 Z2.8
G1 Z2.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14336
M204 S8000
G1 X168.985 Y150.663 E.02701
G1 X168.985 Y146.825 E.12861
G1 X164.76 Y151.05 E.20022
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z2.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 13/60
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
; OBJECT_ID: 15
G1 X175.377 Y165.754 F60000
G1 Z2.6
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.43483
G1 X189.385 Y168.631 E.08931
G1 X175.377 Y168.631 E.43483
G1 X175.377 Y171.508 E.08931
G1 X189.385 Y171.508 E.43483
G1 X189.385 Y174.385 E.08931
G1 X175.377 Y174.385 E.43483
G1 X175.377 Y177.262 E.08931
G1 X189.385 Y177.262 E.43483
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I.044 J-1.216 P1  F60000
G1 X171.953 Y176.664 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X175 Y176.664 E.09458
G1 X175 Y175.787 E.02722
G1 X173.673 Y175.787 E.04121
G1 X173.673 Y174.91 E.02722
G1 X175 Y174.91 E.04121
G1 X175 Y174.033 E.02722
G1 X173.673 Y174.033 E.04121
G1 X173.673 Y173.156 E.02722
G1 X175 Y173.156 E.04121
G1 X175 Y172.279 E.02722
G1 X173.673 Y172.279 E.04121
G1 X173.673 Y171.402 E.02722
G1 X175 Y171.402 E.04121
G1 X175 Y170.525 E.02722
G1 X173.673 Y170.525 E.04121
G1 X173.673 Y169.648 E.02722
G1 X175 Y169.648 E.04121
G1 X175 Y168.771 E.02722
G1 X173.673 Y168.771 E.04121
G1 X173.673 Y167.894 E.02722
G1 X175 Y167.894 E.04121
G1 X175 Y167.017 E.02722
G1 X172.123 Y167.017 E.08932
G1 X172.123 Y166.139 E.02722
G1 X175.17 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X174.17 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I-.227 J-1.196 P1  F60000
G1 X161.21 Y168.602 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F12712
M204 S8000
G1 X172.336 Y168.602 E.37284
G1 X172.336 Y175.398 E.22773
G1 X161.21 Y175.398 E.37284
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11289
M204 S5000
G1 X167.222 Y168.21 E.19881
G1 X167.622 Y168.21 E.01242
G1 F10730.384
G1 X168.022 Y168.21 E.01242
G1 F9484.967
G1 X168.422 Y168.21 E.01242
G1 F8316.35
G1 X168.822 Y168.21 E.01242
G1 F7224.532
G1 X169.222 Y168.21 E.01242
G1 F6209.515
G1 X169.622 Y168.21 E.01242
G1 F5271.298
G1 X170.022 Y168.21 E.01242
G1 F4409.88
G1 X170.422 Y168.21 E.01242
G1 F3625.263
G1 X170.822 Y168.21 E.01242
G1 F2917.445
G1 X171.222 Y168.21 E.01242
G1 F2286.428
G1 X171.622 Y168.21 E.01242
G1 F1732.211
G1 X172.022 Y168.21 E.01242
G1 F1254.793
G1 X172.422 Y168.21 E.01242
G1 F854.176
G1 X172.728 Y168.21 E.00948
G1 F600
G1 X172.728 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X172.422 Y175.79 E.00948
G1 F1254.793
M73 P50 R6
G1 X172.022 Y175.79 E.01242
G1 F1732.211
G1 X171.622 Y175.79 E.01242
G1 F2286.428
G1 X171.222 Y175.79 E.01242
G1 F2917.445
G1 X170.822 Y175.79 E.01242
G1 F3625.263
G1 X170.422 Y175.79 E.01242
G1 F4409.88
G1 X170.022 Y175.79 E.01242
G1 F5271.298
G1 X169.622 Y175.79 E.01242
G1 F6209.515
G1 X169.222 Y175.79 E.01242
G1 F7224.532
G1 X168.822 Y175.79 E.01242
G1 F8316.35
G1 X168.422 Y175.79 E.01242
G1 F9484.967
G1 X168.022 Y175.79 E.01242
G1 F10730.384
G1 X167.622 Y175.79 E.01242
G1 F11289
G1 X167.222 Y175.79 E.01242
G1 X160.818 Y175.79 E.19881
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.261 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F12712
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X170.86 Y175.05 E.12861
G1 X164.76 Y168.95 E.28905
G1 X168.598 Y168.95 E.12861
G1 X171.399 Y171.75 E.1327
M204 S10000
G1 X171.954 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F12712
M204 S8000
G1 X171.597 Y168.984 E.01047
G1 X171.597 Y175.016 E.17712
G1 X171.954 Y175.016 E.01047
G1 X171.954 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X171.954 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I1.189 J-.259 P1  F60000
G1 X170.506 Y163.398 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F12712
M204 S8000
G1 X161.21 Y163.398 E.31151
G1 X161.21 Y156.602 E.22773
G1 X170.506 Y156.602 E.31151
G1 X170.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X170.898 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X170.739 Y163.79 E.00494
G1 F6674.092
G1 X170.339 Y163.79 E.01242
G1 F7724.985
G1 X169.939 Y163.79 E.01242
G1 F8852.677
G1 X169.539 Y163.79 E.01242
G1 F10057.169
G1 X169.139 Y163.79 E.01242
G1 F11289
G1 X168.739 Y163.79 E.01242
G1 X168.339 Y163.79 E.01242
G1 X160.818 Y163.79 E.23346
G1 X160.818 Y156.21 E.23529
G1 X166.739 Y156.21 E.18379
G1 X167.139 Y156.21 E.01242
G1 F10964.179
G1 X167.539 Y156.21 E.01242
G1 F9704.851
G1 X167.939 Y156.21 E.01242
G1 F8522.323
G1 X168.339 Y156.21 E.01242
G1 F7416.595
G1 X168.739 Y156.21 E.01242
G1 F6387.667
G1 X169.139 Y156.21 E.01242
G1 F5435.539
G1 X169.539 Y156.21 E.01242
G1 F4560.211
G1 X169.939 Y156.21 E.01242
G1 F3761.683
G1 X170.339 Y156.21 E.01242
G1 F3039.955
G1 X170.739 Y156.21 E.01242
G1 F2395.027
G1 X170.898 Y156.21 E.00494
G1 F2160
G1 X170.898 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X170.739 Y163.79 E-.06458
G1 X170.339 Y163.79 E-.152
G1 X169.939 Y163.79 E-.152
G1 X169.909 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I1.187 J.27 P1  F60000
G1 X170.092 Y162.984 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F12712
M204 S8000
G1 X170.092 Y157.076 E.20455
M204 S10000
G1 X169.861 Y158.699 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F12712
M204 S8000
G1 X168.112 Y156.95 E.08288
G1 X164.274 Y156.95 E.12861
M73 P51 R6
G1 X169.678 Y162.354 E.25609
G1 X169.678 Y163.05 E.02331
G1 X166.536 Y163.05 E.1053
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I1.019 J.666 P1  F60000
G1 X169.449 Y151.398 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F12712
M204 S8000
G1 X161.21 Y151.398 E.2761
G1 X161.21 Y144.602 E.22773
G1 X169.449 Y144.602 E.2761
G1 X169.449 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X169.841 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11289
M204 S5000
G1 X169.767 Y151.79 E.00231
G1 X160.818 Y151.79 E.27778
G1 X160.818 Y144.21 E.23529
G1 X167.767 Y144.21 E.2157
G1 X168.167 Y144.21 E.01242
G1 X168.567 Y144.21 E.01242
G1 F10197.847
G1 X168.967 Y144.21 E.01242
G1 F8984.692
G1 X169.367 Y144.21 E.01242
G1 F7848.337
G1 X169.767 Y144.21 E.01242
G1 F6788.782
G1 X169.841 Y144.21 E.00231
G1 F6600
G1 X169.841 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X169.767 Y151.79 E-.03634
G1 X168.862 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3 I1.213 J.099 P1  F60000
G1 X169.284 Y146.608 Z3
G1 Z2.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F12712
M204 S8000
G1 X167.626 Y144.95 E.07856
G1 X163.788 Y144.95 E.12861
G1 X169.101 Y150.263 E.25176
G1 X169.101 Y151.05 E.02637
G1 X166.05 Y151.05 E.10224
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z3 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 14/60
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
; OBJECT_ID: 15
G1 X172.369 Y167.631 F60000
G1 Z2.8
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X172.369 Y165.754 E.05827
G1 X173.246 Y165.754 E.02722
G1 X173.246 Y167.631 E.05827
; WIPE_START
G1 X173.246 Y166.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I.463 J1.125 P1  F60000
G1 X175.377 Y165.754 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.43483
G1 X189.385 Y168.631 E.08931
G1 X175.377 Y168.631 E.43483
G1 X175.377 Y171.508 E.08931
G1 X189.385 Y171.508 E.43483
G1 X189.385 Y174.385 E.08931
G1 X175.377 Y174.385 E.43483
G1 X175.377 Y177.262 E.08931
G1 X189.385 Y177.262 E.43483
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I-.015 J-1.217 P1  F60000
G1 X175 Y177.432 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X175 Y165.754 E.3625
G1 X174.123 Y165.754 E.02722
G1 X174.123 Y177.263 E.35724
G1 X173.246 Y177.263 E.02722
G1 X173.246 Y176.538 E.02248
G1 X172.369 Y176.538 E.02722
G1 X172.369 Y177.432 E.02775
; COOLING_NODE: 0
; WIPE_START
G1 X172.369 Y176.538 E-.33966
G1 X172.475 Y176.538 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I.701 J-.995 P1  F60000
G1 X161.21 Y168.602 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13321
M204 S8000
G1 X172.682 Y168.602 E.38444
G1 X172.682 Y175.398 E.22773
G1 X161.21 Y175.398 E.38444
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11363
M204 S5000
G1 X167.569 Y168.21 E.20956
G1 X167.969 Y168.21 E.01242
G1 F10730.384
G1 X168.369 Y168.21 E.01242
G1 F9484.967
G1 X168.769 Y168.21 E.01242
G1 F8316.35
G1 X169.169 Y168.21 E.01242
G1 F7224.532
G1 X169.569 Y168.21 E.01242
G1 F6209.515
G1 X169.969 Y168.21 E.01242
G1 F5271.298
G1 X170.369 Y168.21 E.01242
G1 F4409.88
G1 X170.769 Y168.21 E.01242
G1 F3625.263
G1 X171.169 Y168.21 E.01242
G1 F2917.445
G1 X171.569 Y168.21 E.01242
G1 F2286.428
G1 X171.969 Y168.21 E.01242
G1 F1732.211
G1 X172.369 Y168.21 E.01242
G1 F1254.793
G1 X172.769 Y168.21 E.01242
G1 F854.176
G1 X173.074 Y168.21 E.00948
G1 F600
G1 X173.074 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X172.769 Y175.79 E.00948
G1 F1254.793
G1 X172.369 Y175.79 E.01242
G1 F1732.211
G1 X171.969 Y175.79 E.01242
G1 F2286.428
G1 X171.569 Y175.79 E.01242
G1 F2917.445
G1 X171.169 Y175.79 E.01242
G1 F3625.263
G1 X170.769 Y175.79 E.01242
G1 F4409.88
G1 X170.369 Y175.79 E.01242
G1 F5271.298
G1 X169.969 Y175.79 E.01242
G1 F6209.515
G1 X169.569 Y175.79 E.01242
G1 F7224.532
G1 X169.169 Y175.79 E.01242
G1 F8316.35
G1 X168.769 Y175.79 E.01242
G1 F9484.967
G1 X168.369 Y175.79 E.01242
G1 F10730.384
G1 X167.969 Y175.79 E.01242
G1 F11363
G1 X167.569 Y175.79 E.01242
G1 X160.818 Y175.79 E.20956
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.261 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I-.802 J.915 P1  F60000
G1 X162.395 Y168.767 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13321
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X171.562 Y171.114 E.18651
G1 X171.562 Y174.952 E.12861
G1 X171.281 Y175.233 E.0133
M204 S10000
G1 X172.3 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F13321
M204 S8000
G1 X171.944 Y168.984 E.01047
G1 X171.944 Y175.016 E.17712
G1 X172.3 Y175.016 E.01047
G1 X172.3 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X172.3 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I1.183 J-.284 P1  F60000
G1 X170.706 Y163.398 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13321
M204 S8000
G1 X161.21 Y163.398 E.31821
G1 X161.21 Y156.602 E.22773
G1 X170.706 Y156.602 E.31821
G1 X170.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X170.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11363
M204 S5000
G1 X160.818 Y163.79 E.31416
G1 X160.818 Y156.21 E.23529
G1 X166.939 Y156.21 E.19
G1 X167.339 Y156.21 E.01242
G1 F10964.179
G1 X167.739 Y156.21 E.01242
G1 F9704.851
G1 X168.139 Y156.21 E.01242
G1 F8522.323
G1 X168.539 Y156.21 E.01242
G1 F7416.595
G1 X168.939 Y156.21 E.01242
G1 F6387.667
G1 X169.339 Y156.21 E.01242
G1 F5435.539
G1 X169.739 Y156.21 E.01242
G1 F4560.211
G1 X170.139 Y156.21 E.01242
G1 F3761.683
G1 X170.539 Y156.21 E.01242
G1 F3039.955
G1 X170.939 Y156.21 E.01242
G1 F2395.027
G1 X171.098 Y156.21 E.00494
G1 F2160
G1 X171.098 Y163.79 E.23529
G1 F2304.912
G1 X170.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X169.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I1.144 J.416 P1  F60000
G1 X170.292 Y162.984 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F13321
M204 S8000
G1 X170.292 Y157.076 E.20455
M204 S10000
G1 X167.929 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13321
M204 S8000
G1 X169.878 Y161.284 E.09236
G1 X169.878 Y157.446 E.12861
G1 X164.274 Y163.05 E.26556
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I.774 J.939 P1  F60000
G1 X169.564 Y151.398 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F13321
M204 S8000
G1 X161.21 Y151.398 E.27997
G1 X161.21 Y144.602 E.22773
G1 X169.564 Y144.602 E.27997
G1 X169.564 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X169.957 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11363
M204 S5000
G1 X169.882 Y151.79 E.00231
G1 X160.818 Y151.79 E.28137
G1 X160.818 Y144.21 E.23529
G1 X167.882 Y144.21 E.21928
G1 X168.282 Y144.21 E.01242
G1 X168.682 Y144.21 E.01242
G1 F10197.847
G1 X169.082 Y144.21 E.01242
G1 F8984.692
G1 X169.482 Y144.21 E.01242
G1 F7848.337
G1 X169.882 Y144.21 E.01242
G1 F6788.782
G1 X169.957 Y144.21 E.00231
G1 F6600
G1 X169.957 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X169.882 Y151.79 E-.03634
G1 X168.978 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.2 I.856 J-.865 P1  F60000
G1 X168.415 Y151.233 Z3.2
G1 Z2.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13321
M204 S8000
G1 X169.216 Y150.432 E.03796
G1 X169.216 Y146.594 E.12861
G1 X164.76 Y151.05 E.21116
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
M73 P52 R6
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z3.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 15/60
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
; OBJECT_ID: 15
G1 X175.689 Y165.754 F60000
G1 Z3
G1 E.4 F1800
M106 S255
; FEATURE: Support transition
; LINE_WIDTH: 0.42
G1 F3000
M204 S8000
G1 X175.377 Y165.754 E.00967
G1 X175.377 Y177.263 E.35724
G1 X175.877 Y177.263 E.01552
G1 X175.877 Y165.754 E.35724
G1 X176.754 Y165.754 E.02722
G1 X176.754 Y177.263 E.35724
G1 X177.631 Y177.263 E.02722
G1 X177.631 Y165.754 E.35724
G1 X177.877 Y165.754 E.00764
G1 X177.877 Y166.221 E.01448
M204 S10000
G1 X178.254 Y165.754 F60000
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.34552
G1 X189.385 Y168.631 E.08931
G1 X178.254 Y168.631 E.34552
G1 X178.254 Y171.508 E.08931
G1 X189.385 Y171.508 E.34552
G1 X189.385 Y174.385 E.08931
G1 X178.254 Y174.385 E.34552
G1 X178.254 Y177.262 E.08931
G1 X189.385 Y177.262 E.34552
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I.044 J-1.216 P1  F60000
G1 X171.953 Y176.664 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X175 Y176.664 E.09458
G1 X175 Y175.787 E.02722
G1 X174.365 Y175.787 E.0197
G1 X174.365 Y174.91 E.02722
G1 X175 Y174.91 E.0197
G1 X175 Y174.033 E.02722
G1 X174.365 Y174.033 E.0197
G1 X174.365 Y173.156 E.02722
G1 X175 Y173.156 E.0197
G1 X175 Y172.279 E.02722
G1 X174.365 Y172.279 E.0197
G1 X174.365 Y171.402 E.02722
G1 X175 Y171.402 E.0197
G1 X175 Y170.525 E.02722
G1 X174.365 Y170.525 E.0197
G1 X174.365 Y169.648 E.02722
G1 X175 Y169.648 E.0197
G1 X175 Y168.771 E.02722
G1 X174.365 Y168.771 E.0197
G1 X174.365 Y167.894 E.02722
G1 X175 Y167.894 E.0197
G1 X175 Y167.017 E.02722
G1 X172.123 Y167.017 E.08932
G1 X172.123 Y166.139 E.02722
G1 X175.17 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X174.17 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I-.227 J-1.196 P1  F60000
G1 X161.21 Y168.602 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X173.029 Y168.602 E.39605
G1 X173.029 Y175.398 E.22773
G1 X161.21 Y175.398 E.39605
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11432
M204 S5000
G1 X167.915 Y168.21 E.22031
G1 X168.315 Y168.21 E.01242
G1 F10730.384
G1 X168.715 Y168.21 E.01242
G1 F9484.967
G1 X169.115 Y168.21 E.01242
G1 F8316.35
G1 X169.515 Y168.21 E.01242
G1 F7224.532
G1 X169.915 Y168.21 E.01242
G1 F6209.515
G1 X170.315 Y168.21 E.01242
G1 F5271.298
G1 X170.715 Y168.21 E.01242
G1 F4409.88
G1 X171.115 Y168.21 E.01242
G1 F3625.263
G1 X171.515 Y168.21 E.01242
G1 F2917.445
G1 X171.915 Y168.21 E.01242
G1 F2286.428
G1 X172.315 Y168.21 E.01242
G1 F1732.211
G1 X172.715 Y168.21 E.01242
G1 F1254.793
G1 X173.115 Y168.21 E.01242
G1 F854.176
G1 X173.421 Y168.21 E.00948
G1 F600
G1 X173.421 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X173.115 Y175.79 E.00948
G1 F1254.793
G1 X172.715 Y175.79 E.01242
G1 F1732.211
G1 X172.315 Y175.79 E.01242
G1 F2286.428
G1 X171.915 Y175.79 E.01242
G1 F2917.445
G1 X171.515 Y175.79 E.01242
G1 F3625.263
G1 X171.115 Y175.79 E.01242
G1 F4409.88
G1 X170.715 Y175.79 E.01242
G1 F5271.298
G1 X170.315 Y175.79 E.01242
G1 F6209.515
G1 X169.915 Y175.79 E.01242
G1 F7224.532
G1 X169.515 Y175.79 E.01242
G1 F8316.35
G1 X169.115 Y175.79 E.01242
G1 F9484.967
G1 X168.715 Y175.79 E.01242
G1 F10730.384
G1 X168.315 Y175.79 E.01242
G1 F11432
G1 X167.915 Y175.79 E.01242
G1 X160.818 Y175.79 E.22031
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X170.86 Y175.05 E.12861
G1 X164.76 Y168.95 E.28905
G1 X168.598 Y168.95 E.12861
G1 X172.091 Y172.443 E.16553
M204 S10000
G1 X172.647 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X172.29 Y168.984 E.01047
G1 X172.29 Y175.016 E.17712
G1 X172.647 Y175.016 E.01047
G1 X172.647 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 X172.647 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I1.177 J-.308 P1  F60000
G1 X170.906 Y163.398 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.32491
G1 X161.21 Y156.602 E.22773
G1 X170.906 Y156.602 E.32491
G1 X170.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X171.298 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X171.139 Y163.79 E.00494
G1 F6674.092
G1 X170.739 Y163.79 E.01242
G1 F7724.985
G1 X170.339 Y163.79 E.01242
G1 F8852.677
G1 X169.939 Y163.79 E.01242
G1 F10057.169
G1 X169.539 Y163.79 E.01242
G1 F11338.461
G1 X169.139 Y163.79 E.01242
G1 F11432
G1 X168.739 Y163.79 E.01242
G1 X160.818 Y163.79 E.24587
G1 X160.818 Y156.21 E.23529
G1 X167.139 Y156.21 E.19621
G1 X167.539 Y156.21 E.01242
G1 F10964.179
G1 X167.939 Y156.21 E.01242
G1 F9704.851
G1 X168.339 Y156.21 E.01242
G1 F8522.323
G1 X168.739 Y156.21 E.01242
G1 F7416.595
G1 X169.139 Y156.21 E.01242
G1 F6387.667
G1 X169.539 Y156.21 E.01242
G1 F5435.539
G1 X169.939 Y156.21 E.01242
G1 F4560.211
G1 X170.339 Y156.21 E.01242
G1 F3761.683
G1 X170.739 Y156.21 E.01242
G1 F3039.955
G1 X171.139 Y156.21 E.01242
G1 F2395.027
G1 X171.298 Y156.21 E.00494
G1 F2160
G1 X171.298 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X171.139 Y163.79 E-.06458
G1 X170.739 Y163.79 E-.152
G1 X170.339 Y163.79 E-.152
G1 X170.309 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I1.187 J.27 P1  F60000
G1 X170.492 Y162.984 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X170.492 Y157.076 E.20455
M204 S10000
G1 X170.261 Y159.099 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X168.112 Y156.95 E.10184
G1 X164.274 Y156.95 E.12861
G1 X170.078 Y162.754 E.27504
G1 X170.078 Y163.05 E.00991
G1 X166.536 Y163.05 E.1187
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I1.009 J.681 P1  F60000
G1 X169.68 Y151.398 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.28384
G1 X161.21 Y144.602 E.22773
G1 X169.68 Y144.602 E.28384
G1 X169.68 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X170.072 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11432
M204 S5000
G1 X169.998 Y151.79 E.00231
G1 X160.818 Y151.79 E.28495
G1 X160.818 Y144.21 E.23529
G1 X167.998 Y144.21 E.22287
G1 X168.398 Y144.21 E.01242
G1 X168.798 Y144.21 E.01242
G1 F10197.847
G1 X169.198 Y144.21 E.01242
G1 F8984.692
G1 X169.598 Y144.21 E.01242
G1 F7848.337
G1 X169.998 Y144.21 E.01242
G1 F6788.782
G1 X170.072 Y144.21 E.00231
G1 F6600
G1 X170.072 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X169.998 Y151.79 E-.03634
G1 X169.093 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.4 I1.213 J.103 P1  F60000
G1 X169.515 Y146.839 Z3.4
G1 Z3
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X167.626 Y144.95 E.0895
G1 X163.788 Y144.95 E.12861
G1 X169.332 Y150.494 E.2627
G1 X169.332 Y151.05 E.01863
G1 X166.05 Y151.05 E.10998
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z3.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 16/60
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
; OBJECT_ID: 15
G1 X172.369 Y165.584 F60000
G1 Z3.2
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X172.369 Y167.462 E.05828
G1 X173.246 Y167.462 E.02722
G1 X173.246 Y165.754 E.05301
G1 X174.123 Y165.754 E.02722
G1 X174.123 Y167.631 E.05828
M204 S10000
G1 X178.254 Y165.754 F60000
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.34552
G1 X189.385 Y168.631 E.08931
G1 X178.254 Y168.631 E.34552
G1 X178.254 Y171.508 E.08931
M73 P53 R6
G1 X189.385 Y171.508 E.34552
G1 X189.385 Y174.385 E.08931
G1 X178.254 Y174.385 E.34552
G1 X178.254 Y177.262 E.08931
G1 X189.385 Y177.262 E.34552
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I-.019 J-1.217 P1  F60000
G1 X177.631 Y177.432 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X177.631 Y165.754 E.36251
G1 X176.754 Y165.754 E.02722
G1 X176.754 Y177.263 E.35724
G1 X175.877 Y177.263 E.02722
G1 X175.877 Y165.754 E.35724
G1 X175 Y165.754 E.02722
G1 X175 Y177.263 E.35724
G1 X174.123 Y177.263 E.02722
G1 X174.123 Y176.538 E.02248
G1 X173.246 Y176.538 E.02722
G1 X173.246 Y177.263 E.02248
G1 X172.369 Y177.263 E.02722
G1 X172.369 Y176.369 E.02775
; COOLING_NODE: 0
; WIPE_START
G1 X172.369 Y177.263 E-.33974
G1 X172.475 Y177.263 E-.04026
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I.742 J-.965 P1  F60000
G1 X161.21 Y168.602 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X173.375 Y168.602 E.40766
G1 X173.375 Y175.398 E.22773
G1 X161.21 Y175.398 E.40766
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11495
M204 S5000
G1 X168.262 Y168.21 E.23107
G1 X168.662 Y168.21 E.01242
G1 F10730.384
G1 X169.062 Y168.21 E.01242
G1 F9484.967
G1 X169.462 Y168.21 E.01242
G1 F8316.35
G1 X169.862 Y168.21 E.01242
G1 F7224.532
G1 X170.262 Y168.21 E.01242
G1 F6209.515
G1 X170.662 Y168.21 E.01242
G1 F5271.298
G1 X171.062 Y168.21 E.01242
G1 F4409.88
G1 X171.462 Y168.21 E.01242
G1 F3625.263
G1 X171.862 Y168.21 E.01242
G1 F2917.445
G1 X172.262 Y168.21 E.01242
G1 F2286.428
G1 X172.662 Y168.21 E.01242
G1 F1732.211
G1 X173.062 Y168.21 E.01242
G1 F1254.793
G1 X173.462 Y168.21 E.01242
G1 F854.176
G1 X173.767 Y168.21 E.00948
G1 F600
G1 X173.767 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X173.462 Y175.79 E.00948
G1 F1254.793
G1 X173.062 Y175.79 E.01242
G1 F1732.211
G1 X172.662 Y175.79 E.01242
G1 F2286.428
G1 X172.262 Y175.79 E.01242
G1 F2917.445
G1 X171.862 Y175.79 E.01242
G1 F3625.263
G1 X171.462 Y175.79 E.01242
G1 F4409.88
G1 X171.062 Y175.79 E.01242
G1 F5271.298
G1 X170.662 Y175.79 E.01242
G1 F6209.515
G1 X170.262 Y175.79 E.01242
G1 F7224.532
G1 X169.862 Y175.79 E.01242
G1 F8316.35
G1 X169.462 Y175.79 E.01242
G1 F9484.967
G1 X169.062 Y175.79 E.01242
G1 F10730.384
G1 X168.662 Y175.79 E.01242
G1 F11495
G1 X168.262 Y175.79 E.01242
G1 X160.818 Y175.79 E.23107
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I-.802 J.916 P1  F60000
G1 X162.395 Y168.767 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X172.255 Y170.421 E.21934
G1 X172.255 Y174.259 E.12861
G1 X171.281 Y175.233 E.04614
M204 S10000
G1 X172.993 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X172.636 Y168.984 E.01047
G1 X172.636 Y175.016 E.17712
G1 X172.993 Y175.016 E.01047
G1 X172.993 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 X172.993 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I1.171 J-.332 P1  F60000
G1 X171.106 Y163.398 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.33161
G1 X161.21 Y156.602 E.22773
G1 X171.106 Y156.602 E.33161
G1 X171.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X171.498 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X171.339 Y163.79 E.00494
G1 F6674.092
G1 X170.939 Y163.79 E.01242
G1 F7724.985
G1 X170.539 Y163.79 E.01242
G1 F8852.677
G1 X170.139 Y163.79 E.01242
G1 F10057.169
G1 X169.739 Y163.79 E.01242
G1 F11338.461
G1 X169.339 Y163.79 E.01242
G1 F11495
G1 X168.939 Y163.79 E.01242
G1 X160.818 Y163.79 E.25208
G1 X160.818 Y156.21 E.23529
G1 X167.339 Y156.21 E.20242
G1 X167.739 Y156.21 E.01242
G1 F10964.179
G1 X168.139 Y156.21 E.01242
G1 F9704.851
G1 X168.539 Y156.21 E.01242
G1 F8522.323
G1 X168.939 Y156.21 E.01242
G1 F7416.595
G1 X169.339 Y156.21 E.01242
G1 F6387.667
G1 X169.739 Y156.21 E.01242
G1 F5435.539
G1 X170.139 Y156.21 E.01242
G1 F4560.211
G1 X170.539 Y156.21 E.01242
G1 F3761.683
G1 X170.939 Y156.21 E.01242
G1 F3039.955
G1 X171.339 Y156.21 E.01242
G1 F2395.027
G1 X171.498 Y156.21 E.00494
G1 F2160
G1 X171.498 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X171.339 Y163.79 E-.06458
G1 X170.939 Y163.79 E-.152
G1 X170.539 Y163.79 E-.152
G1 X170.509 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I1.187 J.27 P1  F60000
G1 X170.692 Y162.984 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X170.692 Y157.076 E.20455
M204 S10000
G1 X167.929 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X170.278 Y160.884 E.11132
G1 X170.278 Y157.046 E.12861
G1 X164.274 Y163.05 E.28452
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I.76 J.95 P1  F60000
G1 X169.795 Y151.398 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.28771
G1 X161.21 Y144.602 E.22773
G1 X169.795 Y144.602 E.28771
G1 X169.795 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X170.187 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11495
M204 S5000
G1 X170.113 Y151.79 E.00231
G1 X160.818 Y151.79 E.28853
G1 X160.818 Y144.21 E.23529
G1 X168.113 Y144.21 E.22645
G1 X168.513 Y144.21 E.01242
G1 F11487.801
G1 X168.913 Y144.21 E.01242
G1 F10197.847
G1 X169.313 Y144.21 E.01242
G1 F8984.692
G1 X169.713 Y144.21 E.01242
G1 F7848.337
G1 X170.113 Y144.21 E.01242
G1 F6788.782
G1 X170.187 Y144.21 E.00231
G1 F6600
G1 X170.187 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X170.113 Y151.79 E-.03634
G1 X169.209 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.6 I.699 J-.996 P1  F60000
G1 X168.415 Y151.233 Z3.6
G1 Z3.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X169.447 Y150.201 E.0489
G1 X169.447 Y146.363 E.12861
G1 X164.76 Y151.05 E.22211
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z3.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 17/60
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
; OBJECT_ID: 15
G1 X178.254 Y165.754 F60000
G1 Z3.4
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.34552
G1 X189.385 Y168.631 E.08931
G1 X178.254 Y168.631 E.34552
G1 X178.254 Y171.508 E.08931
G1 X189.385 Y171.508 E.34552
G1 X189.385 Y174.385 E.08931
G1 X178.254 Y174.385 E.34552
G1 X178.254 Y177.262 E.08931
G1 X189.385 Y177.262 E.34552
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I.891 J-.829 P1  F60000
G1 X178.047 Y166.139 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X172.123 Y166.139 E.18389
G1 X172.123 Y167.017 E.02722
G1 X177.877 Y167.017 E.17862
G1 X177.877 Y167.894 E.02722
G1 X175.058 Y167.894 E.0875
G1 X175.058 Y168.771 E.02722
G1 X177.877 Y168.771 E.0875
G1 X177.877 Y169.648 E.02722
G1 X175.058 Y169.648 E.0875
G1 X175.058 Y170.525 E.02722
G1 X177.877 Y170.525 E.0875
G1 X177.877 Y171.402 E.02722
G1 X175.058 Y171.402 E.0875
G1 X175.058 Y172.279 E.02722
G1 X177.877 Y172.279 E.0875
G1 X177.877 Y173.156 E.02722
G1 X175.058 Y173.156 E.0875
G1 X175.058 Y174.033 E.02722
G1 X177.877 Y174.033 E.0875
G1 X177.877 Y174.91 E.02722
G1 X175.058 Y174.91 E.0875
G1 X175.058 Y175.787 E.02722
M73 P54 R6
G1 X177.877 Y175.787 E.0875
G1 X177.877 Y176.664 E.02722
G1 X171.953 Y176.664 E.18389
; COOLING_NODE: 0
; WIPE_START
G1 X172.953 Y176.664 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I.689 J-1.003 P1  F60000
G1 X161.21 Y168.602 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17608
M204 S8000
G1 X173.721 Y168.602 E.41927
G1 X173.721 Y175.398 E.22773
G1 X161.21 Y175.398 E.41927
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11552
M204 S5000
G1 X168.608 Y168.21 E.24182
G1 X169.008 Y168.21 E.01242
G1 F10730.384
G1 X169.408 Y168.21 E.01242
G1 F9484.967
G1 X169.808 Y168.21 E.01242
G1 F8316.35
G1 X170.208 Y168.21 E.01242
G1 F7224.532
G1 X170.608 Y168.21 E.01242
G1 F6209.515
G1 X171.008 Y168.21 E.01242
G1 F5271.298
G1 X171.408 Y168.21 E.01242
G1 F4409.88
G1 X171.808 Y168.21 E.01242
G1 F3625.263
G1 X172.208 Y168.21 E.01242
G1 F2917.445
G1 X172.608 Y168.21 E.01242
G1 F2286.428
G1 X173.008 Y168.21 E.01242
G1 F1732.211
G1 X173.408 Y168.21 E.01242
G1 F1254.793
G1 X173.808 Y168.21 E.01242
G1 F854.176
G1 X174.113 Y168.21 E.00948
G1 F600
G1 X174.113 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X173.808 Y175.79 E.00948
G1 F1254.793
G1 X173.408 Y175.79 E.01242
G1 F1732.211
G1 X173.008 Y175.79 E.01242
G1 F2286.428
G1 X172.608 Y175.79 E.01242
G1 F2917.445
G1 X172.208 Y175.79 E.01242
G1 F3625.263
G1 X171.808 Y175.79 E.01242
G1 F4409.88
G1 X171.408 Y175.79 E.01242
G1 F5271.298
G1 X171.008 Y175.79 E.01242
G1 F6209.515
G1 X170.608 Y175.79 E.01242
G1 F7224.532
G1 X170.208 Y175.79 E.01242
G1 F8316.35
G1 X169.808 Y175.79 E.01242
G1 F9484.967
G1 X169.408 Y175.79 E.01242
G1 F10730.384
G1 X169.008 Y175.79 E.01242
G1 F11552
G1 X168.608 Y175.79 E.01242
G1 X160.818 Y175.79 E.24182
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17608
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X172.601 Y175.05 E.05835
G1 X172.601 Y172.953 E.07026
G1 X168.598 Y168.95 E.18969
G1 X172.436 Y168.95 E.12861
G1 X172.784 Y169.298 E.01648
M204 S10000
G1 X173.34 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X172.983 Y168.984 E.01047
G1 X172.983 Y175.016 E.17712
G1 X173.34 Y175.016 E.01047
G1 X173.34 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 X173.34 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I1.164 J-.356 P1  F60000
G1 X171.306 Y163.398 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17608
M204 S8000
G1 X161.21 Y163.398 E.33832
G1 X161.21 Y156.602 E.22773
G1 X171.306 Y156.602 E.33832
G1 X171.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X171.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11552
M204 S5000
G1 X160.818 Y163.79 E.33279
G1 X160.818 Y156.21 E.23529
G1 X167.539 Y156.21 E.20863
G1 X167.939 Y156.21 E.01242
G1 F10964.179
G1 X168.339 Y156.21 E.01242
G1 F9704.851
G1 X168.739 Y156.21 E.01242
G1 F8522.323
G1 X169.139 Y156.21 E.01242
G1 F7416.595
G1 X169.539 Y156.21 E.01242
G1 F6387.667
G1 X169.939 Y156.21 E.01242
G1 F5435.539
G1 X170.339 Y156.21 E.01242
G1 F4560.211
G1 X170.739 Y156.21 E.01242
G1 F3761.683
G1 X171.139 Y156.21 E.01242
G1 F3039.955
G1 X171.539 Y156.21 E.01242
G1 F2395.027
G1 X171.698 Y156.21 E.00494
G1 F2160
G1 X171.698 Y163.79 E.23529
G1 F2304.912
G1 X171.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X170.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I1.144 J.416 P1  F60000
G1 X170.892 Y162.984 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X170.892 Y157.076 E.20455
M204 S10000
G1 X170.661 Y159.499 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17608
M204 S8000
G1 X168.112 Y156.95 E.12079
G1 X164.274 Y156.95 E.12861
G1 X170.374 Y163.05 E.28905
G1 X166.536 Y163.05 E.12861
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I.999 J.695 P1  F60000
G1 X169.911 Y151.398 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F17608
M204 S8000
G1 X161.21 Y151.398 E.29158
G1 X161.21 Y144.602 E.22773
G1 X169.911 Y144.602 E.29158
G1 X169.911 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X170.303 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11552
M204 S5000
G1 X170.228 Y151.79 E.00231
G1 X160.818 Y151.79 E.29212
G1 X160.818 Y144.21 E.23529
G1 X168.228 Y144.21 E.23004
G1 X168.628 Y144.21 E.01242
G1 F11487.801
G1 X169.028 Y144.21 E.01242
G1 F10197.847
G1 X169.428 Y144.21 E.01242
G1 F8984.692
G1 X169.828 Y144.21 E.01242
G1 F7848.337
G1 X170.228 Y144.21 E.01242
G1 F6788.782
G1 X170.303 Y144.21 E.00231
G1 F6600
G1 X170.303 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X170.228 Y151.79 E-.03634
G1 X169.324 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z3.8 I1.212 J.108 P1  F60000
G1 X169.746 Y147.07 Z3.8
G1 Z3.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17608
M204 S8000
G1 X167.626 Y144.95 E.10045
G1 X163.788 Y144.95 E.12861
G1 X169.563 Y150.725 E.27365
G1 X169.563 Y151.05 E.01089
G1 X166.05 Y151.05 E.11772
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z3.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 18/60
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 15
G1 X178.254 Y165.754 F60000
G1 Z3.6
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.34552
G1 X189.385 Y168.631 E.08931
G1 X178.254 Y168.631 E.34552
G1 X178.254 Y171.508 E.08931
G1 X189.385 Y171.508 E.34552
G1 X189.385 Y174.385 E.08931
G1 X178.254 Y174.385 E.34552
G1 X178.254 Y177.262 E.08931
G1 X189.385 Y177.262 E.34552
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I-.019 J-1.217 P1  F60000
G1 X177.631 Y177.432 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X177.631 Y165.754 E.3625
G1 X176.754 Y165.754 E.02722
G1 X176.754 Y177.263 E.35724
G1 X175.877 Y177.263 E.02722
G1 X175.877 Y165.754 E.35724
G1 X175 Y165.754 E.02722
G1 X175 Y167.569 E.05633
G3 X175.405 Y167.839 I-.258 J.824 E.01532
G1 X175.405 Y176.161 E.25831
G1 X175.177 Y176.388 E.00999
G2 X175 Y176.431 I-.067 J.11 E.00629
G1 X175 Y177.432 E.03107
; COOLING_NODE: 0
; WIPE_START
G1 X175 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I.601 J-1.058 P1  F60000
G1 X161.21 Y168.602 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15915
M204 S8000
G1 X174.068 Y168.602 E.43088
G1 X174.068 Y175.398 E.22773
G1 X161.21 Y175.398 E.43088
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11605
M204 S5000
G1 X168.954 Y168.21 E.25257
G1 X169.354 Y168.21 E.01242
G1 F10730.384
G1 X169.754 Y168.21 E.01242
G1 F9484.967
G1 X170.154 Y168.21 E.01242
G1 F8316.35
G1 X170.554 Y168.21 E.01242
G1 F7224.532
G1 X170.954 Y168.21 E.01242
G1 F6209.515
G1 X171.354 Y168.21 E.01242
G1 F5271.298
G1 X171.754 Y168.21 E.01242
G1 F4409.88
G1 X172.154 Y168.21 E.01242
G1 F3625.263
G1 X172.554 Y168.21 E.01242
G1 F2917.445
G1 X172.954 Y168.21 E.01242
G1 F2286.428
G1 X173.354 Y168.21 E.01242
G1 F1732.211
G1 X173.754 Y168.21 E.01242
G1 F1254.793
G1 X174.154 Y168.21 E.01242
G1 F854.176
G1 X174.46 Y168.21 E.00948
G1 F600
G1 X174.46 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X174.154 Y175.79 E.00948
G1 F1254.793
M73 P55 R6
G1 X173.754 Y175.79 E.01242
G1 F1732.211
G1 X173.354 Y175.79 E.01242
G1 F2286.428
G1 X172.954 Y175.79 E.01242
G1 F2917.445
G1 X172.554 Y175.79 E.01242
G1 F3625.263
G1 X172.154 Y175.79 E.01242
G1 F4409.88
G1 X171.754 Y175.79 E.01242
G1 F5271.298
G1 X171.354 Y175.79 E.01242
G1 F6209.515
G1 X170.954 Y175.79 E.01242
G1 F7224.532
G1 X170.554 Y175.79 E.01242
G1 F8316.35
G1 X170.154 Y175.79 E.01242
G1 F9484.967
G1 X169.754 Y175.79 E.01242
G1 F10730.384
G1 X169.354 Y175.79 E.01242
G1 F11605
G1 X168.954 Y175.79 E.01242
G1 X160.818 Y175.79 E.25257
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.263 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I-.801 J.916 P1  F60000
G1 X162.395 Y168.767 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15915
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X172.947 Y169.729 E.25217
G1 X172.947 Y173.566 E.12861
G1 X171.281 Y175.233 E.07897
M204 S10000
G1 X173.686 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X173.329 Y168.984 E.01047
G1 X173.329 Y175.016 E.17712
G1 X173.686 Y175.016 E.01047
G1 X173.686 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 X173.686 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I1.156 J-.379 P1  F60000
G1 X171.506 Y163.398 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15915
M204 S8000
G1 X161.21 Y163.398 E.34502
G1 X161.21 Y156.602 E.22773
G1 X171.506 Y156.602 E.34502
G1 X171.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X171.739 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11605
M204 S5000
G1 X160.818 Y163.79 E.339
G1 X160.818 Y156.21 E.23529
G1 X167.739 Y156.21 E.21483
G1 X168.139 Y156.21 E.01242
G1 F10964.179
G1 X168.539 Y156.21 E.01242
G1 F9704.851
G1 X168.939 Y156.21 E.01242
G1 F8522.323
G1 X169.339 Y156.21 E.01242
G1 F7416.595
G1 X169.739 Y156.21 E.01242
G1 F6387.667
G1 X170.139 Y156.21 E.01242
G1 F5435.539
G1 X170.539 Y156.21 E.01242
G1 F4560.211
G1 X170.939 Y156.21 E.01242
G1 F3761.683
G1 X171.339 Y156.21 E.01242
G1 F3039.955
G1 X171.739 Y156.21 E.01242
G1 F2395.027
G1 X171.898 Y156.21 E.00494
G1 F2160
G1 X171.898 Y163.79 E.23529
G1 F2304.912
G1 X171.799 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X170.799 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I1.144 J.416 P1  F60000
G1 X171.092 Y162.984 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X171.092 Y157.076 E.20455
M204 S10000
G1 X167.929 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15915
M204 S8000
G1 X170.678 Y160.484 E.13027
G1 X170.678 Y156.95 E.11841
G1 X170.374 Y156.95 E.0102
G1 X164.274 Y163.05 E.28905
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I.746 J.961 P1  F60000
G1 X170.026 Y151.398 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F15915
M204 S8000
G1 X161.21 Y151.398 E.29545
G1 X161.21 Y144.602 E.22773
G1 X170.026 Y144.602 E.29545
G1 X170.026 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X170.418 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11605
M204 S5000
G1 X170.344 Y151.79 E.00231
G1 X160.818 Y151.79 E.2957
G1 X160.818 Y144.21 E.23529
G1 X168.344 Y144.21 E.23362
G1 X168.744 Y144.21 E.01242
G1 F11487.801
G1 X169.144 Y144.21 E.01242
G1 F10197.847
G1 X169.544 Y144.21 E.01242
G1 F8984.692
G1 X169.944 Y144.21 E.01242
G1 F7848.337
G1 X170.344 Y144.21 E.01242
G1 F6788.782
G1 X170.418 Y144.21 E.00231
G1 F6600
G1 X170.418 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X170.344 Y151.79 E-.03634
G1 X169.44 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4 I.581 J-1.069 P1  F60000
G1 X168.415 Y151.233 Z4
G1 Z3.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15915
M204 S8000
G1 X169.678 Y149.97 E.05985
G1 X169.678 Y146.132 E.12861
G1 X164.76 Y151.05 E.23305
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 19/60
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 15
G1 X178.254 Y165.754 F60000
G1 Z3.8
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.34552
G1 X189.385 Y168.631 E.08931
G1 X178.254 Y168.631 E.34552
G1 X178.254 Y171.508 E.08931
G1 X189.385 Y171.508 E.34552
G1 X189.385 Y174.385 E.08931
G1 X178.254 Y174.385 E.34552
G1 X178.254 Y177.262 E.08931
G1 X189.385 Y177.262 E.34552
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I.054 J-1.216 P1  F60000
G1 X174.83 Y176.664 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X177.877 Y176.664 E.09458
G1 X177.877 Y175.787 E.02722
G1 X175.751 Y175.787 E.066
G1 X175.751 Y174.91 E.02722
G1 X177.877 Y174.91 E.066
G1 X177.877 Y174.033 E.02722
G1 X175.751 Y174.033 E.066
G1 X175.751 Y173.156 E.02722
G1 X177.877 Y173.156 E.066
G1 X177.877 Y172.279 E.02722
G1 X175.751 Y172.279 E.066
G1 X175.751 Y171.402 E.02722
G1 X177.877 Y171.402 E.066
G1 X177.877 Y170.525 E.02722
G1 X175.751 Y170.525 E.066
G1 X175.751 Y169.648 E.02722
G1 X177.877 Y169.648 E.066
G1 X177.877 Y168.771 E.02722
G1 X175.751 Y168.771 E.066
G1 X175.751 Y167.894 E.02722
G1 X177.877 Y167.894 E.066
G1 X177.877 Y167.017 E.02722
G1 X175 Y167.017 E.08932
G1 X175 Y166.139 E.02722
G1 X178.047 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X177.047 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I-.187 J-1.203 P1  F60000
G1 X161.21 Y168.602 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14473
M204 S8000
G1 X174.414 Y168.602 E.44249
G1 X174.414 Y175.398 E.22773
G1 X161.21 Y175.398 E.44249
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11653
M204 S5000
G1 X169.301 Y168.21 E.26332
G1 X169.701 Y168.21 E.01242
G1 F10730.384
G1 X170.101 Y168.21 E.01242
G1 F9484.967
G1 X170.501 Y168.21 E.01242
G1 F8316.35
G1 X170.901 Y168.21 E.01242
G1 F7224.532
G1 X171.301 Y168.21 E.01242
G1 F6209.515
G1 X171.701 Y168.21 E.01242
G1 F5271.298
G1 X172.101 Y168.21 E.01242
G1 F4409.88
G1 X172.501 Y168.21 E.01242
G1 F3625.263
G1 X172.901 Y168.21 E.01242
G1 F2917.445
G1 X173.301 Y168.21 E.01242
G1 F2286.428
G1 X173.701 Y168.21 E.01242
G1 F1732.211
G1 X174.101 Y168.21 E.01242
G1 F1254.793
G1 X174.501 Y168.21 E.01242
G1 F854.176
G1 X174.806 Y168.21 E.00948
G1 F600
G1 X174.806 Y175.79 E.23529
M106 S201.45
G1 F854.176
G1 X174.501 Y175.79 E.00948
G1 F1254.793
G1 X174.101 Y175.79 E.01242
G1 F1732.211
G1 X173.701 Y175.79 E.01242
G1 F2286.428
G1 X173.301 Y175.79 E.01242
G1 F2917.445
G1 X172.901 Y175.79 E.01242
G1 F3625.263
G1 X172.501 Y175.79 E.01242
G1 F4409.88
G1 X172.101 Y175.79 E.01242
G1 F5271.298
G1 X171.701 Y175.79 E.01242
G1 F6209.515
G1 X171.301 Y175.79 E.01242
G1 F7224.532
G1 X170.901 Y175.79 E.01242
G1 F8316.35
G1 X170.501 Y175.79 E.01242
G1 F9484.967
G1 X170.101 Y175.79 E.01242
G1 F10730.384
G1 X169.701 Y175.79 E.01242
G1 F11653
G1 X169.301 Y175.79 E.01242
G1 X160.818 Y175.79 E.26332
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.263 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14473
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X173.294 Y175.05 E.08157
G1 X173.294 Y173.646 E.04705
G1 X168.598 Y168.95 E.22252
G1 X172.436 Y168.95 E.12861
G1 X173.477 Y169.991 E.04932
M204 S10000
G1 X174.032 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F14473
M204 S8000
G1 X173.676 Y168.984 E.01047
G1 X173.676 Y175.016 E.17712
G1 X174.032 Y175.016 E.01047
G1 X174.032 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X174.032 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I1.149 J-.402 P1  F60000
G1 X171.706 Y163.398 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14473
M204 S8000
M73 P56 R6
G1 X161.21 Y163.398 E.35172
G1 X161.21 Y156.602 E.22773
G1 X171.706 Y156.602 E.35172
G1 X171.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X171.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11653
M204 S5000
G1 X160.818 Y163.79 E.3452
G1 X160.818 Y156.21 E.23529
G1 X167.939 Y156.21 E.22104
G1 X168.339 Y156.21 E.01242
G1 F10964.179
G1 X168.739 Y156.21 E.01242
G1 F9704.851
G1 X169.139 Y156.21 E.01242
G1 F8522.323
G1 X169.539 Y156.21 E.01242
G1 F7416.595
G1 X169.939 Y156.21 E.01242
G1 F6387.667
G1 X170.339 Y156.21 E.01242
G1 F5435.539
G1 X170.739 Y156.21 E.01242
G1 F4560.211
G1 X171.139 Y156.21 E.01242
G1 F3761.683
G1 X171.539 Y156.21 E.01242
G1 F3039.955
G1 X171.939 Y156.21 E.01242
G1 F2395.027
G1 X172.098 Y156.21 E.00494
G1 F2160
G1 X172.098 Y163.79 E.23529
G1 F2304.912
G1 X171.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X170.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I1.144 J.416 P1  F60000
G1 X171.292 Y162.984 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F14473
M204 S8000
G1 X171.292 Y157.076 E.20455
M204 S10000
G1 X171.061 Y159.899 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14473
M204 S8000
G1 X168.112 Y156.95 E.13975
G1 X164.274 Y156.95 E.12861
G1 X170.374 Y163.05 E.28905
G1 X166.536 Y163.05 E.12861
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I.989 J.708 P1  F60000
G1 X170.142 Y151.398 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F14473
M204 S8000
G1 X161.21 Y151.398 E.29932
G1 X161.21 Y144.602 E.22773
G1 X170.142 Y144.602 E.29932
G1 X170.142 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X170.534 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11653
M204 S5000
G1 X170.459 Y151.79 E.00231
G1 X160.818 Y151.79 E.29929
G1 X160.818 Y144.21 E.23529
G1 X168.459 Y144.21 E.23721
G1 X168.859 Y144.21 E.01242
G1 F11487.801
G1 X169.259 Y144.21 E.01242
G1 F10197.847
G1 X169.659 Y144.21 E.01242
G1 F8984.692
G1 X170.059 Y144.21 E.01242
G1 F7848.337
G1 X170.459 Y144.21 E.01242
G1 F6788.782
G1 X170.534 Y144.21 E.00231
G1 F6600
G1 X170.534 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X170.459 Y151.79 E-.03634
G1 X169.555 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.2 I1.212 J.114 P1  F60000
G1 X169.977 Y147.301 Z4.2
G1 Z3.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14473
M204 S8000
G1 X167.626 Y144.95 E.11139
G1 X163.788 Y144.95 E.12861
G1 X169.794 Y150.956 E.28459
G1 X169.794 Y151.05 E.00315
G1 X166.05 Y151.05 E.12546
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z4.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 20/60
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 15
G1 X175 Y167.631 F60000
G1 Z4
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X175 Y165.754 E.05827
G1 X175.877 Y165.754 E.02722
G1 X175.877 Y167.859 E.06533
; WIPE_START
G1 X175.877 Y166.859 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I.513 J1.104 P1  F60000
G1 X178.254 Y165.754 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.34552
G1 X189.385 Y168.631 E.08931
G1 X178.254 Y168.631 E.34552
G1 X178.254 Y171.508 E.08931
G1 X189.385 Y171.508 E.34552
G1 X189.385 Y174.385 E.08931
G1 X178.254 Y174.385 E.34552
G1 X178.254 Y177.262 E.08931
G1 X189.385 Y177.262 E.34552
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I-.019 J-1.217 P1  F60000
G1 X177.631 Y177.432 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X177.631 Y165.754 E.3625
G1 X176.754 Y165.754 E.02722
G1 X176.754 Y177.263 E.35724
G1 X175.877 Y177.263 E.02722
G1 X175.87 Y176.388 E.02714
G2 X175.586 Y176.538 I-.067 J.217 E.01108
G1 X175 Y176.538 E.01818
G1 X175 Y177.432 E.02775
; COOLING_NODE: 0
; WIPE_START
G1 X175 Y176.538 E-.33966
G1 X175.106 Y176.538 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I.604 J-1.057 P1  F60000
G1 X161.21 Y168.602 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13855
M204 S8000
G1 X174.761 Y168.602 E.45409
G1 X174.761 Y175.398 E.22773
G1 X161.21 Y175.398 E.45409
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11696
M204 S5000
G1 X169.647 Y168.21 E.27408
G1 X170.047 Y168.21 E.01242
G1 F10730.417
G1 X170.447 Y168.21 E.01242
G1 F9484.997
G1 X170.847 Y168.21 E.01242
G1 F8316.378
G1 X171.247 Y168.21 E.01242
G1 F7224.559
G1 X171.647 Y168.21 E.01242
G1 F6209.539
G1 X172.047 Y168.21 E.01242
G1 F5271.32
G1 X172.447 Y168.21 E.01242
G1 F4409.901
G1 X172.847 Y168.21 E.01242
G1 F3625.281
G1 X173.247 Y168.21 E.01242
G1 F2917.462
G1 X173.647 Y168.21 E.01242
G1 F2286.443
G1 X174.047 Y168.21 E.01242
G1 F1732.224
G1 X174.447 Y168.21 E.01242
G1 F1254.804
G1 X174.847 Y168.21 E.01242
G1 F854.185
G1 X175.153 Y168.21 E.00948
G1 F600
G1 X175.153 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X174.847 Y175.79 E.00948
G1 F1254.804
G1 X174.447 Y175.79 E.01242
G1 F1732.224
G1 X174.047 Y175.79 E.01242
G1 F2286.443
G1 X173.647 Y175.79 E.01242
G1 F2917.462
G1 X173.247 Y175.79 E.01242
G1 F3625.281
G1 X172.847 Y175.79 E.01242
G1 F4409.901
G1 X172.447 Y175.79 E.01242
G1 F5271.32
G1 X172.047 Y175.79 E.01242
G1 F6209.539
G1 X171.647 Y175.79 E.01242
G1 F7224.559
G1 X171.247 Y175.79 E.01242
G1 F8316.378
G1 X170.847 Y175.79 E.01242
G1 F9484.997
G1 X170.447 Y175.79 E.01242
G1 F10730.417
G1 X170.047 Y175.79 E.01242
G1 F11696
G1 X169.647 Y175.79 E.01242
G1 X160.818 Y175.79 E.27408
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.263 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I-.8 J.917 P1  F60000
G1 X162.395 Y168.767 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13855
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X173.64 Y169.036 E.28501
G1 X173.64 Y172.874 E.12861
G1 X171.281 Y175.233 E.1118
M204 S10000
G1 X174.379 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39963
G1 F13855
M204 S8000
G1 X174.022 Y168.984 E.01047
G1 X174.022 Y175.016 E.17713
G1 X174.379 Y175.016 E.01047
G1 X174.379 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X174.379 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I1.141 J-.424 P1  F60000
G1 X171.906 Y163.398 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13855
M204 S8000
G1 X161.21 Y163.398 E.35842
G1 X161.21 Y156.602 E.22773
G1 X171.906 Y156.602 E.35842
G1 X171.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X172.298 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X172.139 Y163.79 E.00494
G1 F6674.092
G1 X171.739 Y163.79 E.01242
G1 F7724.985
G1 X171.339 Y163.79 E.01242
G1 F8852.677
G1 X170.939 Y163.79 E.01242
G1 F10057.169
G1 X170.539 Y163.79 E.01242
G1 F11338.461
G1 X170.139 Y163.79 E.01242
G1 F11696
G1 X169.739 Y163.79 E.01242
G1 X160.818 Y163.79 E.27692
G1 X160.818 Y156.21 E.23529
G1 X168.139 Y156.21 E.22725
G1 X168.539 Y156.21 E.01242
G1 F10964.179
G1 X168.939 Y156.21 E.01242
G1 F9704.851
G1 X169.339 Y156.21 E.01242
G1 F8522.323
G1 X169.739 Y156.21 E.01242
G1 F7416.595
G1 X170.139 Y156.21 E.01242
G1 F6387.667
G1 X170.539 Y156.21 E.01242
G1 F5435.539
G1 X170.939 Y156.21 E.01242
G1 F4560.211
G1 X171.339 Y156.21 E.01242
G1 F3761.683
G1 X171.739 Y156.21 E.01242
G1 F3039.955
G1 X172.139 Y156.21 E.01242
G1 F2395.027
G1 X172.298 Y156.21 E.00494
G1 F2160
G1 X172.298 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X172.139 Y163.79 E-.06458
G1 X171.739 Y163.79 E-.152
G1 X171.339 Y163.79 E-.152
G1 X171.309 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I1.187 J.27 P1  F60000
G1 X171.492 Y162.984 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F13855
M204 S8000
G1 X171.492 Y157.076 E.20455
M204 S10000
G1 X167.929 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13855
M204 S8000
G1 X171.078 Y160.084 E.14923
G1 X171.078 Y156.95 E.10501
G1 X170.374 Y156.95 E.0236
G1 X164.274 Y163.05 E.28905
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
M73 P57 R6
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I.733 J.971 P1  F60000
G1 X170.257 Y151.398 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F13855
M204 S8000
G1 X161.21 Y151.398 E.30319
G1 X161.21 Y144.602 E.22773
G1 X170.257 Y144.602 E.30319
G1 X170.257 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X170.649 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11696
M204 S5000
G1 X170.575 Y151.79 E.00231
G1 X160.818 Y151.79 E.30287
G1 X160.818 Y144.21 E.23529
G1 X168.575 Y144.21 E.24079
G1 X168.975 Y144.21 E.01242
G1 F11487.801
G1 X169.375 Y144.21 E.01242
G1 F10197.847
G1 X169.775 Y144.21 E.01242
G1 F8984.692
G1 X170.175 Y144.21 E.01242
G1 F7848.337
G1 X170.575 Y144.21 E.01242
G1 F6788.782
G1 X170.649 Y144.21 E.00231
G1 F6600
G1 X170.649 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X170.575 Y151.79 E-.03634
G1 X169.671 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.4 I.494 J-1.112 P1  F60000
G1 X168.415 Y151.233 Z4.4
G1 Z4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13855
M204 S8000
G1 X169.909 Y149.739 E.07079
G1 X169.909 Y145.901 E.12861
G1 X164.76 Y151.05 E.244
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z4.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 21/60
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
; OBJECT_ID: 15
G1 X178.254 Y165.754 F60000
G1 Z4.2
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.34552
G1 X189.385 Y168.631 E.08931
G1 X178.254 Y168.631 E.34552
G1 X178.254 Y171.508 E.08931
G1 X189.385 Y171.508 E.34552
G1 X189.385 Y174.385 E.08931
G1 X178.254 Y174.385 E.34552
G1 X178.254 Y177.262 E.08931
G1 X189.385 Y177.262 E.34552
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I.054 J-1.216 P1  F60000
G1 X174.83 Y176.664 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X177.877 Y176.664 E.09458
G1 X177.877 Y175.787 E.02722
G1 X176.444 Y175.787 E.04449
G1 X176.444 Y174.91 E.02722
G1 X177.877 Y174.91 E.04449
G1 X177.877 Y174.033 E.02722
G1 X176.444 Y174.033 E.04449
G1 X176.444 Y173.156 E.02722
G1 X177.877 Y173.156 E.04449
G1 X177.877 Y172.279 E.02722
G1 X176.444 Y172.279 E.04449
G1 X176.444 Y171.402 E.02722
G1 X177.877 Y171.402 E.04449
G1 X177.877 Y170.525 E.02722
G1 X176.444 Y170.525 E.04449
G1 X176.444 Y169.648 E.02722
G1 X177.877 Y169.648 E.04449
G1 X177.877 Y168.771 E.02722
G1 X176.444 Y168.771 E.04449
G1 X176.444 Y167.894 E.02722
G1 X177.877 Y167.894 E.04449
G1 X177.877 Y167.017 E.02722
G1 X175 Y167.017 E.08932
G1 X175 Y166.139 E.02722
G1 X178.047 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X177.047 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I-.187 J-1.203 P1  F60000
G1 X161.21 Y168.602 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13865
M204 S8000
G1 X175.107 Y168.602 E.4657
G1 X175.107 Y175.398 E.22773
G1 X161.21 Y175.398 E.4657
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11734
M204 S5000
G1 X169.994 Y168.21 E.28483
G1 X170.394 Y168.21 E.01242
G1 F10730.417
G1 X170.794 Y168.21 E.01242
G1 F9484.997
G1 X171.194 Y168.21 E.01242
G1 F8316.378
G1 X171.594 Y168.21 E.01242
G1 F7224.559
G1 X171.994 Y168.21 E.01242
G1 F6209.539
G1 X172.394 Y168.21 E.01242
G1 F5271.32
G1 X172.794 Y168.21 E.01242
G1 F4409.901
G1 X173.194 Y168.21 E.01242
G1 F3625.281
G1 X173.594 Y168.21 E.01242
G1 F2917.462
G1 X173.994 Y168.21 E.01242
G1 F2286.443
G1 X174.394 Y168.21 E.01242
G1 F1732.224
G1 X174.794 Y168.21 E.01242
G1 F1254.804
G1 X175.194 Y168.21 E.01242
G1 F854.185
G1 X175.499 Y168.21 E.00948
G1 F600
G1 X175.499 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X175.194 Y175.79 E.00948
G1 F1254.804
G1 X174.794 Y175.79 E.01242
G1 F1732.224
G1 X174.394 Y175.79 E.01242
G1 F2286.443
G1 X173.994 Y175.79 E.01242
G1 F2917.462
G1 X173.594 Y175.79 E.01242
G1 F3625.281
G1 X173.194 Y175.79 E.01242
G1 F4409.901
G1 X172.794 Y175.79 E.01242
G1 F5271.32
G1 X172.394 Y175.79 E.01242
G1 F6209.539
G1 X171.994 Y175.79 E.01242
G1 F7224.559
G1 X171.594 Y175.79 E.01242
G1 F8316.378
G1 X171.194 Y175.79 E.01242
G1 F9484.997
G1 X170.794 Y175.79 E.01242
G1 F10730.417
G1 X170.394 Y175.79 E.01242
G1 F11734
G1 X169.994 Y175.79 E.01242
G1 X160.818 Y175.79 E.28483
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.263 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13865
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X173.987 Y175.05 E.10478
G1 X173.987 Y174.339 E.02383
G1 X168.598 Y168.95 E.25535
G1 X172.436 Y168.95 E.12861
G1 X174.17 Y170.684 E.08215
M204 S10000
G1 X174.725 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39963
G1 F13865
M204 S8000
G1 X174.368 Y168.984 E.01047
G1 X174.368 Y175.016 E.17713
G1 X174.725 Y175.016 E.01047
G1 X174.725 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X174.725 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I1.132 J-.446 P1  F60000
G1 X172.106 Y163.398 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13865
M204 S8000
G1 X161.21 Y163.398 E.36512
G1 X161.21 Y156.602 E.22773
G1 X172.106 Y156.602 E.36512
G1 X172.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X172.498 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X172.339 Y163.79 E.00494
G1 F6674.092
G1 X171.939 Y163.79 E.01242
G1 F7724.985
G1 X171.539 Y163.79 E.01242
G1 F8852.677
G1 X171.139 Y163.79 E.01242
G1 F10057.169
G1 X170.739 Y163.79 E.01242
G1 F11338.461
G1 X170.339 Y163.79 E.01242
G1 F11734
G1 X169.939 Y163.79 E.01242
G1 X160.818 Y163.79 E.28312
G1 X160.818 Y156.21 E.23529
G1 X168.339 Y156.21 E.23346
G1 X168.739 Y156.21 E.01242
G1 F10964.179
G1 X169.139 Y156.21 E.01242
G1 F9704.851
G1 X169.539 Y156.21 E.01242
G1 F8522.323
G1 X169.939 Y156.21 E.01242
G1 F7416.595
G1 X170.339 Y156.21 E.01242
G1 F6387.667
G1 X170.739 Y156.21 E.01242
G1 F5435.539
G1 X171.139 Y156.21 E.01242
G1 F4560.211
G1 X171.539 Y156.21 E.01242
G1 F3761.683
G1 X171.939 Y156.21 E.01242
G1 F3039.955
G1 X172.339 Y156.21 E.01242
G1 F2395.027
G1 X172.498 Y156.21 E.00494
G1 F2160
G1 X172.498 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X172.339 Y163.79 E-.06458
G1 X171.939 Y163.79 E-.152
G1 X171.539 Y163.79 E-.152
M73 P57 R5
G1 X171.509 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I1.187 J.27 P1  F60000
G1 X171.692 Y162.984 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F13865
M204 S8000
G1 X171.692 Y157.076 E.20455
M204 S10000
G1 X171.461 Y160.299 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13865
M204 S8000
G1 X168.112 Y156.95 E.15871
G1 X164.274 Y156.95 E.12861
G1 X170.374 Y163.05 E.28905
G1 X166.536 Y163.05 E.12861
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I.98 J.722 P1  F60000
G1 X170.373 Y151.398 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F13865
M204 S8000
G1 X161.21 Y151.398 E.30706
G1 X161.21 Y144.602 E.22773
G1 X170.373 Y144.602 E.30706
G1 X170.373 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X170.765 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11734
M204 S5000
G1 X170.69 Y151.79 E.00231
G1 X160.818 Y151.79 E.30646
G1 X160.818 Y144.21 E.23529
G1 X168.69 Y144.21 E.24437
G1 X169.09 Y144.21 E.01242
G1 F11487.801
G1 X169.49 Y144.21 E.01242
G1 F10197.847
G1 X169.89 Y144.21 E.01242
G1 F8984.692
G1 X170.29 Y144.21 E.01242
G1 F7848.337
G1 X170.69 Y144.21 E.01242
G1 F6788.782
G1 X170.765 Y144.21 E.00231
G1 F6600
G1 X170.765 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X170.69 Y151.79 E-.03634
G1 X169.786 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.6 I1.211 J.12 P1  F60000
G1 X170.208 Y147.532 Z4.6
G1 Z4.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13865
M204 S8000
G1 X167.626 Y144.95 E.12233
G1 X163.788 Y144.95 E.12861
G1 X169.888 Y151.05 E.28905
G1 X166.05 Y151.05 E.12861
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
M73 P58 R5
G3 Z4.6 I1.217 J0 P1  F60000
;===== machine: H2C timelapse =====
;======== date: 20260122 ========

; SKIPPABLE_START
; SKIPTYPE: timelapse

M1002 judge_flag timelapse_record_flag
M622 J1
    
        M993 A2 B2 C2
        M993 A0 B0 C0
    

    

    
        M9711 M0 E0 U257 V159 Z4.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 22/60
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
; OBJECT_ID: 15
G1 X175 Y167.631 F60000
G1 Z4.4
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X175 Y165.754 E.05827
G1 X175.877 Y165.754 E.02722
G1 X175.877 Y167.631 E.05827
; WIPE_START
G1 X175.877 Y166.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I.421 J1.142 P1  F60000
G1 X178.254 Y165.754 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.34552
G1 X189.385 Y168.631 E.08931
G1 X178.254 Y168.631 E.34552
G1 X178.254 Y171.508 E.08931
G1 X189.385 Y171.508 E.34552
G1 X189.385 Y174.385 E.08931
G1 X178.254 Y174.385 E.34552
G1 X178.254 Y177.262 E.08931
G1 X189.385 Y177.262 E.34552
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I-.019 J-1.217 P1  F60000
G1 X177.631 Y177.432 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X177.631 Y165.754 E.3625
G1 X176.754 Y165.754 E.02722
G1 X176.754 Y177.263 E.35724
G1 X175.877 Y177.263 E.02722
G1 X175.877 Y176.538 E.02248
G1 X175 Y176.538 E.02722
G1 X175 Y177.432 E.02775
; COOLING_NODE: 0
; WIPE_START
G1 X175 Y176.538 E-.33966
G1 X175.106 Y176.538 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I.604 J-1.057 P1  F60000
G1 X161.21 Y168.602 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
M204 S8000
G1 X175.453 Y168.602 E.47731
G1 X175.453 Y175.398 E.22773
G1 X161.21 Y175.398 E.47731
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11769
M204 S5000
G1 X170.34 Y168.21 E.29558
G1 X170.74 Y168.21 E.01242
G1 F10730.417
G1 X171.14 Y168.21 E.01242
G1 F9484.997
G1 X171.54 Y168.21 E.01242
G1 F8316.378
G1 X171.94 Y168.21 E.01242
G1 F7224.559
G1 X172.34 Y168.21 E.01242
G1 F6209.539
G1 X172.74 Y168.21 E.01242
G1 F5271.32
G1 X173.14 Y168.21 E.01242
G1 F4409.901
G1 X173.54 Y168.21 E.01242
G1 F3625.281
G1 X173.94 Y168.21 E.01242
G1 F2917.462
G1 X174.34 Y168.21 E.01242
G1 F2286.443
G1 X174.74 Y168.21 E.01242
G1 F1732.224
G1 X175.14 Y168.21 E.01242
G1 F1254.804
G1 X175.54 Y168.21 E.01242
G1 F854.185
G1 X175.846 Y168.21 E.00948
G1 F600
G1 X175.846 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X175.54 Y175.79 E.00948
G1 F1254.804
G1 X175.14 Y175.79 E.01242
G1 F1732.224
G1 X174.74 Y175.79 E.01242
G1 F2286.443
G1 X174.34 Y175.79 E.01242
G1 F2917.462
G1 X173.94 Y175.79 E.01242
G1 F3625.281
G1 X173.54 Y175.79 E.01242
G1 F4409.901
G1 X173.14 Y175.79 E.01242
G1 F5271.32
G1 X172.74 Y175.79 E.01242
G1 F6209.539
G1 X172.34 Y175.79 E.01242
G1 F7224.559
G1 X171.94 Y175.79 E.01242
G1 F8316.378
G1 X171.54 Y175.79 E.01242
G1 F9484.997
G1 X171.14 Y175.79 E.01242
G1 F10730.417
G1 X170.74 Y175.79 E.01242
G1 F11769
G1 X170.34 Y175.79 E.01242
G1 X160.818 Y175.79 E.29558
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.264 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I-.8 J.917 P1  F60000
G1 X162.395 Y168.767 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14198
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X173.726 Y168.95 E.28905
G1 X174.333 Y168.95 E.02036
G1 X174.333 Y172.181 E.10825
G1 X171.281 Y175.233 E.14464
M204 S10000
G1 X175.072 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F14198
M204 S8000
G1 X174.715 Y168.984 E.01047
G1 X174.715 Y175.016 E.17712
G1 X175.072 Y175.016 E.01047
G1 X175.072 Y169.044 E.17536
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X175.072 Y170.044 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I1.124 J-.468 P1  F60000
G1 X172.306 Y163.398 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
M204 S8000
G1 X161.21 Y163.398 E.37183
G1 X161.21 Y156.602 E.22773
G1 X172.306 Y156.602 E.37183
G1 X172.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X172.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11769
M204 S5000
G1 X160.818 Y163.79 E.36383
G1 X160.818 Y156.21 E.23529
G1 X168.539 Y156.21 E.23967
G1 X168.939 Y156.21 E.01242
G1 F10964.179
G1 X169.339 Y156.21 E.01242
G1 F9704.851
G1 X169.739 Y156.21 E.01242
G1 F8522.323
G1 X170.139 Y156.21 E.01242
G1 F7416.595
G1 X170.539 Y156.21 E.01242
G1 F6387.667
G1 X170.939 Y156.21 E.01242
G1 F5435.539
G1 X171.339 Y156.21 E.01242
G1 F4560.211
G1 X171.739 Y156.21 E.01242
G1 F3761.683
G1 X172.139 Y156.21 E.01242
G1 F3039.955
G1 X172.539 Y156.21 E.01242
G1 F2395.027
G1 X172.698 Y156.21 E.00494
G1 F2160
G1 X172.698 Y163.79 E.23529
G1 F2304.912
G1 X172.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X171.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I1.144 J.416 P1  F60000
G1 X171.892 Y162.984 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F14198
M204 S8000
G1 X171.892 Y157.076 E.20455
M204 S10000
G1 X167.929 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14198
M204 S8000
G1 X171.478 Y159.684 E.16819
G1 X171.478 Y156.95 E.0916
G1 X170.374 Y156.95 E.03701
G1 X164.274 Y163.05 E.28905
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I.72 J.981 P1  F60000
G1 X170.488 Y151.398 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F14198
M204 S8000
G1 X161.21 Y151.398 E.31092
G1 X161.21 Y144.602 E.22773
G1 X170.488 Y144.602 E.31092
G1 X170.488 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X170.88 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11769
M204 S5000
G1 X170.806 Y151.79 E.00231
G1 X160.818 Y151.79 E.31004
G1 X160.818 Y144.21 E.23529
G1 X168.806 Y144.21 E.24796
G1 X169.206 Y144.21 E.01242
G1 F11487.801
G1 X169.606 Y144.21 E.01242
G1 F10197.847
G1 X170.006 Y144.21 E.01242
G1 F8984.692
G1 X170.406 Y144.21 E.01242
G1 F7848.337
G1 X170.806 Y144.21 E.01242
G1 F6788.782
G1 X170.88 Y144.21 E.00231
G1 F6600
G1 X170.88 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X170.806 Y151.79 E-.03634
G1 X169.901 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z4.8 I.427 J-1.14 P1  F60000
G1 X168.415 Y151.233 Z4.8
G1 Z4.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14198
M204 S8000
G1 X170.14 Y149.508 E.08174
G1 X170.14 Y145.67 E.12861
G1 X164.76 Y151.05 E.25494
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z4.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 23/60
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
; OBJECT_ID: 15
G1 X178.254 Y165.754 F60000
G1 Z4.6
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.34552
G1 X189.385 Y168.631 E.08931
G1 X178.254 Y168.631 E.34552
G1 X178.254 Y171.508 E.08931
G1 X189.385 Y171.508 E.34552
G1 X189.385 Y174.385 E.08931
G1 X178.254 Y174.385 E.34552
G1 X178.254 Y177.262 E.08931
G1 X189.385 Y177.262 E.34552
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I.054 J-1.216 P1  F60000
G1 X174.83 Y176.664 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X177.877 Y176.664 E.09458
G1 X177.877 Y175.787 E.02722
G1 X177.137 Y175.787 E.02298
G1 X177.137 Y174.91 E.02722
G1 X177.877 Y174.91 E.02298
G1 X177.877 Y174.033 E.02722
G1 X177.137 Y174.033 E.02298
G1 X177.137 Y173.156 E.02722
G1 X177.877 Y173.156 E.02298
G1 X177.877 Y172.279 E.02722
G1 X177.137 Y172.279 E.02298
G1 X177.137 Y171.402 E.02722
G1 X177.877 Y171.402 E.02298
G1 X177.877 Y170.525 E.02722
G1 X177.137 Y170.525 E.02298
G1 X177.137 Y169.648 E.02722
G1 X177.877 Y169.648 E.02298
M73 P59 R5
G1 X177.877 Y168.771 E.02722
G1 X177.137 Y168.771 E.02298
G1 X177.137 Y167.894 E.02722
G1 X177.877 Y167.894 E.02298
G1 X177.877 Y167.017 E.02722
G1 X175 Y167.017 E.08932
G1 X175 Y166.139 E.02722
G1 X178.047 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X177.047 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I-.187 J-1.203 P1  F60000
G1 X161.21 Y168.602 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13187
M204 S8000
G1 X175.8 Y168.602 E.48892
G1 X175.8 Y175.398 E.22773
G1 X161.21 Y175.398 E.48892
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11799
M204 S5000
G1 X170.687 Y168.21 E.30634
G1 X171.087 Y168.21 E.01242
G1 F10730.417
G1 X171.487 Y168.21 E.01242
G1 F9484.997
G1 X171.887 Y168.21 E.01242
G1 F8316.378
G1 X172.287 Y168.21 E.01242
G1 F7224.559
G1 X172.687 Y168.21 E.01242
G1 F6209.539
G1 X173.087 Y168.21 E.01242
G1 F5271.32
G1 X173.487 Y168.21 E.01242
G1 F4409.901
G1 X173.887 Y168.21 E.01242
G1 F3625.281
G1 X174.287 Y168.21 E.01242
G1 F2917.462
G1 X174.687 Y168.21 E.01242
G1 F2286.443
G1 X175.087 Y168.21 E.01242
G1 F1732.224
G1 X175.487 Y168.21 E.01242
G1 F1254.804
G1 X175.887 Y168.21 E.01242
G1 F854.185
G1 X176.192 Y168.21 E.00948
G1 F600
G1 X176.192 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X175.887 Y175.79 E.00948
G1 F1254.804
G1 X175.487 Y175.79 E.01242
G1 F1732.224
G1 X175.087 Y175.79 E.01242
G1 F2286.443
G1 X174.687 Y175.79 E.01242
G1 F2917.462
G1 X174.287 Y175.79 E.01242
G1 F3625.281
G1 X173.887 Y175.79 E.01242
G1 F4409.901
G1 X173.487 Y175.79 E.01242
G1 F5271.32
G1 X173.087 Y175.79 E.01242
G1 F6209.539
G1 X172.687 Y175.79 E.01242
G1 F7224.559
G1 X172.287 Y175.79 E.01242
G1 F8316.378
G1 X171.887 Y175.79 E.01242
G1 F9484.997
G1 X171.487 Y175.79 E.01242
G1 F10730.417
G1 X171.087 Y175.79 E.01242
G1 F11799
G1 X170.687 Y175.79 E.01242
G1 X160.818 Y175.79 E.30634
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.264 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13187
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X174.68 Y175.031 E.128
G1 X168.598 Y168.95 E.28819
G1 X172.436 Y168.95 E.12861
G1 X174.863 Y171.377 E.11498
M204 S10000
G1 X175.061 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F13187
M204 S8000
G1 X175.061 Y175.016 E.17712
G1 X175.418 Y175.016 E.01047
G1 X175.418 Y168.984 E.17712
G1 X175.121 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X175.418 Y168.984 E-.11275
G1 X175.418 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I1.104 J-.511 P1  F60000
G1 X172.506 Y163.398 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13187
M204 S8000
G1 X161.21 Y163.398 E.37853
G1 X161.21 Y156.602 E.22773
G1 X172.506 Y156.602 E.37853
G1 X172.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X172.739 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11799
M204 S5000
G1 X160.818 Y163.79 E.37004
G1 X160.818 Y156.21 E.23529
G1 X168.739 Y156.21 E.24587
G1 X169.139 Y156.21 E.01242
G1 F10964.179
G1 X169.539 Y156.21 E.01242
G1 F9704.851
G1 X169.939 Y156.21 E.01242
G1 F8522.323
G1 X170.339 Y156.21 E.01242
G1 F7416.595
G1 X170.739 Y156.21 E.01242
G1 F6387.667
G1 X171.139 Y156.21 E.01242
G1 F5435.539
G1 X171.539 Y156.21 E.01242
G1 F4560.211
G1 X171.939 Y156.21 E.01242
G1 F3761.683
G1 X172.339 Y156.21 E.01242
G1 F3039.955
G1 X172.739 Y156.21 E.01242
G1 F2395.027
G1 X172.898 Y156.21 E.00494
G1 F2160
G1 X172.898 Y163.79 E.23529
G1 F2304.912
G1 X172.799 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X171.799 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I1.144 J.416 P1  F60000
G1 X172.092 Y162.984 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F13187
M204 S8000
G1 X172.092 Y157.076 E.20455
M204 S10000
G1 X171.861 Y160.699 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13187
M204 S8000
G1 X168.112 Y156.95 E.17766
G1 X164.274 Y156.95 E.12861
G1 X170.374 Y163.05 E.28905
G1 X166.536 Y163.05 E.12861
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I.97 J.735 P1  F60000
G1 X170.604 Y151.398 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F13187
M204 S8000
G1 X161.21 Y151.398 E.31479
G1 X161.21 Y144.602 E.22773
G1 X170.604 Y144.602 E.31479
G1 X170.604 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X170.996 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11799
M204 S5000
G1 X170.921 Y151.79 E.00231
G1 X160.818 Y151.79 E.31362
G1 X160.818 Y144.21 E.23529
G1 X168.921 Y144.21 E.25154
G1 X169.321 Y144.21 E.01242
G1 F11487.801
G1 X169.721 Y144.21 E.01242
G1 F10197.847
G1 X170.121 Y144.21 E.01242
G1 F8984.692
G1 X170.521 Y144.21 E.01242
G1 F7848.337
G1 X170.921 Y144.21 E.01242
G1 F6788.782
G1 X170.996 Y144.21 E.00231
G1 F6600
G1 X170.996 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X170.921 Y151.79 E-.03634
G1 X170.017 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5 I1.21 J.127 P1  F60000
G1 X170.439 Y147.763 Z5
G1 Z4.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13187
M204 S8000
G1 X167.626 Y144.95 E.13328
G1 X163.788 Y144.95 E.12861
G1 X169.888 Y151.05 E.28905
G1 X166.05 Y151.05 E.12861
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z5 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 24/60
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
; OBJECT_ID: 15
G1 X175 Y167.631 F60000
G1 Z4.8
G1 E.4 F1800
M106 S255
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X175 Y165.754 E.05827
G1 X175.877 Y165.754 E.02722
G1 X175.877 Y167.462 E.053
G1 X176.754 Y167.462 E.02722
G1 X176.754 Y165.754 E.053
G1 X177.631 Y165.754 E.02722
G1 X177.631 Y177.432 E.3625
M204 S10000
G1 X176.754 Y177.432 F60000
G1 F4800
M204 S8000
G1 X176.754 Y176.538 E.02775
G1 X175.877 Y176.538 E.02722
G1 X175.877 Y177.263 E.02248
G1 X175 Y177.263 E.02722
G1 X175 Y176.369 E.02775
M204 S10000
G1 X178.254 Y176.784 F60000
; FEATURE: Support transition
G1 F3000
M204 S8000
G1 X178.254 Y177.263 E.01485
G1 X178.508 Y177.263 E.00789
G1 X178.508 Y165.754 E.35724
G1 X179.385 Y165.754 E.02722
G1 X179.385 Y177.263 E.35724
G1 X180.262 Y177.263 E.02722
G1 X180.262 Y165.754 E.35724
G1 X180.754 Y165.754 E.01527
G1 X180.754 Y177.263 E.35724
G1 X180.451 Y177.263 E.00942
M204 S10000
G1 X189.385 Y177.262 F60000
; FEATURE: Support
G1 F9000
M204 S8000
G1 X181.131 Y177.262 E.25621
G1 X181.131 Y174.385 E.08931
G1 X189.385 Y174.385 E.25621
G1 X189.385 Y171.508 E.08931
G1 X181.131 Y171.508 E.25621
G1 X181.131 Y168.631 E.08931
G1 X189.385 Y168.631 E.25621
G1 X189.385 Y165.754 E.08931
G1 X181.131 Y165.754 E.25621
; COOLING_NODE: 0
; WIPE_START
G1 X182.131 Y165.754 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I-.164 J-1.206 P1  F60000
G1 X161.21 Y168.602 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X176.146 Y168.602 E.50053
G1 X176.146 Y175.398 E.22773
G1 X161.21 Y175.398 E.50053
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11827
M204 S5000
G1 X171.033 Y168.21 E.31709
G1 X171.433 Y168.21 E.01242
M73 P60 R5
G1 F10730.417
G1 X171.833 Y168.21 E.01242
G1 F9484.997
G1 X172.233 Y168.21 E.01242
G1 F8316.378
G1 X172.633 Y168.21 E.01242
G1 F7224.559
G1 X173.033 Y168.21 E.01242
G1 F6209.539
G1 X173.433 Y168.21 E.01242
G1 F5271.32
G1 X173.833 Y168.21 E.01242
G1 F4409.901
G1 X174.233 Y168.21 E.01242
G1 F3625.281
G1 X174.633 Y168.21 E.01242
G1 F2917.462
G1 X175.033 Y168.21 E.01242
G1 F2286.443
G1 X175.433 Y168.21 E.01242
G1 F1732.224
G1 X175.833 Y168.21 E.01242
G1 F1254.804
G1 X176.233 Y168.21 E.01242
G1 F854.185
G1 X176.538 Y168.21 E.00948
G1 F600
G1 X176.538 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X176.233 Y175.79 E.00948
G1 F1254.804
G1 X175.833 Y175.79 E.01242
G1 F1732.224
G1 X175.433 Y175.79 E.01242
G1 F2286.443
G1 X175.033 Y175.79 E.01242
G1 F2917.462
G1 X174.633 Y175.79 E.01242
G1 F3625.281
G1 X174.233 Y175.79 E.01242
G1 F4409.901
G1 X173.833 Y175.79 E.01242
G1 F5271.32
G1 X173.433 Y175.79 E.01242
G1 F6209.539
G1 X173.033 Y175.79 E.01242
G1 F7224.559
G1 X172.633 Y175.79 E.01242
G1 F8316.378
G1 X172.233 Y175.79 E.01242
G1 F9484.997
G1 X171.833 Y175.79 E.01242
G1 F10730.417
G1 X171.433 Y175.79 E.01242
G1 F11827
G1 X171.033 Y175.79 E.01242
G1 X160.818 Y175.79 E.31709
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.264 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I-.8 J.917 P1  F60000
G1 X162.395 Y168.767 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X173.726 Y168.95 E.28905
G1 X175.026 Y168.95 E.04357
G1 X175.026 Y171.488 E.08504
G1 X171.281 Y175.233 E.17747
M204 S10000
G1 X175.408 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X175.408 Y175.016 E.17712
G1 X175.764 Y175.016 E.01047
G1 X175.764 Y168.984 E.17712
G1 X175.468 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X175.764 Y168.984 E-.11275
G1 X175.764 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I1.094 J-.532 P1  F60000
G1 X172.706 Y163.398 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.38523
G1 X161.21 Y156.602 E.22773
G1 X172.706 Y156.602 E.38523
G1 X172.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X172.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11827
M204 S5000
G1 X160.818 Y163.79 E.37625
G1 X160.818 Y156.21 E.23529
G1 X168.939 Y156.21 E.25208
G1 X169.339 Y156.21 E.01242
G1 F10964.179
G1 X169.739 Y156.21 E.01242
G1 F9704.851
G1 X170.139 Y156.21 E.01242
G1 F8522.323
G1 X170.539 Y156.21 E.01242
G1 F7416.595
G1 X170.939 Y156.21 E.01242
G1 F6387.667
G1 X171.339 Y156.21 E.01242
G1 F5435.539
G1 X171.739 Y156.21 E.01242
G1 F4560.211
G1 X172.139 Y156.21 E.01242
G1 F3761.683
G1 X172.539 Y156.21 E.01242
G1 F3039.955
G1 X172.939 Y156.21 E.01242
G1 F2395.027
G1 X173.098 Y156.21 E.00494
G1 F2160
G1 X173.098 Y163.79 E.23529
G1 F2304.912
G1 X172.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X171.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I1.144 J.416 P1  F60000
G1 X172.292 Y162.984 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X172.292 Y157.076 E.20455
M204 S10000
G1 X167.929 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.878 Y159.284 E.18714
G1 X171.878 Y156.95 E.0782
G1 X170.374 Y156.95 E.05041
G1 X164.274 Y163.05 E.28905
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I.707 J.99 P1  F60000
G1 X170.719 Y151.398 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.31866
G1 X161.21 Y144.602 E.22773
G1 X170.719 Y144.602 E.31866
G1 X170.719 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X171.111 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11827
M204 S5000
G1 X171.037 Y151.79 E.00231
G1 X160.818 Y151.79 E.31721
G1 X160.818 Y144.21 E.23529
G1 X169.037 Y144.21 E.25513
G1 X169.437 Y144.21 E.01242
G1 F11487.801
G1 X169.837 Y144.21 E.01242
G1 F10197.847
G1 X170.237 Y144.21 E.01242
G1 F8984.692
G1 X170.637 Y144.21 E.01242
G1 F7848.337
G1 X171.037 Y144.21 E.01242
G1 F6788.782
G1 X171.111 Y144.21 E.00231
G1 F6600
G1 X171.111 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X171.037 Y151.79 E-.03634
G1 X170.132 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.2 I.376 J-1.158 P1  F60000
G1 X168.415 Y151.233 Z5.2
G1 Z4.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X170.371 Y149.277 E.09268
G1 X170.371 Y145.439 E.12861
G1 X164.76 Y151.05 E.26588
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z5.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 25/60
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
; OBJECT_ID: 15
G1 X181.131 Y165.754 F60000
G1 Z5
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.25621
G1 X189.385 Y168.631 E.08931
G1 X181.131 Y168.631 E.25621
G1 X181.131 Y171.508 E.08931
G1 X189.385 Y171.508 E.25621
G1 X189.385 Y174.385 E.08931
G1 X181.131 Y174.385 E.25621
G1 X181.131 Y177.262 E.08931
G1 X189.385 Y177.262 E.25621
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I1.011 J-.678 P1  F60000
G1 X180.924 Y166.139 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X175 Y166.139 E.1839
G1 X175 Y167.017 E.02722
G1 X180.755 Y167.017 E.17863
G1 X180.755 Y167.894 E.02722
G1 X177.829 Y167.894 E.09079
G1 X177.829 Y168.771 E.02722
G1 X180.755 Y168.771 E.09079
G1 X180.755 Y169.648 E.02722
G1 X177.829 Y169.648 E.09079
G1 X177.829 Y170.525 E.02722
G1 X180.755 Y170.525 E.09079
G1 X180.755 Y171.402 E.02722
G1 X177.829 Y171.402 E.09079
G1 X177.829 Y172.279 E.02722
G1 X180.755 Y172.279 E.09079
G1 X180.755 Y173.156 E.02722
G1 X177.829 Y173.156 E.09079
G1 X177.829 Y174.033 E.02722
G1 X180.755 Y174.033 E.09079
G1 X180.755 Y174.91 E.02722
G1 X177.829 Y174.91 E.09079
G1 X177.829 Y175.787 E.02722
G1 X180.755 Y175.787 E.09079
G1 X180.755 Y176.664 E.02722
G1 X174.83 Y176.664 E.1839
; COOLING_NODE: 0
; WIPE_START
G1 X175.83 Y176.664 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I.588 J-1.066 P1  F60000
G1 X161.21 Y168.602 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X176.493 Y168.602 E.51214
G1 X176.493 Y175.398 E.22773
G1 X161.21 Y175.398 E.51214
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11851
M204 S5000
G1 X171.379 Y168.21 E.32784
G1 X171.779 Y168.21 E.01242
G1 F10730.417
G1 X172.179 Y168.21 E.01242
G1 F9484.997
G1 X172.579 Y168.21 E.01242
G1 F8316.378
G1 X172.979 Y168.21 E.01242
G1 F7224.559
G1 X173.379 Y168.21 E.01242
G1 F6209.539
G1 X173.779 Y168.21 E.01242
G1 F5271.32
G1 X174.179 Y168.21 E.01242
G1 F4409.901
G1 X174.579 Y168.21 E.01242
G1 F3625.281
G1 X174.979 Y168.21 E.01242
G1 F2917.462
G1 X175.379 Y168.21 E.01242
G1 F2286.443
G1 X175.779 Y168.21 E.01242
G1 F1732.224
G1 X176.179 Y168.21 E.01242
G1 F1254.804
G1 X176.579 Y168.21 E.01242
G1 F854.185
G1 X176.885 Y168.21 E.00948
G1 F600
G1 X176.885 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X176.579 Y175.79 E.00948
G1 F1254.804
G1 X176.179 Y175.79 E.01242
G1 F1732.224
G1 X175.779 Y175.79 E.01242
G1 F2286.443
G1 X175.379 Y175.79 E.01242
G1 F2917.462
G1 X174.979 Y175.79 E.01242
G1 F3625.281
G1 X174.579 Y175.79 E.01242
G1 F4409.901
G1 X174.179 Y175.79 E.01242
G1 F5271.32
G1 X173.779 Y175.79 E.01242
G1 F6209.539
G1 X173.379 Y175.79 E.01242
G1 F7224.559
G1 X172.979 Y175.79 E.01242
G1 F8316.378
G1 X172.579 Y175.79 E.01242
G1 F9484.997
G1 X172.179 Y175.79 E.01242
G1 F10730.417
G1 X171.779 Y175.79 E.01242
G1 F11851
G1 X171.379 Y175.79 E.01242
G1 X160.818 Y175.79 E.32784
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.264 E-.38
; WIPE_END
M73 P61 R5
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X174.698 Y175.05 E.12861
G1 X168.598 Y168.95 E.28905
G1 X172.436 Y168.95 E.12861
G1 X175.556 Y172.069 E.14782
M204 S10000
G1 X175.754 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X175.754 Y175.016 E.17712
G1 X176.111 Y175.016 E.01047
G1 X176.111 Y168.984 E.17712
G1 X175.814 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X176.111 Y168.984 E-.11275
G1 X176.111 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I1.084 J-.553 P1  F60000
G1 X172.906 Y163.398 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.39193
G1 X161.21 Y156.602 E.22773
G1 X172.906 Y156.602 E.39193
G1 X172.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X173.139 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11851
M204 S5000
G1 X160.818 Y163.79 E.38245
G1 X160.818 Y156.21 E.23529
G1 X169.139 Y156.21 E.25829
G1 X169.539 Y156.21 E.01242
G1 F10964.179
G1 X169.939 Y156.21 E.01242
G1 F9704.851
G1 X170.339 Y156.21 E.01242
G1 F8522.323
G1 X170.739 Y156.21 E.01242
G1 F7416.595
G1 X171.139 Y156.21 E.01242
G1 F6387.667
G1 X171.539 Y156.21 E.01242
G1 F5435.539
G1 X171.939 Y156.21 E.01242
G1 F4560.211
G1 X172.339 Y156.21 E.01242
G1 F3761.683
G1 X172.739 Y156.21 E.01242
G1 F3039.955
G1 X173.139 Y156.21 E.01242
G1 F2395.027
G1 X173.298 Y156.21 E.00494
G1 F2160
G1 X173.298 Y163.79 E.23529
G1 F2304.912
G1 X173.199 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X172.199 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I1.144 J.416 P1  F60000
G1 X172.492 Y162.984 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X172.492 Y157.076 E.20455
M204 S10000
G1 X172.261 Y157.261 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.95 Y156.95 E.01474
G1 X168.112 Y156.95 E.12861
G1 X172.078 Y160.916 E.18794
G1 X172.078 Y163.05 E.0715
G1 X170.374 Y163.05 E.05711
G1 X164.274 Y156.95 E.28905
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I.953 J.756 P1  F60000
G1 X170.835 Y151.398 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.32253
G1 X161.21 Y144.602 E.22773
G1 X170.835 Y144.602 E.32253
G1 X170.835 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X171.227 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11851
M204 S5000
G1 X171.152 Y151.79 E.00231
G1 X160.818 Y151.79 E.32079
G1 X160.818 Y144.21 E.23529
G1 X169.152 Y144.21 E.25871
G1 X169.552 Y144.21 E.01242
G1 F11487.801
G1 X169.952 Y144.21 E.01242
G1 F10197.847
G1 X170.352 Y144.21 E.01242
G1 F8984.692
G1 X170.752 Y144.21 E.01242
G1 F7848.337
G1 X171.152 Y144.21 E.01242
G1 F6788.782
G1 X171.227 Y144.21 E.00231
G1 F6600
G1 X171.227 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X171.152 Y151.79 E-.03634
G1 X170.248 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.4 I1.21 J.134 P1  F60000
G1 X170.67 Y147.994 Z5.4
G1 Z5
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X167.626 Y144.95 E.14422
G1 X163.788 Y144.95 E.12861
G1 X169.888 Y151.05 E.28905
G1 X166.05 Y151.05 E.12861
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z5.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 26/60
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
; OBJECT_ID: 15
G1 X175 Y165.754 F60000
G1 Z5.2
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X177.5 Y165.754 E.0776
G1 X177.5 Y167.461 E.053
G1 X175 Y167.461 E.0776
G1 X175 Y165.943 E.04715
; WIPE_START
G1 X175 Y166.943 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-1.217 J0 P1  F60000
G1 X175 Y177.074 Z5.6
G1 Z5.2
G1 E.4 F1800
G1 F9000
M204 S8000
G1 X175 Y176.539 E.01662
G1 X177.5 Y176.539 E.0776
G1 X177.5 Y177.262 E.02247
G1 X175 Y177.262 E.0776
; WIPE_START
G1 X176 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-.048 J1.216 P1  F60000
G1 X180.262 Y177.432 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X180.262 Y165.754 E.3625
G1 X179.385 Y165.754 E.02722
G1 X179.385 Y177.263 E.35724
G1 X178.508 Y177.263 E.02722
G1 X178.508 Y165.584 E.3625
; WIPE_START
G1 X178.508 Y166.584 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I.367 J1.16 P1  F60000
G1 X181.131 Y165.754 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.25621
G1 X189.385 Y168.631 E.08931
G1 X181.131 Y168.631 E.25621
G1 X181.131 Y171.508 E.08931
G1 X189.385 Y171.508 E.25621
G1 X189.385 Y174.385 E.08931
G1 X181.131 Y174.385 E.25621
G1 X181.131 Y177.262 E.08931
G1 X189.385 Y177.262 E.25621
; COOLING_NODE: 0
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I.37 J-1.16 P1  F60000
G1 X161.21 Y168.602 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17737
M204 S8000
G1 X176.839 Y168.602 E.52374
G1 X176.839 Y175.398 E.22773
G1 X161.21 Y175.398 E.52374
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11872
M204 S5000
G1 X171.726 Y168.21 E.33859
G1 X172.126 Y168.21 E.01242
G1 F10730.417
G1 X172.526 Y168.21 E.01242
G1 F9484.997
G1 X172.926 Y168.21 E.01242
G1 F8316.378
G1 X173.326 Y168.21 E.01242
G1 F7224.559
G1 X173.726 Y168.21 E.01242
G1 F6209.539
G1 X174.126 Y168.21 E.01242
G1 F5271.32
G1 X174.526 Y168.21 E.01242
G1 F4409.901
G1 X174.926 Y168.21 E.01242
G1 F3625.281
G1 X175.326 Y168.21 E.01242
G1 F2917.462
G1 X175.726 Y168.21 E.01242
G1 F2286.443
G1 X176.126 Y168.21 E.01242
G1 F1732.224
G1 X176.526 Y168.21 E.01242
G1 F1254.804
G1 X176.926 Y168.21 E.01242
G1 F854.185
G1 X177.231 Y168.21 E.00948
G1 F600
G1 X177.231 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X176.926 Y175.79 E.00948
G1 F1254.804
G1 X176.526 Y175.79 E.01242
G1 F1732.224
G1 X176.126 Y175.79 E.01242
G1 F2286.443
G1 X175.726 Y175.79 E.01242
G1 F2917.462
G1 X175.326 Y175.79 E.01242
G1 F3625.281
G1 X174.926 Y175.79 E.01242
G1 F4409.901
G1 X174.526 Y175.79 E.01242
G1 F5271.32
G1 X174.126 Y175.79 E.01242
G1 F6209.539
G1 X173.726 Y175.79 E.01242
G1 F7224.559
G1 X173.326 Y175.79 E.01242
G1 F8316.378
G1 X172.926 Y175.79 E.01242
G1 F9484.997
G1 X172.526 Y175.79 E.01242
G1 F10730.417
G1 X172.126 Y175.79 E.01242
G1 F11872
G1 X171.726 Y175.79 E.01242
G1 X160.818 Y175.79 E.33859
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.265 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I-1.169 J-.34 P1  F60000
G1 X161.375 Y169.787 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17737
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X173.726 Y168.95 E.12861
G1 X167.626 Y175.05 E.28905
G1 X171.464 Y175.05 E.12861
G1 X175.719 Y170.795 E.20162
G1 X175.719 Y174.633 E.12861
G1 X175.119 Y175.233 E.02842
M204 S10000
G1 X176.101 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X176.101 Y175.016 E.17712
G1 X176.457 Y175.016 E.01047
G1 X176.457 Y168.984 E.17712
G1 X176.161 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X176.457 Y168.984 E-.11275
G1 X176.457 Y169.687 E-.26725
; WIPE_END
M73 P62 R5
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I1.074 J-.572 P1  F60000
G1 X173.106 Y163.398 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17737
M204 S8000
G1 X161.21 Y163.398 E.39863
G1 X161.21 Y156.602 E.22773
G1 X173.106 Y156.602 E.39863
G1 X173.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X173.498 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X173.339 Y163.79 E.00494
G1 F6674.092
G1 X172.939 Y163.79 E.01242
G1 F7724.985
G1 X172.539 Y163.79 E.01242
G1 F8852.677
G1 X172.139 Y163.79 E.01242
G1 F10057.169
G1 X171.739 Y163.79 E.01242
G1 F11338.461
G1 X171.339 Y163.79 E.01242
G1 F11872
G1 X170.939 Y163.79 E.01242
G1 X160.818 Y163.79 E.31416
G1 X160.818 Y156.21 E.23529
G1 X169.339 Y156.21 E.2645
G1 X169.739 Y156.21 E.01242
G1 F10964.179
G1 X170.139 Y156.21 E.01242
G1 F9704.851
G1 X170.539 Y156.21 E.01242
G1 F8522.323
G1 X170.939 Y156.21 E.01242
G1 F7416.595
G1 X171.339 Y156.21 E.01242
G1 F6387.667
G1 X171.739 Y156.21 E.01242
G1 F5435.539
G1 X172.139 Y156.21 E.01242
G1 F4560.211
G1 X172.539 Y156.21 E.01242
G1 F3761.683
G1 X172.939 Y156.21 E.01242
G1 F3039.955
G1 X173.339 Y156.21 E.01242
G1 F2395.027
G1 X173.498 Y156.21 E.00494
G1 F2160
G1 X173.498 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X173.339 Y163.79 E-.06458
G1 X172.939 Y163.79 E-.152
G1 X172.539 Y163.79 E-.152
G1 X172.509 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I1.187 J.27 P1  F60000
G1 X172.692 Y162.984 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X172.692 Y157.076 E.20455
M204 S10000
G1 X171.767 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17737
M204 S8000
G1 X172.278 Y162.722 E.02421
G1 X172.278 Y158.884 E.12861
G1 X168.112 Y163.05 E.19742
G1 X164.274 Y163.05 E.12861
G1 X170.374 Y156.95 E.28905
G1 X166.536 Y156.95 E.12861
G1 X161.558 Y161.928 E.2359
G1 X161.558 Y158.09 E.12861
G1 X162.881 Y156.767 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y157.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I.693 J1.001 P1  F60000
G1 X170.95 Y151.398 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F17737
M204 S8000
G1 X161.21 Y151.398 E.3264
G1 X161.21 Y144.602 E.22773
G1 X170.95 Y144.602 E.3264
G1 X170.95 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X171.342 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11872
M204 S5000
G1 X171.268 Y151.79 E.00231
G1 X160.818 Y151.79 E.32438
G1 X160.818 Y144.21 E.23529
G1 X169.268 Y144.21 E.2623
G1 X169.668 Y144.21 E.01242
G1 F11487.801
G1 X170.068 Y144.21 E.01242
G1 F10197.847
G1 X170.468 Y144.21 E.01242
G1 F8984.692
G1 X170.868 Y144.21 E.01242
G1 F7848.337
G1 X171.268 Y144.21 E.01242
G1 F6788.782
G1 X171.342 Y144.21 E.00231
G1 F6600
G1 X171.342 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X171.268 Y151.79 E-.03634
G1 X170.363 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.6 I.335 J-1.17 P1  F60000
G1 X168.415 Y151.233 Z5.6
G1 Z5.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17737
M204 S8000
G1 X170.602 Y149.046 E.10363
G1 X170.602 Y145.208 E.12861
G1 X164.76 Y151.05 E.27683
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z5.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 27/60
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
; OBJECT_ID: 15
G1 X181.131 Y165.754 F60000
G1 Z5.4
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.25621
G1 X189.385 Y168.631 E.08931
G1 X181.131 Y168.631 E.25621
G1 X181.131 Y171.508 E.08931
G1 X189.385 Y171.508 E.25621
G1 X189.385 Y174.385 E.08931
G1 X181.131 Y174.385 E.25621
G1 X181.131 Y177.262 E.08931
G1 X189.385 Y177.262 E.25621
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I.068 J-1.215 P1  F60000
G1 X177.707 Y176.664 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X180.754 Y176.664 E.09458
G1 X180.754 Y175.787 E.02722
G1 X178.522 Y175.787 E.06928
G1 X178.522 Y174.91 E.02722
G1 X180.754 Y174.91 E.06928
G1 X180.754 Y174.033 E.02722
G1 X178.522 Y174.033 E.06928
G1 X178.522 Y173.156 E.02722
G1 X180.754 Y173.156 E.06928
G1 X180.754 Y172.279 E.02722
G1 X178.522 Y172.279 E.06928
G1 X178.522 Y171.402 E.02722
G1 X180.754 Y171.402 E.06928
G1 X180.754 Y170.525 E.02722
G1 X178.522 Y170.525 E.06928
G1 X178.522 Y169.648 E.02722
G1 X180.754 Y169.648 E.06928
G1 X180.754 Y168.771 E.02722
G1 X178.522 Y168.771 E.06928
G1 X178.522 Y167.894 E.02722
G1 X180.754 Y167.894 E.06928
G1 X180.754 Y167.017 E.02722
G1 X177.877 Y167.017 E.08932
G1 X177.877 Y166.139 E.02722
G1 X180.924 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X179.924 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I-.159 J-1.207 P1  F60000
G1 X161.21 Y168.602 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15615
M204 S8000
G1 X177.186 Y168.602 E.53535
G1 X177.186 Y175.398 E.22773
G1 X161.21 Y175.398 E.53535
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11890
M204 S5000
G1 X172.072 Y168.21 E.34935
G1 X172.472 Y168.21 E.01242
G1 F10730.417
G1 X172.872 Y168.21 E.01242
G1 F9484.997
G1 X173.272 Y168.21 E.01242
G1 F8316.378
G1 X173.672 Y168.21 E.01242
G1 F7224.559
G1 X174.072 Y168.21 E.01242
G1 F6209.539
G1 X174.472 Y168.21 E.01242
G1 F5271.32
G1 X174.872 Y168.21 E.01242
G1 F4409.901
G1 X175.272 Y168.21 E.01242
G1 F3625.281
G1 X175.672 Y168.21 E.01242
G1 F2917.462
G1 X176.072 Y168.21 E.01242
G1 F2286.443
G1 X176.472 Y168.21 E.01242
G1 F1732.224
G1 X176.872 Y168.21 E.01242
G1 F1254.804
G1 X177.272 Y168.21 E.01242
G1 F854.185
G1 X177.578 Y168.21 E.00948
G1 F600
G1 X177.578 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X177.272 Y175.79 E.00948
G1 F1254.804
G1 X176.872 Y175.79 E.01242
G1 F1732.224
G1 X176.472 Y175.79 E.01242
G1 F2286.443
G1 X176.072 Y175.79 E.01242
G1 F2917.462
G1 X175.672 Y175.79 E.01242
G1 F3625.281
G1 X175.272 Y175.79 E.01242
G1 F4409.901
G1 X174.872 Y175.79 E.01242
G1 F5271.32
G1 X174.472 Y175.79 E.01242
G1 F6209.539
G1 X174.072 Y175.79 E.01242
G1 F7224.559
G1 X173.672 Y175.79 E.01242
G1 F8316.378
G1 X173.272 Y175.79 E.01242
G1 F9484.997
G1 X172.872 Y175.79 E.01242
G1 F10730.417
G1 X172.472 Y175.79 E.01242
G1 F11890
G1 X172.072 Y175.79 E.01242
G1 X160.818 Y175.79 E.34935
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.265 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15615
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X174.698 Y175.05 E.12861
G1 X168.598 Y168.95 E.28905
G1 X172.436 Y168.95 E.12861
G1 X176.248 Y172.762 E.18065
M204 S10000
G1 X176.447 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X176.447 Y175.016 E.17712
G1 X176.804 Y175.016 E.01047
G1 X176.804 Y168.984 E.17712
G1 X176.507 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X176.804 Y168.984 E-.11275
G1 X176.804 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I1.064 J-.592 P1  F60000
G1 X173.306 Y163.398 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15615
M204 S8000
G1 X161.21 Y163.398 E.40534
G1 X161.21 Y156.602 E.22773
G1 X173.306 Y156.602 E.40534
G1 X173.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X173.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11890
M204 S5000
G1 X160.818 Y163.79 E.39487
G1 X160.818 Y156.21 E.23529
G1 X169.539 Y156.21 E.27071
G1 X169.939 Y156.21 E.01242
G1 F10964.179
G1 X170.339 Y156.21 E.01242
G1 F9704.851
G1 X170.739 Y156.21 E.01242
G1 F8522.323
G1 X171.139 Y156.21 E.01242
G1 F7416.595
G1 X171.539 Y156.21 E.01242
G1 F6387.667
G1 X171.939 Y156.21 E.01242
G1 F5435.539
G1 X172.339 Y156.21 E.01242
G1 F4560.211
G1 X172.739 Y156.21 E.01242
G1 F3761.683
G1 X173.139 Y156.21 E.01242
G1 F3039.955
G1 X173.539 Y156.21 E.01242
G1 F2395.027
G1 X173.698 Y156.21 E.00494
G1 F2160
G1 X173.698 Y163.79 E.23529
G1 F2304.912
G1 X173.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X172.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I1.144 J.416 P1  F60000
G1 X172.892 Y162.984 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X172.892 Y157.076 E.20455
M204 S10000
G1 X172.661 Y157.661 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15615
M204 S8000
G1 X171.95 Y156.95 E.03369
M73 P63 R5
G1 X168.112 Y156.95 E.12861
G1 X172.478 Y161.316 E.2069
G1 X172.478 Y163.05 E.05809
G1 X170.374 Y163.05 E.07052
G1 X164.274 Y156.95 E.28905
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I.944 J.768 P1  F60000
G1 X171.066 Y151.398 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F15615
M204 S8000
G1 X161.21 Y151.398 E.33027
G1 X161.21 Y144.602 E.22773
G1 X171.066 Y144.602 E.33027
G1 X171.066 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X171.458 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11890
M204 S5000
G1 X171.383 Y151.79 E.00231
G1 X160.818 Y151.79 E.32796
G1 X160.818 Y144.21 E.23529
G1 X169.383 Y144.21 E.26588
G1 X169.783 Y144.21 E.01242
G1 F11487.801
G1 X170.183 Y144.21 E.01242
G1 F10197.847
G1 X170.583 Y144.21 E.01242
G1 F8984.692
G1 X170.983 Y144.21 E.01242
G1 F7848.337
G1 X171.383 Y144.21 E.01242
G1 F6788.782
G1 X171.458 Y144.21 E.00231
G1 F6600
G1 X171.458 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X171.383 Y151.79 E-.03634
G1 X170.479 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z5.8 I1.209 J.143 P1  F60000
G1 X170.901 Y148.225 Z5.8
G1 Z5.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15615
M204 S8000
G1 X167.626 Y144.95 E.15517
G1 X163.788 Y144.95 E.12861
G1 X169.888 Y151.05 E.28905
G1 X166.05 Y151.05 E.12861
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z5.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 28/60
; update layer progress
M73 L28
M991 S0 P27 ;notify layer change
; OBJECT_ID: 15
G1 X178.508 Y165.584 F60000
G1 Z5.6
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X178.508 Y167.612 E.06293
G1 X178.641 Y167.612 E.00413
G1 X178.869 Y167.839 E.00999
G1 X178.869 Y176.161 E.25831
G1 X178.641 Y176.388 E.00999
G1 X178.508 Y176.388 E.00413
G1 X178.508 Y177.263 E.02713
G1 X179.385 Y177.263 E.02722
G1 X179.385 Y165.754 E.35724
G1 X180.262 Y165.754 E.02722
G1 X180.262 Y177.432 E.3625
; WIPE_START
G1 X180.262 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-.11 J1.212 P1  F60000
G1 X189.385 Y177.262 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X181.131 Y177.262 E.25621
G1 X181.131 Y174.385 E.08931
G1 X189.385 Y174.385 E.25621
G1 X189.385 Y171.508 E.08931
G1 X181.131 Y171.508 E.25621
G1 X181.131 Y168.631 E.08931
G1 X189.385 Y168.631 E.25621
G1 X189.385 Y165.754 E.08931
G1 X181.131 Y165.754 E.25621
; COOLING_NODE: 0
; WIPE_START
G1 X182.131 Y165.754 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-.164 J-1.206 P1  F60000
G1 X161.21 Y168.602 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15326
M204 S8000
G1 X177.532 Y168.602 E.54696
G1 X177.532 Y175.398 E.22773
G1 X161.21 Y175.398 E.54696
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11906
M204 S5000
G1 X172.419 Y168.21 E.3601
G1 X172.819 Y168.21 E.01242
G1 F10730.417
G1 X173.219 Y168.21 E.01242
G1 F9484.997
G1 X173.619 Y168.21 E.01242
G1 F8316.378
G1 X174.019 Y168.21 E.01242
G1 F7224.559
G1 X174.419 Y168.21 E.01242
G1 F6209.539
G1 X174.819 Y168.21 E.01242
G1 F5271.32
G1 X175.219 Y168.21 E.01242
G1 F4409.901
G1 X175.619 Y168.21 E.01242
G1 F3625.281
G1 X176.019 Y168.21 E.01242
G1 F2917.462
G1 X176.419 Y168.21 E.01242
G1 F2286.443
G1 X176.819 Y168.21 E.01242
G1 F1732.224
G1 X177.219 Y168.21 E.01242
G1 F1254.804
G1 X177.619 Y168.21 E.01242
G1 F854.185
G1 X177.924 Y168.21 E.00948
G1 F600
G1 X177.924 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X177.619 Y175.79 E.00948
G1 F1254.804
G1 X177.219 Y175.79 E.01242
G1 F1732.224
G1 X176.819 Y175.79 E.01242
G1 F2286.443
G1 X176.419 Y175.79 E.01242
G1 F2917.462
G1 X176.019 Y175.79 E.01242
G1 F3625.281
G1 X175.619 Y175.79 E.01242
G1 F4409.901
G1 X175.219 Y175.79 E.01242
G1 F5271.32
G1 X174.819 Y175.79 E.01242
G1 F6209.539
G1 X174.419 Y175.79 E.01242
G1 F7224.559
G1 X174.019 Y175.79 E.01242
G1 F8316.378
G1 X173.619 Y175.79 E.01242
G1 F9484.997
G1 X173.219 Y175.79 E.01242
G1 F10730.417
G1 X172.819 Y175.79 E.01242
G1 F11906
G1 X172.419 Y175.79 E.01242
G1 X160.818 Y175.79 E.3601
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.265 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I-1.169 J-.34 P1  F60000
G1 X161.375 Y169.787 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15326
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X173.726 Y168.95 E.12861
G1 X167.626 Y175.05 E.28905
G1 X171.464 Y175.05 E.12861
G1 X176.412 Y170.102 E.23446
G1 X176.412 Y173.94 E.12861
G1 X175.119 Y175.233 E.06125
M204 S10000
G1 X176.793 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X176.793 Y175.016 E.17712
G1 X177.15 Y175.016 E.01047
G1 X177.15 Y168.984 E.17712
G1 X176.853 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X177.15 Y168.984 E-.11275
G1 X177.15 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I1.053 J-.61 P1  F60000
G1 X173.506 Y163.398 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15326
M204 S8000
G1 X161.21 Y163.398 E.41204
G1 X161.21 Y156.602 E.22773
G1 X173.506 Y156.602 E.41204
G1 X173.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X173.898 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X173.739 Y163.79 E.00494
G1 F6674.092
G1 X173.339 Y163.79 E.01242
G1 F7724.985
G1 X172.939 Y163.79 E.01242
G1 F8852.677
G1 X172.539 Y163.79 E.01242
G1 F10057.169
G1 X172.139 Y163.79 E.01242
G1 F11338.461
G1 X171.739 Y163.79 E.01242
G1 F11906
G1 X171.339 Y163.79 E.01242
G1 X160.818 Y163.79 E.32658
G1 X160.818 Y156.21 E.23529
G1 X169.739 Y156.21 E.27692
G1 X170.139 Y156.21 E.01242
G1 F10964.179
G1 X170.539 Y156.21 E.01242
G1 F9704.851
G1 X170.939 Y156.21 E.01242
G1 F8522.323
G1 X171.339 Y156.21 E.01242
G1 F7416.595
G1 X171.739 Y156.21 E.01242
G1 F6387.667
G1 X172.139 Y156.21 E.01242
G1 F5435.539
G1 X172.539 Y156.21 E.01242
G1 F4560.211
G1 X172.939 Y156.21 E.01242
G1 F3761.683
G1 X173.339 Y156.21 E.01242
G1 F3039.955
G1 X173.739 Y156.21 E.01242
G1 F2395.027
G1 X173.898 Y156.21 E.00494
G1 F2160
G1 X173.898 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X173.739 Y163.79 E-.06458
G1 X173.339 Y163.79 E-.152
G1 X172.939 Y163.79 E-.152
G1 X172.909 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I1.187 J.27 P1  F60000
G1 X173.092 Y162.984 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X173.092 Y157.076 E.20455
M204 S10000
G1 X171.767 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15326
M204 S8000
G1 X172.678 Y162.322 E.04317
G1 X172.678 Y158.484 E.12861
G1 X168.112 Y163.05 E.21637
G1 X164.274 Y163.05 E.12861
G1 X170.374 Y156.95 E.28905
G1 X166.536 Y156.95 E.12861
G1 X161.558 Y161.928 E.2359
G1 X161.558 Y158.09 E.12861
G1 X162.881 Y156.767 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y157.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I.681 J1.009 P1  F60000
G1 X171.181 Y151.398 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F15326
M204 S8000
G1 X161.21 Y151.398 E.33414
G1 X161.21 Y144.602 E.22773
G1 X171.181 Y144.602 E.33414
G1 X171.181 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X171.573 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11906
M204 S5000
G1 X171.499 Y151.79 E.00231
G1 X160.818 Y151.79 E.33155
G1 X160.818 Y144.21 E.23529
G1 X169.499 Y144.21 E.26946
G1 X169.899 Y144.21 E.01242
G1 F11487.801
G1 X170.299 Y144.21 E.01242
G1 F10197.847
G1 X170.699 Y144.21 E.01242
G1 F8984.692
G1 X171.099 Y144.21 E.01242
G1 F7848.337
G1 X171.499 Y144.21 E.01242
G1 F6788.782
G1 X171.573 Y144.21 E.00231
G1 F6600
G1 X171.573 Y151.73 E.23343
; WIPE_START
M204 S8000
G1 X171.499 Y151.79 E-.03634
G1 X170.594 Y151.79 E-.34366
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6 I.301 J-1.179 P1  F60000
G1 X168.415 Y151.233 Z6
G1 Z5.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P64 R5
G1 F15326
M204 S8000
G1 X170.833 Y148.815 E.11457
G1 X170.833 Y144.977 E.12861
G1 X164.76 Y151.05 E.28777
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 29/60
; update layer progress
M73 L29
M991 S0 P28 ;notify layer change
; OBJECT_ID: 15
G1 X181.131 Y165.754 F60000
G1 Z5.8
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.25621
G1 X189.385 Y168.631 E.08931
G1 X181.131 Y168.631 E.25621
G1 X181.131 Y171.508 E.08931
G1 X189.385 Y171.508 E.25621
G1 X189.385 Y174.385 E.08931
G1 X181.131 Y174.385 E.25621
G1 X181.131 Y177.262 E.08931
G1 X189.385 Y177.262 E.25621
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I.068 J-1.215 P1  F60000
G1 X177.707 Y176.664 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X180.754 Y176.664 E.09458
G1 X180.754 Y175.787 E.02722
G1 X179.215 Y175.787 E.04777
G1 X179.215 Y174.91 E.02722
G1 X180.754 Y174.91 E.04777
G1 X180.754 Y174.033 E.02722
G1 X179.215 Y174.033 E.04777
G1 X179.215 Y173.156 E.02722
G1 X180.754 Y173.156 E.04777
G1 X180.754 Y172.279 E.02722
G1 X179.215 Y172.279 E.04777
G1 X179.215 Y171.402 E.02722
G1 X180.754 Y171.402 E.04777
G1 X180.754 Y170.525 E.02722
G1 X179.215 Y170.525 E.04777
G1 X179.215 Y169.648 E.02722
G1 X180.754 Y169.648 E.04777
G1 X180.754 Y168.771 E.02722
G1 X179.215 Y168.771 E.04777
G1 X179.215 Y167.894 E.02722
G1 X180.754 Y167.894 E.04777
G1 X180.754 Y167.017 E.02722
G1 X177.877 Y167.017 E.08932
G1 X177.877 Y166.139 E.02722
G1 X180.924 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X179.924 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I-.159 J-1.207 P1  F60000
G1 X161.21 Y168.602 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15029
M204 S8000
G1 X177.878 Y168.602 E.55857
G1 X177.878 Y175.398 E.22773
G1 X161.21 Y175.398 E.55857
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11920
M204 S5000
G1 X172.765 Y168.21 E.37085
G1 X173.165 Y168.21 E.01242
G1 F10730.417
G1 X173.565 Y168.21 E.01242
G1 F9484.997
G1 X173.965 Y168.21 E.01242
G1 F8316.378
G1 X174.365 Y168.21 E.01242
G1 F7224.559
G1 X174.765 Y168.21 E.01242
G1 F6209.539
G1 X175.165 Y168.21 E.01242
G1 F5271.32
G1 X175.565 Y168.21 E.01242
G1 F4409.901
G1 X175.965 Y168.21 E.01242
G1 F3625.281
G1 X176.365 Y168.21 E.01242
G1 F2917.462
G1 X176.765 Y168.21 E.01242
G1 F2286.443
G1 X177.165 Y168.21 E.01242
G1 F1732.224
G1 X177.565 Y168.21 E.01242
G1 F1254.804
G1 X177.965 Y168.21 E.01242
G1 F854.185
G1 X178.27 Y168.21 E.00948
G1 F600
G1 X178.27 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X177.965 Y175.79 E.00948
G1 F1254.804
G1 X177.565 Y175.79 E.01242
G1 F1732.224
G1 X177.165 Y175.79 E.01242
G1 F2286.443
G1 X176.765 Y175.79 E.01242
G1 F2917.462
G1 X176.365 Y175.79 E.01242
G1 F3625.281
G1 X175.965 Y175.79 E.01242
G1 F4409.901
G1 X175.565 Y175.79 E.01242
G1 F5271.32
G1 X175.165 Y175.79 E.01242
G1 F6209.539
G1 X174.765 Y175.79 E.01242
G1 F7224.559
G1 X174.365 Y175.79 E.01242
G1 F8316.378
G1 X173.965 Y175.79 E.01242
G1 F9484.997
G1 X173.565 Y175.79 E.01242
G1 F10730.417
G1 X173.165 Y175.79 E.01242
G1 F11920
G1 X172.765 Y175.79 E.01242
G1 X160.818 Y175.79 E.37085
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.265 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15029
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X170.86 Y175.05 E.12861
G1 X164.76 Y168.95 E.28905
G1 X168.598 Y168.95 E.12861
G1 X174.698 Y175.05 E.28905
G1 X176.758 Y175.05 E.06904
G1 X176.758 Y173.272 E.05957
G1 X172.436 Y168.95 E.2048
G1 X176.274 Y168.95 E.12861
G1 X176.941 Y169.617 E.0316
M204 S10000
G1 X177.14 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X177.14 Y175.016 E.17712
G1 X177.496 Y175.016 E.01047
G1 X177.496 Y168.984 E.17712
G1 X177.2 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X177.496 Y168.984 E-.11275
G1 X177.496 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I1.042 J-.628 P1  F60000
G1 X173.706 Y163.398 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15029
M204 S8000
G1 X161.21 Y163.398 E.41874
G1 X161.21 Y156.602 E.22773
G1 X173.706 Y156.602 E.41874
G1 X173.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X173.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11920
M204 S5000
G1 X160.818 Y163.79 E.40729
G1 X160.818 Y156.21 E.23529
G1 X169.939 Y156.21 E.28312
G1 X170.339 Y156.21 E.01242
G1 F10964.179
G1 X170.739 Y156.21 E.01242
G1 F9704.851
G1 X171.139 Y156.21 E.01242
G1 F8522.323
G1 X171.539 Y156.21 E.01242
G1 F7416.595
G1 X171.939 Y156.21 E.01242
G1 F6387.667
G1 X172.339 Y156.21 E.01242
G1 F5435.539
G1 X172.739 Y156.21 E.01242
G1 F4560.211
G1 X173.139 Y156.21 E.01242
G1 F3761.683
G1 X173.539 Y156.21 E.01242
G1 F3039.955
G1 X173.939 Y156.21 E.01242
G1 F2395.027
G1 X174.098 Y156.21 E.00494
G1 F2160
G1 X174.098 Y163.79 E.23529
G1 F2304.912
G1 X173.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X172.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I1.144 J.416 P1  F60000
G1 X173.292 Y162.984 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X173.292 Y157.076 E.20455
M204 S10000
G1 X173.061 Y158.061 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15029
M204 S8000
G1 X171.95 Y156.95 E.05265
G1 X168.112 Y156.95 E.12861
G1 X172.878 Y161.716 E.22585
G1 X172.878 Y163.05 E.04469
G1 X170.374 Y163.05 E.08392
G1 X164.274 Y156.95 E.28905
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I.934 J.78 P1  F60000
G1 X171.297 Y151.398 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F15029
M204 S8000
G1 X161.21 Y151.398 E.33801
G1 X161.21 Y144.602 E.22773
G1 X171.297 Y144.602 E.33801
G1 X171.297 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X171.614 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11920
M204 S5000
G1 X160.818 Y151.79 E.33513
G1 X160.818 Y144.21 E.23529
G1 X169.614 Y144.21 E.27305
G1 X170.014 Y144.21 E.01242
M73 P64 R4
G1 F11487.801
G1 X170.414 Y144.21 E.01242
G1 F10197.847
G1 X170.814 Y144.21 E.01242
G1 F8984.692
G1 X171.214 Y144.21 E.01242
G1 F7848.337
G1 X171.614 Y144.21 E.01242
G1 F6788.782
G1 X171.689 Y144.21 E.00231
G1 F6600
G1 X171.689 Y151.79 E.23529
G1 F6636.473
G1 X171.674 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X170.674 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.2 I1.206 J.165 P1  F60000
G1 X171.131 Y148.456 Z6.2
G1 Z5.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15029
M204 S8000
G1 X167.626 Y144.95 E.16611
G1 X163.788 Y144.95 E.12861
G1 X169.888 Y151.05 E.28905
G1 X166.05 Y151.05 E.12861
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z6.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 30/60
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
; OBJECT_ID: 15
G1 X178.508 Y165.584 F60000
G1 Z6
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X178.508 Y167.462 E.05827
G1 X179.05 Y167.462 E.01681
G1 X179.2 Y167.612 E.00658
G3 X179.385 Y167.663 I.067 J.118 E.00664
G1 X179.385 Y165.754 E.05925
G1 X180.262 Y165.754 E.02722
G1 X180.262 Y177.432 E.3625
M204 S10000
G1 X179.385 Y177.432 F60000
G1 F4800
M204 S8000
G1 X179.385 Y176.337 E.03399
G3 X179.2 Y176.388 I-.118 J-.067 E.00664
G1 X179.05 Y176.538 E.00658
G1 X178.508 Y176.538 E.01681
G1 X178.508 Y177.432 E.02775
; WIPE_START
G1 X178.508 Y176.538 E-.33966
G1 X178.614 Y176.538 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-.082 J1.214 P1  F60000
G1 X189.385 Y177.262 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X181.131 Y177.262 E.25621
M73 P65 R4
G1 X181.131 Y174.385 E.08931
G1 X189.385 Y174.385 E.25621
G1 X189.385 Y171.508 E.08931
G1 X181.131 Y171.508 E.25621
G1 X181.131 Y168.631 E.08931
G1 X189.385 Y168.631 E.25621
G1 X189.385 Y165.754 E.08931
G1 X181.131 Y165.754 E.25621
; COOLING_NODE: 0
; WIPE_START
G1 X182.131 Y165.754 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-.164 J-1.206 P1  F60000
G1 X161.21 Y168.602 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13217
M204 S8000
G1 X178.225 Y168.602 E.57018
G1 X178.225 Y175.398 E.22773
G1 X161.21 Y175.398 E.57018
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11932
M204 S5000
G1 X173.111 Y168.21 E.38161
G1 X173.511 Y168.21 E.01242
G1 F10730.417
G1 X173.911 Y168.21 E.01242
G1 F9484.997
G1 X174.311 Y168.21 E.01242
G1 F8316.378
G1 X174.711 Y168.21 E.01242
G1 F7224.559
G1 X175.111 Y168.21 E.01242
G1 F6209.539
G1 X175.511 Y168.21 E.01242
G1 F5271.32
G1 X175.911 Y168.21 E.01242
G1 F4409.901
G1 X176.311 Y168.21 E.01242
G1 F3625.281
G1 X176.711 Y168.21 E.01242
G1 F2917.462
G1 X177.111 Y168.21 E.01242
G1 F2286.443
G1 X177.511 Y168.21 E.01242
G1 F1732.224
G1 X177.911 Y168.21 E.01242
G1 F1254.804
G1 X178.311 Y168.21 E.01242
G1 F854.185
G1 X178.617 Y168.21 E.00948
G1 F600
G1 X178.617 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X178.311 Y175.79 E.00948
G1 F1254.804
G1 X177.911 Y175.79 E.01242
G1 F1732.224
G1 X177.511 Y175.79 E.01242
G1 F2286.443
G1 X177.111 Y175.79 E.01242
G1 F2917.462
G1 X176.711 Y175.79 E.01242
G1 F3625.281
G1 X176.311 Y175.79 E.01242
G1 F4409.901
G1 X175.911 Y175.79 E.01242
G1 F5271.32
G1 X175.511 Y175.79 E.01242
G1 F6209.539
G1 X175.111 Y175.79 E.01242
G1 F7224.559
G1 X174.711 Y175.79 E.01242
G1 F8316.378
G1 X174.311 Y175.79 E.01242
G1 F9484.997
G1 X173.911 Y175.79 E.01242
G1 F10730.417
G1 X173.511 Y175.79 E.01242
G1 F11932
G1 X173.111 Y175.79 E.01242
G1 X160.818 Y175.79 E.38161
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.265 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I-1.169 J-.34 P1  F60000
G1 X161.375 Y169.787 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13217
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X173.726 Y168.95 E.12861
G1 X167.626 Y175.05 E.28905
G1 X171.464 Y175.05 E.12861
G1 X177.104 Y169.41 E.26729
G1 X177.104 Y173.248 E.12861
G1 X175.119 Y175.233 E.09409
M204 S10000
G1 X177.486 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F13217
M204 S8000
G1 X177.486 Y175.016 E.17712
G1 X177.843 Y175.016 E.01047
G1 X177.843 Y168.984 E.17712
G1 X177.546 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X177.843 Y168.984 E-.11275
G1 X177.843 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I1.032 J-.646 P1  F60000
G1 X173.906 Y163.398 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13217
M204 S8000
G1 X161.21 Y163.398 E.42544
G1 X161.21 Y156.602 E.22773
G1 X173.906 Y156.602 E.42544
G1 X173.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X174.298 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X174.139 Y163.79 E.00494
G1 F6674.092
G1 X173.739 Y163.79 E.01242
G1 F7724.985
G1 X173.339 Y163.79 E.01242
G1 F8852.677
G1 X172.939 Y163.79 E.01242
G1 F10057.169
G1 X172.539 Y163.79 E.01242
G1 F11338.461
G1 X172.139 Y163.79 E.01242
G1 F11932
G1 X171.739 Y163.79 E.01242
G1 X160.818 Y163.79 E.339
G1 X160.818 Y156.21 E.23529
G1 X170.139 Y156.21 E.28933
G1 X170.539 Y156.21 E.01242
G1 F10964.179
G1 X170.939 Y156.21 E.01242
G1 F9704.851
G1 X171.339 Y156.21 E.01242
G1 F8522.323
G1 X171.739 Y156.21 E.01242
G1 F7416.595
G1 X172.139 Y156.21 E.01242
G1 F6387.667
G1 X172.539 Y156.21 E.01242
G1 F5435.539
G1 X172.939 Y156.21 E.01242
G1 F4560.211
G1 X173.339 Y156.21 E.01242
G1 F3761.683
G1 X173.739 Y156.21 E.01242
G1 F3039.955
G1 X174.139 Y156.21 E.01242
G1 F2395.027
G1 X174.298 Y156.21 E.00494
G1 F2160
G1 X174.298 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X174.139 Y163.79 E-.06458
G1 X173.739 Y163.79 E-.152
G1 X173.339 Y163.79 E-.152
G1 X173.309 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I1.187 J.27 P1  F60000
G1 X173.492 Y162.984 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F13217
M204 S8000
G1 X173.492 Y157.076 E.20455
M204 S10000
G1 X171.767 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13217
M204 S8000
G1 X173.078 Y161.922 E.06213
G1 X173.078 Y158.084 E.12861
G1 X168.112 Y163.05 E.23533
G1 X164.274 Y163.05 E.12861
G1 X170.374 Y156.95 E.28905
G1 X166.536 Y156.95 E.12861
G1 X161.558 Y161.928 E.2359
G1 X161.558 Y158.09 E.12861
G1 X162.881 Y156.767 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y157.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I.669 J1.017 P1  F60000
G1 X171.412 Y151.398 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F13217
M204 S8000
G1 X161.21 Y151.398 E.34188
G1 X161.21 Y144.602 E.22773
G1 X171.412 Y144.602 E.34188
G1 X171.412 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X171.73 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11932
M204 S5000
G1 X160.818 Y151.79 E.33871
G1 X160.818 Y144.21 E.23529
G1 X169.73 Y144.21 E.27663
G1 X170.13 Y144.21 E.01242
G1 F11487.801
G1 X170.53 Y144.21 E.01242
G1 F10197.847
G1 X170.93 Y144.21 E.01242
G1 F8984.692
G1 X171.33 Y144.21 E.01242
G1 F7848.337
G1 X171.73 Y144.21 E.01242
G1 F6788.782
G1 X171.804 Y144.21 E.00231
G1 F6600
G1 X171.804 Y151.79 E.23529
G1 F6636.473
G1 X171.79 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X170.79 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.4 I.278 J-1.185 P1  F60000
G1 X168.415 Y151.233 Z6.4
G1 Z6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13217
M204 S8000
G1 X171.064 Y148.584 E.12551
G1 X171.064 Y144.95 E.12178
G1 X170.86 Y144.95 E.00683
G1 X164.76 Y151.05 E.28905
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z6.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 31/60
; update layer progress
M73 L31
M991 S0 P30 ;notify layer change
; OBJECT_ID: 15
G1 X181.131 Y165.754 F60000
G1 Z6.2
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.25621
G1 X189.385 Y168.631 E.08931
G1 X181.131 Y168.631 E.25621
G1 X181.131 Y171.508 E.08931
G1 X189.385 Y171.508 E.25621
G1 X189.385 Y174.385 E.08931
G1 X181.131 Y174.385 E.25621
G1 X181.131 Y177.262 E.08931
G1 X189.385 Y177.262 E.25621
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I.068 J-1.215 P1  F60000
G1 X177.707 Y176.664 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X180.754 Y176.664 E.09458
G1 X180.754 Y175.787 E.02722
G1 X179.908 Y175.787 E.02627
G1 X179.908 Y174.91 E.02722
G1 X180.754 Y174.91 E.02627
G1 X180.754 Y174.033 E.02722
G1 X179.908 Y174.033 E.02627
G1 X179.908 Y173.156 E.02722
G1 X180.754 Y173.156 E.02627
G1 X180.754 Y172.279 E.02722
G1 X179.908 Y172.279 E.02627
G1 X179.908 Y171.402 E.02722
G1 X180.754 Y171.402 E.02627
G1 X180.754 Y170.525 E.02722
G1 X179.908 Y170.525 E.02627
G1 X179.908 Y169.648 E.02722
G1 X180.754 Y169.648 E.02627
G1 X180.754 Y168.771 E.02722
G1 X179.908 Y168.771 E.02627
G1 X179.908 Y167.894 E.02722
G1 X180.754 Y167.894 E.02627
G1 X180.754 Y167.017 E.02722
G1 X177.877 Y167.017 E.08932
G1 X177.877 Y166.139 E.02722
G1 X180.924 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X179.924 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I-.159 J-1.207 P1  F60000
G1 X161.21 Y168.602 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14465
M204 S8000
G1 X178.571 Y168.602 E.58179
G1 X178.571 Y175.398 E.22773
G1 X161.21 Y175.398 E.58179
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11943
M204 S5000
G1 X173.458 Y168.21 E.39236
G1 X173.858 Y168.21 E.01242
G1 F10730.417
G1 X174.258 Y168.21 E.01242
G1 F9484.997
G1 X174.658 Y168.21 E.01242
G1 F8316.378
G1 X175.058 Y168.21 E.01242
G1 F7224.559
G1 X175.458 Y168.21 E.01242
G1 F6209.539
G1 X175.858 Y168.21 E.01242
G1 F5271.32
G1 X176.258 Y168.21 E.01242
G1 F4409.901
M73 P66 R4
G1 X176.658 Y168.21 E.01242
G1 F3625.281
G1 X177.058 Y168.21 E.01242
G1 F2917.462
G1 X177.458 Y168.21 E.01242
G1 F2286.443
G1 X177.858 Y168.21 E.01242
G1 F1732.224
G1 X178.258 Y168.21 E.01242
G1 F1254.804
G1 X178.658 Y168.21 E.01242
G1 F854.185
G1 X178.963 Y168.21 E.00948
G1 F600
G1 X178.963 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X178.658 Y175.79 E.00948
G1 F1254.804
G1 X178.258 Y175.79 E.01242
G1 F1732.224
G1 X177.858 Y175.79 E.01242
G1 F2286.443
G1 X177.458 Y175.79 E.01242
G1 F2917.462
G1 X177.058 Y175.79 E.01242
G1 F3625.281
G1 X176.658 Y175.79 E.01242
G1 F4409.901
G1 X176.258 Y175.79 E.01242
G1 F5271.32
G1 X175.858 Y175.79 E.01242
G1 F6209.539
G1 X175.458 Y175.79 E.01242
G1 F7224.559
G1 X175.058 Y175.79 E.01242
G1 F8316.378
G1 X174.658 Y175.79 E.01242
G1 F9484.997
G1 X174.258 Y175.79 E.01242
G1 F10730.417
G1 X173.858 Y175.79 E.01242
G1 F11943
G1 X173.458 Y175.79 E.01242
G1 X160.818 Y175.79 E.39236
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.265 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14465
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X170.86 Y175.05 E.12861
G1 X164.76 Y168.95 E.28905
G1 X168.598 Y168.95 E.12861
G1 X174.698 Y175.05 E.28905
G1 X177.451 Y175.05 E.09225
G1 X177.451 Y173.965 E.03636
G1 X172.436 Y168.95 E.23763
G1 X176.274 Y168.95 E.12861
G1 X177.634 Y170.31 E.06443
M204 S10000
G1 X177.833 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F14465
M204 S8000
G1 X177.833 Y175.016 E.17712
G1 X178.189 Y175.016 E.01047
G1 X178.189 Y168.984 E.17712
G1 X177.893 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X178.189 Y168.984 E-.11275
G1 X178.189 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I1.021 J-.663 P1  F60000
G1 X174.106 Y163.398 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14465
M204 S8000
G1 X161.21 Y163.398 E.43214
G1 X161.21 Y156.602 E.22773
G1 X174.106 Y156.602 E.43214
G1 X174.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X174.498 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X174.339 Y163.79 E.00494
G1 F6674.092
G1 X173.939 Y163.79 E.01242
G1 F7724.985
G1 X173.539 Y163.79 E.01242
G1 F8852.677
G1 X173.139 Y163.79 E.01242
G1 F10057.169
G1 X172.739 Y163.79 E.01242
G1 F11338.461
G1 X172.339 Y163.79 E.01242
G1 F11943
G1 X171.939 Y163.79 E.01242
G1 X160.818 Y163.79 E.3452
G1 X160.818 Y156.21 E.23529
G1 X170.339 Y156.21 E.29554
G1 X170.739 Y156.21 E.01242
G1 F10964.179
G1 X171.139 Y156.21 E.01242
G1 F9704.851
G1 X171.539 Y156.21 E.01242
G1 F8522.323
G1 X171.939 Y156.21 E.01242
G1 F7416.595
G1 X172.339 Y156.21 E.01242
G1 F6387.667
G1 X172.739 Y156.21 E.01242
G1 F5435.539
G1 X173.139 Y156.21 E.01242
G1 F4560.211
G1 X173.539 Y156.21 E.01242
G1 F3761.683
G1 X173.939 Y156.21 E.01242
G1 F3039.955
G1 X174.339 Y156.21 E.01242
G1 F2395.027
G1 X174.498 Y156.21 E.00494
G1 F2160
G1 X174.498 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X174.339 Y163.79 E-.06458
G1 X173.939 Y163.79 E-.152
G1 X173.539 Y163.79 E-.152
G1 X173.509 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I1.187 J.27 P1  F60000
G1 X173.692 Y162.984 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F14465
M204 S8000
G1 X173.692 Y157.076 E.20455
M204 S10000
G1 X173.461 Y158.461 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14465
M204 S8000
G1 X171.95 Y156.95 E.0716
G1 X168.112 Y156.95 E.12861
G1 X173.278 Y162.116 E.24481
G1 X173.278 Y163.05 E.03129
G1 X170.374 Y163.05 E.09733
G1 X164.274 Y156.95 E.28905
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I.925 J.791 P1  F60000
G1 X171.527 Y151.398 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F14465
M204 S8000
G1 X161.21 Y151.398 E.34575
G1 X161.21 Y144.602 E.22773
G1 X171.527 Y144.602 E.34575
G1 X171.527 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X171.845 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11943
M204 S5000
G1 X160.818 Y151.79 E.3423
G1 X160.818 Y144.21 E.23529
G1 X169.845 Y144.21 E.28022
G1 X170.245 Y144.21 E.01242
G1 F11487.801
G1 X170.645 Y144.21 E.01242
G1 F10197.847
G1 X171.045 Y144.21 E.01242
G1 F8984.692
G1 X171.445 Y144.21 E.01242
G1 F7848.337
G1 X171.845 Y144.21 E.01242
G1 F6788.782
G1 X171.92 Y144.21 E.00231
G1 F6600
G1 X171.92 Y151.79 E.23529
G1 F6636.473
G1 X171.905 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X170.905 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.6 I1.204 J.177 P1  F60000
G1 X171.362 Y148.686 Z6.6
G1 Z6.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14465
M204 S8000
G1 X167.626 Y144.95 E.17706
G1 X163.788 Y144.95 E.12861
G1 X169.888 Y151.05 E.28905
G1 X166.05 Y151.05 E.12861
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 F18423.913
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z6.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 32/60
; update layer progress
M73 L32
M991 S0 P31 ;notify layer change
; OBJECT_ID: 15
G1 X178.508 Y165.584 F60000
G1 Z6.4
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X178.508 Y167.462 E.05827
G1 X179.385 Y167.462 E.02722
G1 X179.385 Y165.754 E.053
G1 X180.262 Y165.754 E.02722
G1 X180.262 Y177.432 E.3625
M204 S10000
G1 X179.385 Y177.432 F60000
G1 F4800
M204 S8000
G1 X179.385 Y176.538 E.02775
G1 X178.508 Y176.538 E.02722
G1 X178.508 Y177.432 E.02775
M204 S10000
G1 X181.139 Y177.263 F60000
; FEATURE: Support transition
G1 F3000
M204 S8000
G1 X181.139 Y165.754 E.35724
G1 X182.017 Y165.754 E.02722
G1 X182.017 Y177.263 E.35724
G1 X182.894 Y177.263 E.02722
G1 X182.894 Y165.754 E.35724
G1 X183.631 Y165.754 E.0229
G1 X183.631 Y177.263 E.35724
G1 X183.082 Y177.263 E.01705
M204 S10000
G1 X189.385 Y177.262 F60000
; FEATURE: Support
G1 F9000
M204 S8000
G1 X184.008 Y177.262 E.16691
G1 X184.008 Y174.385 E.08931
G1 X189.385 Y174.385 E.16691
G1 X189.385 Y171.508 E.08931
G1 X184.008 Y171.508 E.16691
G1 X184.008 Y168.631 E.08931
G1 X189.385 Y168.631 E.16691
G1 X189.385 Y165.754 E.08931
G1 X184.008 Y165.754 E.16691
; COOLING_NODE: 0
; WIPE_START
G1 X185.008 Y165.754 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I-.145 J-1.208 P1  F60000
G1 X161.21 Y168.602 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X178.918 Y168.602 E.59339
G1 X178.918 Y175.398 E.22773
G1 X161.21 Y175.398 E.59339
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11952
M204 S5000
G1 X173.804 Y168.21 E.40311
G1 X174.204 Y168.21 E.01242
G1 F10730.417
G1 X174.604 Y168.21 E.01242
G1 F9484.997
G1 X175.004 Y168.21 E.01242
G1 F8316.378
G1 X175.404 Y168.21 E.01242
G1 F7224.559
G1 X175.804 Y168.21 E.01242
G1 F6209.539
G1 X176.204 Y168.21 E.01242
G1 F5271.32
G1 X176.604 Y168.21 E.01242
G1 F4409.901
G1 X177.004 Y168.21 E.01242
G1 F3625.281
G1 X177.404 Y168.21 E.01242
G1 F2917.462
G1 X177.804 Y168.21 E.01242
G1 F2286.443
G1 X178.204 Y168.21 E.01242
G1 F1732.224
G1 X178.604 Y168.21 E.01242
G1 F1254.804
G1 X179.004 Y168.21 E.01242
G1 F854.185
G1 X179.31 Y168.21 E.00948
G1 F600
G1 X179.31 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X179.004 Y175.79 E.00948
G1 F1254.804
M73 P67 R4
G1 X178.604 Y175.79 E.01242
G1 F1732.224
G1 X178.204 Y175.79 E.01242
G1 F2286.443
G1 X177.804 Y175.79 E.01242
G1 F2917.462
G1 X177.404 Y175.79 E.01242
G1 F3625.281
G1 X177.004 Y175.79 E.01242
G1 F4409.901
G1 X176.604 Y175.79 E.01242
G1 F5271.32
G1 X176.204 Y175.79 E.01242
G1 F6209.539
G1 X175.804 Y175.79 E.01242
G1 F7224.559
G1 X175.404 Y175.79 E.01242
G1 F8316.378
G1 X175.004 Y175.79 E.01242
G1 F9484.997
G1 X174.604 Y175.79 E.01242
G1 F10730.417
G1 X174.204 Y175.79 E.01242
G1 F11952
G1 X173.804 Y175.79 E.01242
G1 X160.818 Y175.79 E.40311
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.265 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I-1.168 J-.34 P1  F60000
G1 X161.375 Y169.787 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X173.726 Y168.95 E.12861
G1 X167.626 Y175.05 E.28905
G1 X171.464 Y175.05 E.12861
G1 X177.564 Y168.95 E.28905
G1 X177.797 Y168.95 E.00783
G1 X177.797 Y172.555 E.12078
G1 X175.119 Y175.233 E.12692
M204 S10000
G1 X178.179 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X178.179 Y175.016 E.17712
G1 X178.536 Y175.016 E.01047
G1 X178.536 Y168.984 E.17712
G1 X178.239 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X178.536 Y168.984 E-.11275
G1 X178.536 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I1.01 J-.679 P1  F60000
G1 X174.306 Y163.398 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.43885
G1 X161.21 Y156.602 E.22773
G1 X174.306 Y156.602 E.43885
G1 X174.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X174.698 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X174.539 Y163.79 E.00494
G1 F6674.092
G1 X174.139 Y163.79 E.01242
G1 F7724.985
G1 X173.739 Y163.79 E.01242
G1 F8852.677
G1 X173.339 Y163.79 E.01242
G1 F10057.169
G1 X172.939 Y163.79 E.01242
G1 F11338.461
G1 X172.539 Y163.79 E.01242
G1 F11952
G1 X172.139 Y163.79 E.01242
G1 X160.818 Y163.79 E.35141
G1 X160.818 Y156.21 E.23529
G1 X170.539 Y156.21 E.30175
G1 X170.939 Y156.21 E.01242
G1 F10964.179
G1 X171.339 Y156.21 E.01242
G1 F9704.851
G1 X171.739 Y156.21 E.01242
G1 F8522.323
G1 X172.139 Y156.21 E.01242
G1 F7416.595
G1 X172.539 Y156.21 E.01242
G1 F6387.667
G1 X172.939 Y156.21 E.01242
G1 F5435.539
G1 X173.339 Y156.21 E.01242
G1 F4560.211
G1 X173.739 Y156.21 E.01242
G1 F3761.683
G1 X174.139 Y156.21 E.01242
G1 F3039.955
G1 X174.539 Y156.21 E.01242
G1 F2395.027
G1 X174.698 Y156.21 E.00494
G1 F2160
G1 X174.698 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X174.539 Y163.79 E-.06458
G1 X174.139 Y163.79 E-.152
G1 X173.739 Y163.79 E-.152
G1 X173.709 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I1.187 J.27 P1  F60000
G1 X173.892 Y162.984 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X173.892 Y157.076 E.20455
M204 S10000
G1 X171.767 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X173.478 Y161.522 E.08108
G1 X173.478 Y157.684 E.12861
G1 X168.112 Y163.05 E.25429
G1 X164.274 Y163.05 E.12861
G1 X170.374 Y156.95 E.28905
G1 X166.536 Y156.95 E.12861
G1 X161.558 Y161.928 E.2359
G1 X161.558 Y158.09 E.12861
G1 X162.881 Y156.767 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 X162.174 Y157.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I.657 J1.024 P1  F60000
G1 X171.643 Y151.398 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.34962
G1 X161.21 Y144.602 E.22773
G1 X171.643 Y144.602 E.34962
G1 X171.643 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X171.961 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11952
M204 S5000
G1 X160.818 Y151.79 E.34588
G1 X160.818 Y144.21 E.23529
G1 X169.961 Y144.21 E.2838
G1 X170.361 Y144.21 E.01242
G1 F11487.801
G1 X170.761 Y144.21 E.01242
G1 F10197.847
G1 X171.161 Y144.21 E.01242
G1 F8984.692
G1 X171.561 Y144.21 E.01242
G1 F7848.337
G1 X171.961 Y144.21 E.01242
G1 F6788.782
G1 X172.035 Y144.21 E.00231
G1 F6600
G1 X172.035 Y151.79 E.23529
G1 F6636.473
G1 X172.021 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X171.021 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z6.8 I.254 J-1.19 P1  F60000
G1 X168.415 Y151.233 Z6.8
G1 Z6.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.295 Y148.353 E.13646
G1 X171.295 Y144.95 E.11404
G1 X170.86 Y144.95 E.01457
G1 X164.76 Y151.05 E.28905
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z6.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 33/60
; update layer progress
M73 L33
M991 S0 P32 ;notify layer change
; OBJECT_ID: 15
G1 X184.008 Y165.754 F60000
G1 Z6.6
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.16691
G1 X189.385 Y168.631 E.08931
G1 X184.008 Y168.631 E.16691
G1 X184.008 Y171.508 E.08931
G1 X189.385 Y171.508 E.16691
G1 X189.385 Y174.385 E.08931
G1 X184.008 Y174.385 E.16691
G1 X184.008 Y177.262 E.08931
G1 X189.385 Y177.262 E.16691
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I.068 J-1.215 P1  F60000
G1 X177.707 Y176.664 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X183.632 Y176.664 E.1839
G1 X183.632 Y175.787 E.02722
G1 X180.601 Y175.787 E.09408
G1 X180.601 Y174.91 E.02722
G1 X183.632 Y174.91 E.09408
G1 X183.632 Y174.033 E.02722
G1 X180.601 Y174.033 E.09408
G1 X180.601 Y173.156 E.02722
G1 X183.632 Y173.156 E.09408
G1 X183.632 Y172.279 E.02722
G1 X180.601 Y172.279 E.09408
G1 X180.601 Y171.402 E.02722
G1 X183.632 Y171.402 E.09408
G1 X183.632 Y170.525 E.02722
G1 X180.601 Y170.525 E.09408
G1 X180.601 Y169.648 E.02722
G1 X183.632 Y169.648 E.09408
G1 X183.632 Y168.771 E.02722
G1 X180.601 Y168.771 E.09408
G1 X180.601 Y167.894 E.02722
G1 X183.632 Y167.894 E.09408
G1 X183.632 Y167.017 E.02722
G1 X177.877 Y167.017 E.17863
G1 X177.877 Y166.139 E.02722
G1 X183.801 Y166.139 E.1839
; COOLING_NODE: 0
; WIPE_START
G1 X182.801 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I-.138 J-1.209 P1  F60000
G1 X161.21 Y168.602 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X179.264 Y168.602 E.605
G1 X179.264 Y175.398 E.22773
G1 X161.21 Y175.398 E.605
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11960
M204 S5000
G1 X174.151 Y168.21 E.41386
G1 X174.551 Y168.21 E.01242
G1 F10730.417
G1 X174.951 Y168.21 E.01242
G1 F9484.997
G1 X175.351 Y168.21 E.01242
G1 F8316.378
G1 X175.751 Y168.21 E.01242
G1 F7224.559
G1 X176.151 Y168.21 E.01242
G1 F6209.539
G1 X176.551 Y168.21 E.01242
G1 F5271.32
G1 X176.951 Y168.21 E.01242
G1 F4409.901
G1 X177.351 Y168.21 E.01242
G1 F3625.281
G1 X177.751 Y168.21 E.01242
G1 F2917.462
G1 X178.151 Y168.21 E.01242
G1 F2286.443
G1 X178.551 Y168.21 E.01242
G1 F1732.224
G1 X178.951 Y168.21 E.01242
G1 F1254.804
G1 X179.351 Y168.21 E.01242
G1 F854.185
G1 X179.656 Y168.21 E.00948
G1 F600
G1 X179.656 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X179.351 Y175.79 E.00948
G1 F1254.804
G1 X178.951 Y175.79 E.01242
G1 F1732.224
G1 X178.551 Y175.79 E.01242
G1 F2286.443
G1 X178.151 Y175.79 E.01242
G1 F2917.462
G1 X177.751 Y175.79 E.01242
G1 F3625.281
G1 X177.351 Y175.79 E.01242
G1 F4409.901
G1 X176.951 Y175.79 E.01242
G1 F5271.32
G1 X176.551 Y175.79 E.01242
G1 F6209.539
G1 X176.151 Y175.79 E.01242
G1 F7224.559
G1 X175.751 Y175.79 E.01242
G1 F8316.378
G1 X175.351 Y175.79 E.01242
G1 F9484.997
G1 X174.951 Y175.79 E.01242
G1 F10730.417
G1 X174.551 Y175.79 E.01242
G1 F11960
G1 X174.151 Y175.79 E.01242
G1 X160.818 Y175.79 E.41386
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X170.86 Y175.05 E.12861
G1 X164.76 Y168.95 E.28905
G1 X168.598 Y168.95 E.12861
G1 X174.698 Y175.05 E.28905
G1 X178.144 Y175.05 E.11547
G1 X178.144 Y174.658 E.01314
G1 X172.436 Y168.95 E.27047
M73 P68 R4
G1 X176.274 Y168.95 E.12861
G1 X178.327 Y171.003 E.09726
M204 S10000
G1 X178.525 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X178.525 Y175.016 E.17712
G1 X178.882 Y175.016 E.01047
G1 X178.882 Y168.984 E.17712
G1 X178.585 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X178.882 Y168.984 E-.11275
G1 X178.882 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I.999 J-.695 P1  F60000
G1 X174.506 Y163.398 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.44555
G1 X161.21 Y156.602 E.22773
G1 X174.506 Y156.602 E.44555
G1 X174.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X174.898 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F5700
M204 S5000
G1 X174.739 Y163.79 E.00494
G1 F6674.092
G1 X174.339 Y163.79 E.01242
G1 F7724.985
G1 X173.939 Y163.79 E.01242
G1 F8852.677
G1 X173.539 Y163.79 E.01242
G1 F10057.169
G1 X173.139 Y163.79 E.01242
G1 F11338.461
G1 X172.739 Y163.79 E.01242
G1 F11960
G1 X172.339 Y163.79 E.01242
G1 X160.818 Y163.79 E.35762
G1 X160.818 Y156.21 E.23529
G1 X170.739 Y156.21 E.30796
G1 X171.139 Y156.21 E.01242
G1 F10964.179
G1 X171.539 Y156.21 E.01242
G1 F9704.851
G1 X171.939 Y156.21 E.01242
G1 F8522.323
G1 X172.339 Y156.21 E.01242
G1 F7416.595
G1 X172.739 Y156.21 E.01242
G1 F6387.667
G1 X173.139 Y156.21 E.01242
G1 F5435.539
G1 X173.539 Y156.21 E.01242
G1 F4560.211
G1 X173.939 Y156.21 E.01242
G1 F3761.683
G1 X174.339 Y156.21 E.01242
G1 F3039.955
G1 X174.739 Y156.21 E.01242
G1 F2395.027
G1 X174.898 Y156.21 E.00494
G1 F2160
G1 X174.898 Y163.73 E.23343
; WIPE_START
M204 S8000
G1 X174.739 Y163.79 E-.06458
G1 X174.339 Y163.79 E-.152
G1 X173.939 Y163.79 E-.152
G1 X173.909 Y163.79 E-.01142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I1.187 J.27 P1  F60000
G1 X174.092 Y162.984 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X174.092 Y157.076 E.20455
M204 S10000
G1 X173.861 Y158.861 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.95 Y156.95 E.09056
G1 X168.112 Y156.95 E.12861
G1 X173.678 Y162.516 E.26376
G1 X173.678 Y163.05 E.01788
G1 X170.374 Y163.05 E.11073
G1 X164.274 Y156.95 E.28905
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I.915 J.802 P1  F60000
G1 X171.758 Y151.398 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.35349
G1 X161.21 Y144.602 E.22773
G1 X171.758 Y144.602 E.35349
G1 X171.758 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X172.076 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11960
M204 S5000
G1 X160.818 Y151.79 E.34947
G1 X160.818 Y144.21 E.23529
G1 X170.076 Y144.21 E.28739
G1 X170.476 Y144.21 E.01242
G1 F11487.801
G1 X170.876 Y144.21 E.01242
G1 F10197.847
G1 X171.276 Y144.21 E.01242
G1 F8984.692
G1 X171.676 Y144.21 E.01242
G1 F7848.337
G1 X172.076 Y144.21 E.01242
G1 F6788.782
G1 X172.15 Y144.21 E.00231
G1 F6600
G1 X172.15 Y151.79 E.23529
G1 F6636.473
G1 X172.136 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X171.136 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7 I1.202 J.191 P1  F60000
G1 X171.593 Y148.917 Z7
G1 Z6.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X167.626 Y144.95 E.188
G1 X163.788 Y144.95 E.12861
G1 X169.888 Y151.05 E.28905
G1 X166.05 Y151.05 E.12861
G1 X161.558 Y146.558 E.21286
G1 X161.558 Y150.396 E.12861
G1 X162.395 Y151.233 E.03966
; WIPE_START
G1 X161.688 Y150.526 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z7 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 34/60
; update layer progress
M73 L34
M991 S0 P33 ;notify layer change
; OBJECT_ID: 15
G1 X178.508 Y167.631 F60000
G1 Z6.8
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X178.508 Y165.754 E.05827
G1 X179.385 Y165.754 E.02722
G1 X179.385 Y167.462 E.053
G1 X180.262 Y167.462 E.02722
G1 X180.262 Y165.754 E.053
G1 X181.139 Y165.754 E.02722
G1 X181.139 Y177.263 E.35724
G1 X182.017 Y177.263 E.02722
G1 X182.017 Y165.754 E.35724
G1 X182.894 Y165.754 E.02722
G1 X182.894 Y177.432 E.3625
; WIPE_START
G1 X182.894 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-.432 J-1.138 P1  F60000
G1 X180.262 Y177.432 Z7.2
G1 Z6.8
G1 E.4 F1800
G1 F4800
M204 S8000
G1 X180.262 Y176.538 E.02775
G1 X179.385 Y176.538 E.02722
G1 X179.385 Y177.263 E.02248
G1 X178.508 Y177.263 E.02722
G1 X178.508 Y176.369 E.02775
; WIPE_START
G1 X178.508 Y177.263 E-.33966
G1 X178.614 Y177.263 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I0 J1.217 P1  F60000
G1 X189.385 Y177.262 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X184.008 Y177.262 E.16691
G1 X184.008 Y174.385 E.08931
G1 X189.385 Y174.385 E.16691
G1 X189.385 Y171.508 E.08931
G1 X184.008 Y171.508 E.16691
G1 X184.008 Y168.631 E.08931
G1 X189.385 Y168.631 E.16691
G1 X189.385 Y165.754 E.08931
G1 X184.008 Y165.754 E.16691
; COOLING_NODE: 0
; WIPE_START
G1 X185.008 Y165.754 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-.145 J-1.208 P1  F60000
G1 X161.21 Y168.602 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X179.61 Y168.602 E.61661
G1 X179.61 Y175.398 E.22773
G1 X161.21 Y175.398 E.61661
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11966
M204 S5000
G1 X174.497 Y168.21 E.42462
G1 X174.897 Y168.21 E.01242
G1 F10730.417
G1 X175.297 Y168.21 E.01242
G1 F9484.997
G1 X175.697 Y168.21 E.01242
G1 F8316.378
G1 X176.097 Y168.21 E.01242
G1 F7224.559
G1 X176.497 Y168.21 E.01242
G1 F6209.539
G1 X176.897 Y168.21 E.01242
G1 F5271.32
G1 X177.297 Y168.21 E.01242
G1 F4409.901
G1 X177.697 Y168.21 E.01242
G1 F3625.281
G1 X178.097 Y168.21 E.01242
G1 F2917.462
G1 X178.497 Y168.21 E.01242
G1 F2286.443
G1 X178.897 Y168.21 E.01242
G1 F1732.224
G1 X179.297 Y168.21 E.01242
G1 F1254.804
G1 X179.697 Y168.21 E.01242
G1 F854.185
G1 X180.002 Y168.21 E.00948
G1 F600
G1 X180.002 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X179.697 Y175.79 E.00948
G1 F1254.804
G1 X179.297 Y175.79 E.01242
G1 F1732.224
G1 X178.897 Y175.79 E.01242
G1 F2286.443
G1 X178.497 Y175.79 E.01242
G1 F2917.462
G1 X178.097 Y175.79 E.01242
G1 F3625.281
G1 X177.697 Y175.79 E.01242
G1 F4409.901
G1 X177.297 Y175.79 E.01242
G1 F5271.32
G1 X176.897 Y175.79 E.01242
G1 F6209.539
G1 X176.497 Y175.79 E.01242
G1 F7224.559
G1 X176.097 Y175.79 E.01242
G1 F8316.378
G1 X175.697 Y175.79 E.01242
G1 F9484.997
G1 X175.297 Y175.79 E.01242
G1 F10730.417
G1 X174.897 Y175.79 E.01242
G1 F11966
G1 X174.497 Y175.79 E.01242
G1 X160.818 Y175.79 E.42462
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I-1.168 J-.34 P1  F60000
G1 X161.375 Y169.787 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X173.726 Y168.95 E.12861
G1 X167.626 Y175.05 E.28905
G1 X171.464 Y175.05 E.12861
G1 X177.564 Y168.95 E.28905
G1 X178.49 Y168.95 E.03105
G1 X178.49 Y171.862 E.09757
G1 X175.119 Y175.233 E.15975
M204 S10000
G1 X178.872 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X178.872 Y175.016 E.17712
G1 X179.229 Y175.016 E.01047
G1 X179.229 Y168.984 E.17712
G1 X178.932 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X179.229 Y168.984 E-.11275
G1 X179.229 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I.988 J-.711 P1  F60000
G1 X174.706 Y163.398 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.45225
G1 X161.21 Y156.602 E.22773
G1 X174.706 Y156.602 E.45225
G1 X174.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X174.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11966
M204 S5000
G1 X160.818 Y163.79 E.43833
G1 X160.818 Y156.21 E.23529
G1 X170.939 Y156.21 E.31416
G1 X171.339 Y156.21 E.01242
M73 P69 R4
G1 F10964.212
G1 X171.739 Y156.21 E.01242
G1 F9704.882
G1 X172.139 Y156.21 E.01242
G1 F8522.352
G1 X172.539 Y156.21 E.01242
G1 F7416.622
G1 X172.939 Y156.21 E.01242
G1 F6387.692
G1 X173.339 Y156.21 E.01242
G1 F5435.562
G1 X173.739 Y156.21 E.01242
G1 F4560.232
G1 X174.139 Y156.21 E.01242
G1 F3761.702
G1 X174.539 Y156.21 E.01242
G1 F3039.973
G1 X174.939 Y156.21 E.01242
G1 F2395.043
G1 X175.098 Y156.21 E.00494
G1 F2160
G1 X175.098 Y163.79 E.23529
G1 F2304.927
G1 X174.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X173.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I1.144 J.416 P1  F60000
G1 X174.292 Y162.984 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.46352
G1 F15000
M204 S8000
G1 X174.292 Y157.076 E.20456
M204 S10000
G1 X171.767 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X173.878 Y161.122 E.10004
G1 X173.878 Y157.284 E.12861
G1 X168.112 Y163.05 E.27324
G1 X164.274 Y163.05 E.12861
G1 X170.374 Y156.95 E.28905
G1 X166.536 Y156.95 E.12861
G1 X161.558 Y161.928 E.2359
G1 X161.558 Y158.09 E.12861
G1 X162.881 Y156.767 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 X162.174 Y157.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I.646 J1.031 P1  F60000
G1 X171.874 Y151.398 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.35736
G1 X161.21 Y144.602 E.22773
G1 X171.874 Y144.602 E.35736
G1 X171.874 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X172.191 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11966
M204 S5000
G1 X160.818 Y151.79 E.35305
G1 X160.818 Y144.21 E.23529
G1 X170.191 Y144.21 E.29097
G1 X170.591 Y144.21 E.01242
G1 F11487.801
G1 X170.991 Y144.21 E.01242
G1 F10197.847
G1 X171.391 Y144.21 E.01242
G1 F8984.692
G1 X171.791 Y144.21 E.01242
G1 F7848.337
G1 X172.191 Y144.21 E.01242
G1 F6788.782
G1 X172.266 Y144.21 E.00231
G1 F6600
G1 X172.266 Y151.79 E.23529
G1 F6636.473
G1 X172.251 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X171.251 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.2 I.235 J-1.194 P1  F60000
G1 X168.415 Y151.233 Z7.2
G1 Z6.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.526 Y148.122 E.1474
G1 X171.526 Y144.95 E.1063
G1 X170.86 Y144.95 E.02231
G1 X164.76 Y151.05 E.28905
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z7.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 35/60
; update layer progress
M73 L35
M991 S0 P34 ;notify layer change
; OBJECT_ID: 15
G1 X184.008 Y165.754 F60000
G1 Z7
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.16691
G1 X189.385 Y168.631 E.08931
G1 X184.008 Y168.631 E.16691
G1 X184.008 Y171.508 E.08931
G1 X189.385 Y171.508 E.16691
G1 X189.385 Y174.385 E.08931
G1 X184.008 Y174.385 E.16691
G1 X184.008 Y177.262 E.08931
G1 X189.385 Y177.262 E.16691
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I.093 J-1.213 P1  F60000
G1 X180.584 Y176.664 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X183.631 Y176.664 E.09458
G1 X183.631 Y175.787 E.02722
G1 X181.294 Y175.787 E.07256
G1 X181.294 Y174.91 E.02722
G1 X183.631 Y174.91 E.07256
G1 X183.631 Y174.033 E.02722
G1 X181.294 Y174.033 E.07256
G1 X181.294 Y173.156 E.02722
G1 X183.631 Y173.156 E.07256
G1 X183.631 Y172.279 E.02722
G1 X181.294 Y172.279 E.07256
G1 X181.294 Y171.402 E.02722
G1 X183.631 Y171.402 E.07256
G1 X183.631 Y170.525 E.02722
G1 X181.294 Y170.525 E.07256
G1 X181.294 Y169.648 E.02722
G1 X183.631 Y169.648 E.07256
G1 X183.631 Y168.771 E.02722
G1 X181.294 Y168.771 E.07256
G1 X181.294 Y167.894 E.02722
G1 X183.631 Y167.894 E.07256
G1 X183.631 Y167.017 E.02722
G1 X180.754 Y167.017 E.08932
G1 X180.754 Y166.139 E.02722
G1 X183.801 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X182.801 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I-.138 J-1.209 P1  F60000
G1 X161.21 Y168.602 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17278
M204 S8000
G1 X179.957 Y168.602 E.62822
G1 X179.957 Y175.398 E.22773
G1 X161.21 Y175.398 E.62822
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11972
M204 S5000
G1 X174.843 Y168.21 E.43537
G1 X175.243 Y168.21 E.01242
G1 F10730.417
G1 X175.643 Y168.21 E.01242
G1 F9484.997
G1 X176.043 Y168.21 E.01242
G1 F8316.378
G1 X176.443 Y168.21 E.01242
G1 F7224.559
G1 X176.843 Y168.21 E.01242
G1 F6209.539
G1 X177.243 Y168.21 E.01242
G1 F5271.32
G1 X177.643 Y168.21 E.01242
G1 F4409.901
G1 X178.043 Y168.21 E.01242
G1 F3625.281
G1 X178.443 Y168.21 E.01242
G1 F2917.462
G1 X178.843 Y168.21 E.01242
G1 F2286.443
G1 X179.243 Y168.21 E.01242
G1 F1732.224
G1 X179.643 Y168.21 E.01242
G1 F1254.804
G1 X180.043 Y168.21 E.01242
G1 F854.185
G1 X180.349 Y168.21 E.00948
G1 F600
G1 X180.349 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X180.043 Y175.79 E.00948
G1 F1254.804
G1 X179.643 Y175.79 E.01242
G1 F1732.224
G1 X179.243 Y175.79 E.01242
G1 F2286.443
G1 X178.843 Y175.79 E.01242
G1 F2917.462
G1 X178.443 Y175.79 E.01242
G1 F3625.281
G1 X178.043 Y175.79 E.01242
G1 F4409.901
G1 X177.643 Y175.79 E.01242
G1 F5271.32
G1 X177.243 Y175.79 E.01242
G1 F6209.539
G1 X176.843 Y175.79 E.01242
G1 F7224.559
G1 X176.443 Y175.79 E.01242
G1 F8316.378
G1 X176.043 Y175.79 E.01242
G1 F9484.997
G1 X175.643 Y175.79 E.01242
G1 F10730.417
G1 X175.243 Y175.79 E.01242
G1 F11972
G1 X174.843 Y175.79 E.01242
G1 X160.818 Y175.79 E.43537
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17278
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X170.86 Y175.05 E.12861
G1 X164.76 Y168.95 E.28905
G1 X168.598 Y168.95 E.12861
G1 X174.698 Y175.05 E.28905
G1 X178.536 Y175.05 E.12861
G1 X172.436 Y168.95 E.28905
G1 X176.274 Y168.95 E.12861
G1 X179.02 Y171.696 E.1301
M204 S10000
G1 X179.218 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X179.218 Y175.016 E.17712
G1 X179.575 Y175.016 E.01047
G1 X179.575 Y168.984 E.17712
G1 X179.278 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X179.575 Y168.984 E-.11275
G1 X179.575 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I.977 J-.725 P1  F60000
G1 X174.906 Y163.398 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17278
M204 S8000
G1 X161.21 Y163.398 E.45895
G1 X161.21 Y156.602 E.22773
G1 X174.906 Y156.602 E.45895
G1 X174.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X175.139 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11972
M204 S5000
G1 X160.818 Y163.79 E.44453
G1 X160.818 Y156.21 E.23529
G1 X171.139 Y156.21 E.32037
G1 X171.539 Y156.21 E.01242
G1 F10964.212
G1 X171.939 Y156.21 E.01242
G1 F9704.882
G1 X172.339 Y156.21 E.01242
G1 F8522.352
G1 X172.739 Y156.21 E.01242
G1 F7416.622
G1 X173.139 Y156.21 E.01242
G1 F6387.692
G1 X173.539 Y156.21 E.01242
G1 F5435.562
G1 X173.939 Y156.21 E.01242
G1 F4560.232
G1 X174.339 Y156.21 E.01242
G1 F3761.702
G1 X174.739 Y156.21 E.01242
G1 F3039.973
G1 X175.139 Y156.21 E.01242
G1 F2395.043
G1 X175.298 Y156.21 E.00494
G1 F2160
G1 X175.298 Y163.79 E.23529
G1 F2304.927
G1 X175.199 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X174.199 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I1.144 J.416 P1  F60000
G1 X174.492 Y162.984 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.46352
G1 F15000
M204 S8000
G1 X174.492 Y157.076 E.20456
M204 S10000
G1 X174.261 Y159.261 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17278
M204 S8000
G1 X171.95 Y156.95 E.10952
G1 X168.112 Y156.95 E.12861
G1 X174.078 Y162.916 E.28272
G1 X174.078 Y163.05 E.00448
G1 X170.374 Y163.05 E.12413
G1 X164.274 Y156.95 E.28905
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
M73 P70 R4
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I.906 J.813 P1  F60000
G1 X171.989 Y151.398 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
G1 F17278
M204 S8000
G1 X161.21 Y151.398 E.36123
G1 X161.21 Y144.602 E.22773
G1 X171.989 Y144.602 E.36123
G1 X171.989 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X172.307 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11972
M204 S5000
G1 X160.818 Y151.79 E.35664
G1 X160.818 Y144.21 E.23529
G1 X170.307 Y144.21 E.29455
G1 X170.707 Y144.21 E.01242
G1 F11487.801
G1 X171.107 Y144.21 E.01242
G1 F10197.847
G1 X171.507 Y144.21 E.01242
G1 F8984.692
G1 X171.907 Y144.21 E.01242
G1 F7848.337
G1 X172.307 Y144.21 E.01242
G1 F6788.782
G1 X172.381 Y144.21 E.00231
G1 F6600
G1 X172.381 Y151.79 E.23529
G1 F6636.473
G1 X172.367 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X171.367 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.4 I1.214 J.086 P1  F60000
G1 X171.824 Y145.31 Z7.4
G1 Z7
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17278
M204 S8000
G1 X171.464 Y144.95 E.01706
G1 X167.626 Y144.95 E.12861
G1 X171.641 Y148.965 E.19026
G1 X171.641 Y151.05 E.06985
G1 X169.888 Y151.05 E.05876
G1 X163.788 Y144.95 E.28905
G1 X161.558 Y144.95 E.07474
G1 X161.558 Y146.558 E.05387
G1 X166.05 Y151.05 E.21286
G1 X162.212 Y151.05 E.12861
G1 X161.375 Y150.213 E.03966
; WIPE_START
G1 F18423.913
G1 X162.082 Y150.92 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z7.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 36/60
; update layer progress
M73 L36
M991 S0 P35 ;notify layer change
; OBJECT_ID: 15
G1 X181.139 Y165.584 F60000
G1 Z7.2
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X181.139 Y167.473 E.05862
G2 X181.413 Y167.612 I.206 J-.067 E.01056
G1 X181.64 Y167.839 E.00999
G1 X181.64 Y176.161 E.25831
G1 X181.413 Y176.388 E.00999
G2 X181.139 Y176.527 I-.067 J.206 E.01056
G1 X181.139 Y177.263 E.02283
G1 X182.017 Y177.263 E.02722
G1 X182.017 Y165.754 E.35724
G1 X182.894 Y165.754 E.02722
G1 X182.894 Y177.432 E.3625
; WIPE_START
G1 X182.894 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I-.154 J1.207 P1  F60000
G1 X189.385 Y177.262 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X184.008 Y177.262 E.16691
G1 X184.008 Y174.385 E.08931
G1 X189.385 Y174.385 E.16691
G1 X189.385 Y171.508 E.08931
G1 X184.008 Y171.508 E.16691
G1 X184.008 Y168.631 E.08931
G1 X189.385 Y168.631 E.16691
G1 X189.385 Y165.754 E.08931
G1 X184.008 Y165.754 E.16691
; COOLING_NODE: 0
; WIPE_START
G1 X185.008 Y165.754 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I-.145 J-1.208 P1  F60000
G1 X161.21 Y168.602 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F16212
M204 S8000
G1 X180.303 Y168.602 E.63983
G1 X180.303 Y175.398 E.22773
G1 X161.21 Y175.398 E.63983
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11976
M204 S5000
G1 X175.19 Y168.21 E.44612
G1 X175.59 Y168.21 E.01242
G1 F10730.417
G1 X175.99 Y168.21 E.01242
G1 F9484.997
G1 X176.39 Y168.21 E.01242
G1 F8316.378
G1 X176.79 Y168.21 E.01242
G1 F7224.559
G1 X177.19 Y168.21 E.01242
G1 F6209.539
G1 X177.59 Y168.21 E.01242
G1 F5271.32
G1 X177.99 Y168.21 E.01242
G1 F4409.901
G1 X178.39 Y168.21 E.01242
G1 F3625.281
G1 X178.79 Y168.21 E.01242
G1 F2917.462
G1 X179.19 Y168.21 E.01242
G1 F2286.443
G1 X179.59 Y168.21 E.01242
G1 F1732.224
G1 X179.99 Y168.21 E.01242
G1 F1254.804
G1 X180.39 Y168.21 E.01242
G1 F854.185
G1 X180.695 Y168.21 E.00948
G1 F600
G1 X180.695 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X180.39 Y175.79 E.00948
G1 F1254.804
G1 X179.99 Y175.79 E.01242
G1 F1732.224
G1 X179.59 Y175.79 E.01242
G1 F2286.443
G1 X179.19 Y175.79 E.01242
G1 F2917.462
G1 X178.79 Y175.79 E.01242
G1 F3625.281
G1 X178.39 Y175.79 E.01242
G1 F4409.901
G1 X177.99 Y175.79 E.01242
G1 F5271.32
G1 X177.59 Y175.79 E.01242
G1 F6209.539
G1 X177.19 Y175.79 E.01242
G1 F7224.559
G1 X176.79 Y175.79 E.01242
G1 F8316.378
G1 X176.39 Y175.79 E.01242
G1 F9484.997
G1 X175.99 Y175.79 E.01242
G1 F10730.417
G1 X175.59 Y175.79 E.01242
G1 F11976
G1 X175.19 Y175.79 E.01242
G1 X160.818 Y175.79 E.44612
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I-.798 J.919 P1  F60000
G1 X162.395 Y168.767 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16212
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X173.726 Y168.95 E.28905
G1 X177.564 Y168.95 E.12861
G1 X171.464 Y175.05 E.28905
G1 X175.302 Y175.05 E.12861
G1 X179.183 Y171.169 E.18391
G1 X179.183 Y175.007 E.12861
G1 X178.957 Y175.233 E.0107
M204 S10000
G1 X179.565 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X179.565 Y175.016 E.17712
G1 X179.921 Y175.016 E.01047
G1 X179.921 Y168.984 E.17712
G1 X179.625 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X179.921 Y168.984 E-.11275
G1 X179.921 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I.966 J-.74 P1  F60000
G1 X175.106 Y163.398 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F16212
M204 S8000
G1 X161.21 Y163.398 E.46566
G1 X161.21 Y156.602 E.22773
G1 X175.106 Y156.602 E.46566
G1 X175.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X175.339 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11976
M204 S5000
G1 X160.818 Y163.79 E.45074
G1 X160.818 Y156.21 E.23529
G1 X171.339 Y156.21 E.32658
G1 X171.739 Y156.21 E.01242
G1 F10964.212
G1 X172.139 Y156.21 E.01242
G1 F9704.882
G1 X172.539 Y156.21 E.01242
G1 F8522.352
G1 X172.939 Y156.21 E.01242
G1 F7416.622
G1 X173.339 Y156.21 E.01242
G1 F6387.692
G1 X173.739 Y156.21 E.01242
G1 F5435.562
G1 X174.139 Y156.21 E.01242
G1 F4560.232
G1 X174.539 Y156.21 E.01242
G1 F3761.702
G1 X174.939 Y156.21 E.01242
G1 F3039.973
G1 X175.339 Y156.21 E.01242
G1 F2395.043
G1 X175.498 Y156.21 E.00494
G1 F2160
G1 X175.498 Y163.79 E.23529
G1 F2304.927
G1 X175.399 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X174.399 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I1.144 J.416 P1  F60000
G1 X174.692 Y162.984 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X174.692 Y157.076 E.20455
M204 S10000
G1 X171.767 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16212
M204 S8000
G1 X174.278 Y160.722 E.119
G1 X174.278 Y156.95 E.12639
G1 X174.212 Y156.95 E.00223
G1 X168.112 Y163.05 E.28905
G1 X164.274 Y163.05 E.12861
G1 X170.374 Y156.95 E.28905
G1 X166.536 Y156.95 E.12861
G1 X161.558 Y161.928 E.2359
G1 X161.558 Y158.09 E.12861
G1 X162.881 Y156.767 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y157.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I.635 J1.038 P1  F60000
G1 X172.105 Y151.398 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F16212
M204 S8000
G1 X161.21 Y151.398 E.3651
G1 X161.21 Y144.602 E.22773
G1 X172.105 Y144.602 E.3651
G1 X172.105 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X172.422 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11976
M204 S5000
G1 X160.818 Y151.79 E.36022
G1 X160.818 Y144.21 E.23529
G1 X170.422 Y144.21 E.29814
G1 X170.822 Y144.21 E.01242
G1 F11487.801
G1 X171.222 Y144.21 E.01242
G1 F10197.847
G1 X171.622 Y144.21 E.01242
G1 F8984.692
G1 X172.022 Y144.21 E.01242
G1 F7848.337
G1 X172.422 Y144.21 E.01242
G1 F6788.782
G1 X172.497 Y144.21 E.00231
G1 F6600
G1 X172.497 Y151.79 E.23529
G1 F6636.473
G1 X172.482 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X171.482 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.6 I.218 J-1.197 P1  F60000
G1 X168.415 Y151.233 Z7.6
G1 Z7.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16212
M204 S8000
G1 X171.757 Y147.892 E.15835
G1 X171.757 Y144.95 E.09856
G1 X170.86 Y144.95 E.03005
G1 X164.76 Y151.05 E.28905
M73 P71 R4
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z7.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 37/60
; update layer progress
M73 L37
M991 S0 P36 ;notify layer change
; OBJECT_ID: 15
G1 X184.008 Y165.754 F60000
G1 Z7.4
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.16691
G1 X189.385 Y168.631 E.08931
G1 X184.008 Y168.631 E.16691
G1 X184.008 Y171.508 E.08931
G1 X189.385 Y171.508 E.16691
G1 X189.385 Y174.385 E.08931
G1 X184.008 Y174.385 E.16691
G1 X184.008 Y177.262 E.08931
G1 X189.385 Y177.262 E.16691
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I.093 J-1.213 P1  F60000
G1 X180.584 Y176.664 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X183.631 Y176.664 E.09458
G1 X183.631 Y175.787 E.02722
G1 X181.987 Y175.787 E.05106
G1 X181.987 Y174.91 E.02722
G1 X183.631 Y174.91 E.05106
G1 X183.631 Y174.033 E.02722
G1 X181.987 Y174.033 E.05106
G1 X181.987 Y173.156 E.02722
G1 X183.631 Y173.156 E.05106
G1 X183.631 Y172.279 E.02722
G1 X181.987 Y172.279 E.05106
G1 X181.987 Y171.402 E.02722
G1 X183.631 Y171.402 E.05106
G1 X183.631 Y170.525 E.02722
G1 X181.987 Y170.525 E.05106
G1 X181.987 Y169.648 E.02722
G1 X183.631 Y169.648 E.05106
G1 X183.631 Y168.771 E.02722
G1 X181.987 Y168.771 E.05106
G1 X181.987 Y167.894 E.02722
G1 X183.631 Y167.894 E.05106
G1 X183.631 Y167.017 E.02722
G1 X180.754 Y167.017 E.08932
G1 X180.754 Y166.139 E.02722
G1 X183.801 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X182.801 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I-.138 J-1.209 P1  F60000
G1 X161.21 Y168.602 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F16350
M204 S8000
G1 X180.65 Y168.602 E.65144
G1 X180.65 Y175.398 E.22773
G1 X161.21 Y175.398 E.65144
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11980
M204 S5000
G1 X175.536 Y168.21 E.45688
G1 X175.936 Y168.21 E.01242
G1 F10730.417
G1 X176.336 Y168.21 E.01242
G1 F9484.997
G1 X176.736 Y168.21 E.01242
G1 F8316.378
G1 X177.136 Y168.21 E.01242
G1 F7224.559
G1 X177.536 Y168.21 E.01242
G1 F6209.539
G1 X177.936 Y168.21 E.01242
G1 F5271.32
G1 X178.336 Y168.21 E.01242
G1 F4409.901
G1 X178.736 Y168.21 E.01242
G1 F3625.281
G1 X179.136 Y168.21 E.01242
G1 F2917.462
G1 X179.536 Y168.21 E.01242
G1 F2286.443
G1 X179.936 Y168.21 E.01242
G1 F1732.224
G1 X180.336 Y168.21 E.01242
G1 F1254.804
G1 X180.736 Y168.21 E.01242
G1 F854.185
G1 X181.042 Y168.21 E.00948
G1 F600
G1 X181.042 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X180.736 Y175.79 E.00948
G1 F1254.804
G1 X180.336 Y175.79 E.01242
G1 F1732.224
G1 X179.936 Y175.79 E.01242
G1 F2286.443
G1 X179.536 Y175.79 E.01242
G1 F2917.462
G1 X179.136 Y175.79 E.01242
G1 F3625.281
G1 X178.736 Y175.79 E.01242
G1 F4409.901
G1 X178.336 Y175.79 E.01242
G1 F5271.32
G1 X177.936 Y175.79 E.01242
G1 F6209.539
G1 X177.536 Y175.79 E.01242
G1 F7224.559
G1 X177.136 Y175.79 E.01242
G1 F8316.378
G1 X176.736 Y175.79 E.01242
G1 F9484.997
G1 X176.336 Y175.79 E.01242
G1 F10730.417
G1 X175.936 Y175.79 E.01242
G1 F11980
G1 X175.536 Y175.79 E.01242
G1 X160.818 Y175.79 E.45688
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16350
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X170.86 Y175.05 E.12861
G1 X164.76 Y168.95 E.28905
G1 X168.598 Y168.95 E.12861
G1 X174.698 Y175.05 E.28905
G1 X178.536 Y175.05 E.12861
G1 X172.436 Y168.95 E.28905
G1 X176.274 Y168.95 E.12861
G1 X179.712 Y172.388 E.16293
M204 S10000
G1 X179.911 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X179.911 Y175.016 E.17712
G1 X180.268 Y175.016 E.01047
G1 X180.268 Y168.984 E.17712
G1 X179.971 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X180.268 Y168.984 E-.11275
G1 X180.268 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I.955 J-.754 P1  F60000
G1 X175.306 Y163.398 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F16350
M204 S8000
G1 X161.21 Y163.398 E.47236
G1 X161.21 Y156.602 E.22773
G1 X175.306 Y156.602 E.47236
G1 X175.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X175.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11980
M204 S5000
G1 X160.818 Y163.79 E.45695
G1 X160.818 Y156.21 E.23529
G1 X171.539 Y156.21 E.33279
G1 X171.939 Y156.21 E.01242
G1 F10964.212
G1 X172.339 Y156.21 E.01242
G1 F9704.882
G1 X172.739 Y156.21 E.01242
G1 F8522.352
G1 X173.139 Y156.21 E.01242
G1 F7416.622
G1 X173.539 Y156.21 E.01242
G1 F6387.692
G1 X173.939 Y156.21 E.01242
G1 F5435.562
G1 X174.339 Y156.21 E.01242
G1 F4560.232
G1 X174.739 Y156.21 E.01242
G1 F3761.702
G1 X175.139 Y156.21 E.01242
G1 F3039.973
G1 X175.539 Y156.21 E.01242
G1 F2395.043
G1 X175.698 Y156.21 E.00494
G1 F2160
G1 X175.698 Y163.79 E.23529
G1 F2304.927
G1 X175.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X174.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I1.144 J.416 P1  F60000
G1 X174.892 Y162.984 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X174.892 Y157.076 E.20455
M204 S10000
G1 X174.661 Y159.661 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16350
M204 S8000
G1 X171.95 Y156.95 E.12847
G1 X168.112 Y156.95 E.12861
G1 X174.212 Y163.05 E.28905
G1 X170.374 Y163.05 E.12861
G1 X164.274 Y156.95 E.28905
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I.896 J.823 P1  F60000
G1 X172.22 Y151.398 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F16350
M204 S8000
G1 X161.21 Y151.398 E.36897
G1 X161.21 Y144.602 E.22773
G1 X172.22 Y144.602 E.36897
G1 X172.22 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X172.538 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11980
M204 S5000
G1 X160.818 Y151.79 E.3638
G1 X160.818 Y144.21 E.23529
G1 X170.538 Y144.21 E.30172
G1 X170.938 Y144.21 E.01242
G1 F11487.801
G1 X171.338 Y144.21 E.01242
G1 F10197.847
G1 X171.738 Y144.21 E.01242
G1 F8984.692
G1 X172.138 Y144.21 E.01242
G1 F7848.337
G1 X172.538 Y144.21 E.01242
G1 F6788.782
G1 X172.612 Y144.21 E.00231
G1 F6600
G1 X172.612 Y151.79 E.23529
G1 F6636.473
G1 X172.598 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X171.598 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z7.8 I1.214 J.089 P1  F60000
G1 X172.055 Y145.541 Z7.8
G1 Z7.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16350
M204 S8000
G1 X171.464 Y144.95 E.02801
G1 X167.626 Y144.95 E.12861
G1 X171.872 Y149.196 E.20121
G1 X171.872 Y151.05 E.06212
G1 X169.888 Y151.05 E.0665
M73 P71 R3
G1 X163.788 Y144.95 E.28905
G1 X161.558 Y144.95 E.07474
G1 X161.558 Y146.558 E.05387
G1 X166.05 Y151.05 E.21286
G1 X162.212 Y151.05 E.12861
G1 X161.375 Y150.213 E.03966
; WIPE_START
G1 F18423.913
G1 X162.082 Y150.92 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z7.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 38/60
; update layer progress
M73 L38
M991 S0 P37 ;notify layer change
; OBJECT_ID: 15
G1 X181.139 Y165.584 F60000
G1 Z7.6
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X181.139 Y167.462 E.05827
G1 X181.821 Y167.462 E.02116
G1 X181.971 Y167.612 E.00658
G1 X182.017 Y167.612 E.00141
G1 X182.017 Y165.754 E.05766
G1 X182.894 Y165.754 E.02722
G1 X182.894 Y177.432 E.3625
M204 S10000
G1 X182.017 Y177.432 F60000
G1 F4800
M204 S8000
G1 X182.017 Y176.388 E.0324
G1 X181.821 Y176.538 E.00765
G1 X181.139 Y176.538 E.02116
G1 X181.139 Y177.432 E.02775
; WIPE_START
G1 X181.139 Y176.538 E-.33966
G1 X181.246 Y176.538 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I-.108 J1.212 P1  F60000
G1 X189.385 Y177.262 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X184.008 Y177.262 E.16691
M73 P72 R3
G1 X184.008 Y174.385 E.08931
G1 X189.385 Y174.385 E.16691
G1 X189.385 Y171.508 E.08931
G1 X184.008 Y171.508 E.16691
G1 X184.008 Y168.631 E.08931
G1 X189.385 Y168.631 E.16691
G1 X189.385 Y165.754 E.08931
G1 X184.008 Y165.754 E.16691
; COOLING_NODE: 0
; WIPE_START
G1 X185.008 Y165.754 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I-.145 J-1.208 P1  F60000
G1 X161.21 Y168.602 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13914
M204 S8000
G1 X180.996 Y168.602 E.66304
G1 X180.996 Y175.398 E.22773
G1 X161.21 Y175.398 E.66304
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11984
M204 S5000
G1 X175.883 Y168.21 E.46763
G1 X176.283 Y168.21 E.01242
G1 F10730.417
G1 X176.683 Y168.21 E.01242
G1 F9484.997
G1 X177.083 Y168.21 E.01242
G1 F8316.378
G1 X177.483 Y168.21 E.01242
G1 F7224.559
G1 X177.883 Y168.21 E.01242
G1 F6209.539
G1 X178.283 Y168.21 E.01242
G1 F5271.32
G1 X178.683 Y168.21 E.01242
G1 F4409.901
G1 X179.083 Y168.21 E.01242
G1 F3625.281
G1 X179.483 Y168.21 E.01242
G1 F2917.462
G1 X179.883 Y168.21 E.01242
G1 F2286.443
G1 X180.283 Y168.21 E.01242
G1 F1732.224
G1 X180.683 Y168.21 E.01242
G1 F1254.804
G1 X181.083 Y168.21 E.01242
G1 F854.185
G1 X181.388 Y168.21 E.00948
G1 F600
G1 X181.388 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X181.083 Y175.79 E.00948
G1 F1254.804
G1 X180.683 Y175.79 E.01242
G1 F1732.224
G1 X180.283 Y175.79 E.01242
G1 F2286.443
G1 X179.883 Y175.79 E.01242
G1 F2917.462
G1 X179.483 Y175.79 E.01242
G1 F3625.281
G1 X179.083 Y175.79 E.01242
G1 F4409.901
G1 X178.683 Y175.79 E.01242
G1 F5271.32
G1 X178.283 Y175.79 E.01242
G1 F6209.539
G1 X177.883 Y175.79 E.01242
G1 F7224.559
G1 X177.483 Y175.79 E.01242
G1 F8316.378
G1 X177.083 Y175.79 E.01242
G1 F9484.997
G1 X176.683 Y175.79 E.01242
G1 F10730.417
G1 X176.283 Y175.79 E.01242
G1 F11984
G1 X175.883 Y175.79 E.01242
G1 X160.818 Y175.79 E.46763
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I-.798 J.919 P1  F60000
G1 X162.395 Y168.767 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13914
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X173.726 Y168.95 E.28905
G1 X177.564 Y168.95 E.12861
G1 X171.464 Y175.05 E.28905
G1 X175.302 Y175.05 E.12861
G1 X179.876 Y170.476 E.21674
G1 X179.876 Y174.314 E.12861
G1 X178.957 Y175.233 E.04353
M204 S10000
G1 X180.257 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F13914
M204 S8000
G1 X180.257 Y175.016 E.17712
G1 X180.614 Y175.016 E.01047
G1 X180.614 Y168.984 E.17712
G1 X180.317 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 F15000
G1 X180.614 Y168.984 E-.11275
G1 X180.614 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I.945 J-.767 P1  F60000
G1 X175.506 Y163.398 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13914
M204 S8000
G1 X161.21 Y163.398 E.47906
G1 X161.21 Y156.602 E.22773
G1 X175.506 Y156.602 E.47906
G1 X175.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X175.739 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11984
M204 S5000
G1 X160.818 Y163.79 E.46316
G1 X160.818 Y156.21 E.23529
G1 X171.739 Y156.21 E.339
G1 X172.139 Y156.21 E.01242
G1 F10964.212
G1 X172.539 Y156.21 E.01242
G1 F9704.882
G1 X172.939 Y156.21 E.01242
G1 F8522.352
G1 X173.339 Y156.21 E.01242
G1 F7416.622
G1 X173.739 Y156.21 E.01242
G1 F6387.692
G1 X174.139 Y156.21 E.01242
G1 F5435.562
G1 X174.539 Y156.21 E.01242
G1 F4560.232
G1 X174.939 Y156.21 E.01242
G1 F3761.702
G1 X175.339 Y156.21 E.01242
G1 F3039.973
G1 X175.739 Y156.21 E.01242
G1 F2395.043
G1 X175.898 Y156.21 E.00494
G1 F2160
G1 X175.898 Y163.79 E.23529
G1 F2304.927
G1 X175.799 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X174.799 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I1.144 J.416 P1  F60000
G1 X175.092 Y162.984 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F13914
M204 S8000
G1 X175.092 Y157.076 E.20455
M204 S10000
G1 X171.767 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13914
M204 S8000
G1 X174.678 Y160.322 E.13795
G1 X174.678 Y156.95 E.11298
G1 X174.212 Y156.95 E.01563
G1 X168.112 Y163.05 E.28905
G1 X164.274 Y163.05 E.12861
G1 X170.374 Y156.95 E.28905
G1 X166.536 Y156.95 E.12861
G1 X161.558 Y161.928 E.2359
G1 X161.558 Y158.09 E.12861
G1 X162.881 Y156.767 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y157.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I.625 J1.044 P1  F60000
G1 X172.336 Y151.398 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F13914
M204 S8000
G1 X161.21 Y151.398 E.37284
G1 X161.21 Y144.602 E.22773
G1 X172.336 Y144.602 E.37284
G1 X172.336 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X172.653 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11984
M204 S5000
G1 X160.818 Y151.79 E.36739
G1 X160.818 Y144.21 E.23529
G1 X170.653 Y144.21 E.30531
G1 X171.053 Y144.21 E.01242
G1 F11487.801
G1 X171.453 Y144.21 E.01242
G1 F10197.847
G1 X171.853 Y144.21 E.01242
G1 F8984.692
G1 X172.253 Y144.21 E.01242
G1 F7848.337
G1 X172.653 Y144.21 E.01242
G1 F6788.782
G1 X172.728 Y144.21 E.00231
G1 F6600
G1 X172.728 Y151.79 E.23529
G1 F6636.473
G1 X172.713 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X171.713 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8 I.203 J-1.2 P1  F60000
G1 X168.415 Y151.233 Z8
G1 Z7.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13914
M204 S8000
G1 X171.988 Y147.661 E.16929
G1 X171.988 Y144.95 E.09082
G1 X170.86 Y144.95 E.03779
G1 X164.76 Y151.05 E.28905
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 F18423.913
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 39/60
; update layer progress
M73 L39
M991 S0 P38 ;notify layer change
; OBJECT_ID: 15
G1 X184.008 Y165.754 F60000
G1 Z7.8
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.16691
G1 X189.385 Y168.631 E.08931
G1 X184.008 Y168.631 E.16691
G1 X184.008 Y171.508 E.08931
G1 X189.385 Y171.508 E.16691
G1 X189.385 Y174.385 E.08931
G1 X184.008 Y174.385 E.16691
G1 X184.008 Y177.262 E.08931
G1 X189.385 Y177.262 E.16691
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I.093 J-1.213 P1  F60000
G1 X180.584 Y176.664 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X183.631 Y176.664 E.09458
G1 X183.631 Y175.787 E.02722
G1 X182.679 Y175.787 E.02955
G1 X182.679 Y174.91 E.02722
G1 X183.631 Y174.91 E.02955
G1 X183.631 Y174.033 E.02722
G1 X182.679 Y174.033 E.02955
G1 X182.679 Y173.156 E.02722
G1 X183.631 Y173.156 E.02955
G1 X183.631 Y172.279 E.02722
G1 X182.679 Y172.279 E.02955
G1 X182.679 Y171.402 E.02722
G1 X183.631 Y171.402 E.02955
G1 X183.631 Y170.525 E.02722
G1 X182.679 Y170.525 E.02955
G1 X182.679 Y169.648 E.02722
G1 X183.631 Y169.648 E.02955
G1 X183.631 Y168.771 E.02722
G1 X182.679 Y168.771 E.02955
G1 X182.679 Y167.894 E.02722
G1 X183.631 Y167.894 E.02955
G1 X183.631 Y167.017 E.02722
G1 X180.754 Y167.017 E.08932
G1 X180.754 Y166.139 E.02722
G1 X183.801 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X182.801 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I-.138 J-1.209 P1  F60000
G1 X161.21 Y168.602 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15661
M204 S8000
G1 X181.342 Y168.602 E.67465
G1 X181.342 Y175.398 E.22773
G1 X161.21 Y175.398 E.67465
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11986
M204 S5000
G1 X176.229 Y168.21 E.47838
G1 X176.629 Y168.21 E.01242
G1 F10730.417
G1 X177.029 Y168.21 E.01242
M73 P73 R3
G1 F9484.997
G1 X177.429 Y168.21 E.01242
G1 F8316.378
G1 X177.829 Y168.21 E.01242
G1 F7224.559
G1 X178.229 Y168.21 E.01242
G1 F6209.539
G1 X178.629 Y168.21 E.01242
G1 F5271.32
G1 X179.029 Y168.21 E.01242
G1 F4409.901
G1 X179.429 Y168.21 E.01242
G1 F3625.281
G1 X179.829 Y168.21 E.01242
G1 F2917.462
G1 X180.229 Y168.21 E.01242
G1 F2286.443
G1 X180.629 Y168.21 E.01242
G1 F1732.224
G1 X181.029 Y168.21 E.01242
G1 F1254.804
G1 X181.429 Y168.21 E.01242
G1 F854.185
G1 X181.735 Y168.21 E.00948
G1 F600
G1 X181.735 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X181.429 Y175.79 E.00948
G1 F1254.804
G1 X181.029 Y175.79 E.01242
G1 F1732.224
G1 X180.629 Y175.79 E.01242
G1 F2286.443
G1 X180.229 Y175.79 E.01242
G1 F2917.462
G1 X179.829 Y175.79 E.01242
G1 F3625.281
G1 X179.429 Y175.79 E.01242
G1 F4409.901
G1 X179.029 Y175.79 E.01242
G1 F5271.32
G1 X178.629 Y175.79 E.01242
G1 F6209.539
G1 X178.229 Y175.79 E.01242
G1 F7224.559
G1 X177.829 Y175.79 E.01242
G1 F8316.378
G1 X177.429 Y175.79 E.01242
G1 F9484.997
G1 X177.029 Y175.79 E.01242
G1 F10730.417
G1 X176.629 Y175.79 E.01242
G1 F11986
G1 X176.229 Y175.79 E.01242
G1 X160.818 Y175.79 E.47838
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15661
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X174.698 Y175.05 E.12861
G1 X168.598 Y168.95 E.28905
G1 X172.436 Y168.95 E.12861
G1 X178.536 Y175.05 E.28905
G1 X180.222 Y175.05 E.05651
G1 X180.222 Y172.898 E.0721
G1 X176.274 Y168.95 E.18708
G1 X180.112 Y168.95 E.12861
G1 X180.405 Y169.243 E.01388
M204 S10000
G1 X180.604 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X180.604 Y175.016 E.17712
G1 X180.961 Y175.016 E.01047
G1 X180.961 Y168.984 E.17712
G1 X180.664 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X180.961 Y168.984 E-.11275
G1 X180.961 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I.934 J-.78 P1  F60000
G1 X175.706 Y163.398 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15661
M204 S8000
G1 X161.21 Y163.398 E.48576
G1 X161.21 Y156.602 E.22773
G1 X175.706 Y156.602 E.48576
G1 X175.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X175.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11986
M204 S5000
G1 X160.818 Y163.79 E.46937
G1 X160.818 Y156.21 E.23529
G1 X171.939 Y156.21 E.3452
G1 X172.339 Y156.21 E.01242
G1 F10964.212
G1 X172.739 Y156.21 E.01242
G1 F9704.882
G1 X173.139 Y156.21 E.01242
G1 F8522.352
G1 X173.539 Y156.21 E.01242
G1 F7416.622
G1 X173.939 Y156.21 E.01242
G1 F6387.692
G1 X174.339 Y156.21 E.01242
G1 F5435.562
G1 X174.739 Y156.21 E.01242
G1 F4560.232
G1 X175.139 Y156.21 E.01242
G1 F3761.702
G1 X175.539 Y156.21 E.01242
G1 F3039.973
G1 X175.939 Y156.21 E.01242
G1 F2395.043
G1 X176.098 Y156.21 E.00494
G1 F2160
G1 X176.098 Y163.79 E.23529
G1 F2304.927
G1 X175.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X174.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I1.144 J.416 P1  F60000
G1 X175.292 Y162.984 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X175.292 Y157.076 E.20455
M204 S10000
G1 X175.061 Y160.061 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15661
M204 S8000
G1 X171.95 Y156.95 E.14743
G1 X168.112 Y156.95 E.12861
G1 X174.212 Y163.05 E.28905
G1 X170.374 Y163.05 E.12861
G1 X164.274 Y156.95 E.28905
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I.887 J.833 P1  F60000
G1 X172.451 Y151.398 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F15661
M204 S8000
G1 X161.21 Y151.398 E.37671
G1 X161.21 Y144.602 E.22773
G1 X172.451 Y144.602 E.37671
G1 X172.451 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X172.769 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11986
M204 S5000
G1 X160.818 Y151.79 E.37097
G1 X160.818 Y144.21 E.23529
G1 X170.769 Y144.21 E.30889
G1 X171.169 Y144.21 E.01242
G1 F11487.801
G1 X171.569 Y144.21 E.01242
G1 F10197.847
G1 X171.969 Y144.21 E.01242
G1 F8984.692
G1 X172.369 Y144.21 E.01242
G1 F7848.337
G1 X172.769 Y144.21 E.01242
G1 F6788.782
G1 X172.843 Y144.21 E.00231
G1 F6600
G1 X172.843 Y151.79 E.23529
G1 F6636.473
G1 X172.829 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X171.829 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.2 I1.213 J.092 P1  F60000
G1 X172.286 Y145.772 Z8.2
G1 Z7.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15661
M204 S8000
G1 X171.464 Y144.95 E.03895
G1 X167.626 Y144.95 E.12861
G1 X172.103 Y149.427 E.21215
G1 X172.103 Y151.05 E.05438
G1 X169.888 Y151.05 E.07424
G1 X163.788 Y144.95 E.28905
G1 X161.558 Y144.95 E.07474
G1 X161.558 Y146.558 E.05387
G1 X166.05 Y151.05 E.21286
G1 X162.212 Y151.05 E.12861
G1 X161.375 Y150.213 E.03966
; WIPE_START
G1 F18423.913
G1 X162.082 Y150.92 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z8.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 40/60
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
; OBJECT_ID: 15
G1 X181.139 Y165.584 F60000
G1 Z8
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X181.139 Y167.462 E.05827
G1 X182.017 Y167.462 E.02722
G1 X182.017 Y165.754 E.053
G1 X182.894 Y165.754 E.02722
G1 X182.894 Y177.432 E.3625
M204 S10000
G1 X182.017 Y177.432 F60000
G1 F4800
M204 S8000
G1 X182.017 Y176.538 E.02775
G1 X181.139 Y176.538 E.02722
G1 X181.139 Y177.432 E.02775
M204 S10000
G1 X189.385 Y177.262 F60000
; FEATURE: Support
G1 F9000
M204 S8000
G1 X186.886 Y177.262 E.0776
G1 X186.886 Y174.385 E.08931
G1 X189.385 Y174.385 E.0776
G1 X189.385 Y171.508 E.08931
G1 X186.886 Y171.508 E.0776
G1 X186.886 Y168.631 E.08931
G1 X189.385 Y168.631 E.0776
G1 X189.385 Y165.754 E.08931
G1 X186.886 Y165.754 E.0776
M204 S10000
G1 X186.402 Y165.754 F60000
; FEATURE: Support transition
G1 F3000
M204 S8000
G1 X186.402 Y177.263 E.35724
G1 X185.525 Y177.263 E.02722
G1 X185.525 Y165.754 E.35724
G1 X184.648 Y165.754 E.02722
G1 X184.648 Y177.263 E.35724
G1 X184.008 Y177.263 E.01985
G1 X184.008 Y165.754 E.35724
G1 X184.459 Y165.754 E.014
; COOLING_NODE: 0
; WIPE_START
G1 X184.008 Y165.754 E-.17134
G1 X184.008 Y166.303 E-.20866
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I-.122 J-1.211 P1  F60000
G1 X161.21 Y168.602 Z8.4
G1 Z8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X181.689 Y168.602 E.68626
G1 X181.689 Y175.398 E.22773
G1 X161.21 Y175.398 E.68626
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11989
M204 S5000
G1 X176.575 Y168.21 E.48913
G1 X176.975 Y168.21 E.01242
G1 F10730.417
G1 X177.375 Y168.21 E.01242
G1 F9484.997
G1 X177.775 Y168.21 E.01242
G1 F8316.378
G1 X178.175 Y168.21 E.01242
G1 F7224.559
G1 X178.575 Y168.21 E.01242
G1 F6209.539
G1 X178.975 Y168.21 E.01242
G1 F5271.32
G1 X179.375 Y168.21 E.01242
G1 F4409.901
G1 X179.775 Y168.21 E.01242
G1 F3625.281
G1 X180.175 Y168.21 E.01242
G1 F2917.462
G1 X180.575 Y168.21 E.01242
G1 F2286.443
G1 X180.975 Y168.21 E.01242
G1 F1732.224
G1 X181.375 Y168.21 E.01242
G1 F1254.804
G1 X181.775 Y168.21 E.01242
G1 F854.185
G1 X182.081 Y168.21 E.00948
G1 F600
G1 X182.081 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X181.775 Y175.79 E.00948
G1 F1254.804
M73 P74 R3
G1 X181.375 Y175.79 E.01242
G1 F1732.224
G1 X180.975 Y175.79 E.01242
G1 F2286.443
G1 X180.575 Y175.79 E.01242
G1 F2917.462
G1 X180.175 Y175.79 E.01242
G1 F3625.281
G1 X179.775 Y175.79 E.01242
G1 F4409.901
G1 X179.375 Y175.79 E.01242
G1 F5271.32
G1 X178.975 Y175.79 E.01242
G1 F6209.539
G1 X178.575 Y175.79 E.01242
G1 F7224.559
G1 X178.175 Y175.79 E.01242
G1 F8316.378
G1 X177.775 Y175.79 E.01242
G1 F9484.997
G1 X177.375 Y175.79 E.01242
G1 F10730.417
G1 X176.975 Y175.79 E.01242
G1 F11989
G1 X176.575 Y175.79 E.01242
G1 X160.818 Y175.79 E.48913
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I-.798 J.919 P1  F60000
G1 X162.395 Y168.767 Z8.4
G1 Z8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X173.726 Y168.95 E.28905
G1 X177.564 Y168.95 E.12861
G1 X171.464 Y175.05 E.28905
G1 X175.302 Y175.05 E.12861
G1 X180.568 Y169.783 E.24957
G1 X180.568 Y173.621 E.12861
G1 X178.957 Y175.233 E.07637
M204 S10000
G1 X180.95 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X180.95 Y175.016 E.17712
G1 X181.307 Y175.016 E.01047
G1 X181.307 Y168.984 E.17712
G1 X181.01 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X181.307 Y168.984 E-.11275
G1 X181.307 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I.923 J-.793 P1  F60000
G1 X175.906 Y163.398 Z8.4
G1 Z8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.49246
G1 X161.21 Y156.602 E.22773
G1 X175.906 Y156.602 E.49246
G1 X175.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X176.139 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11989
M204 S5000
G1 X160.818 Y163.79 E.47558
G1 X160.818 Y156.21 E.23529
G1 X172.139 Y156.21 E.35141
G1 X172.539 Y156.21 E.01242
G1 F10964.212
G1 X172.939 Y156.21 E.01242
G1 F9704.882
G1 X173.339 Y156.21 E.01242
G1 F8522.352
G1 X173.739 Y156.21 E.01242
G1 F7416.622
G1 X174.139 Y156.21 E.01242
G1 F6387.692
G1 X174.539 Y156.21 E.01242
G1 F5435.562
G1 X174.939 Y156.21 E.01242
G1 F4560.232
G1 X175.339 Y156.21 E.01242
G1 F3761.702
G1 X175.739 Y156.21 E.01242
G1 F3039.973
G1 X176.139 Y156.21 E.01242
G1 F2395.043
G1 X176.298 Y156.21 E.00494
G1 F2160
G1 X176.298 Y163.79 E.23529
G1 F2304.927
G1 X176.199 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X175.199 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I1.144 J.416 P1  F60000
G1 X175.492 Y162.984 Z8.4
G1 Z8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X175.492 Y157.076 E.20455
M204 S10000
G1 X171.767 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X175.078 Y159.922 E.15691
G1 X175.078 Y156.95 E.09958
G1 X174.212 Y156.95 E.02903
G1 X168.112 Y163.05 E.28905
G1 X164.274 Y163.05 E.12861
G1 X170.374 Y156.95 E.28905
G1 X166.536 Y156.95 E.12861
G1 X161.558 Y161.928 E.2359
G1 X161.558 Y158.09 E.12861
G1 X162.881 Y156.767 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 X162.174 Y157.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I.614 J1.051 P1  F60000
G1 X172.567 Y151.398 Z8.4
G1 Z8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.38057
G1 X161.21 Y144.602 E.22773
G1 X172.567 Y144.602 E.38057
G1 X172.567 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X172.884 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11989
M204 S5000
G1 X160.818 Y151.79 E.37456
G1 X160.818 Y144.21 E.23529
G1 X170.884 Y144.21 E.31248
G1 X171.284 Y144.21 E.01242
G1 F11487.801
G1 X171.684 Y144.21 E.01242
G1 F10197.847
G1 X172.084 Y144.21 E.01242
G1 F8984.692
G1 X172.484 Y144.21 E.01242
G1 F7848.337
G1 X172.884 Y144.21 E.01242
G1 F6788.782
G1 X172.959 Y144.21 E.00231
G1 F6600
G1 X172.959 Y151.79 E.23529
G1 F6636.473
G1 X172.944 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X171.944 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.4 I.19 J-1.202 P1  F60000
G1 X168.415 Y151.233 Z8.4
G1 Z8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X172.218 Y147.43 E.18024
G1 X172.218 Y144.95 E.08308
G1 X170.86 Y144.95 E.04553
G1 X164.76 Y151.05 E.28905
G1 X161.558 Y151.05 E.10731
G1 X161.558 Y150.414 E.0213
G1 X167.022 Y144.95 E.25893
G1 X163.184 Y144.95 E.12861
G1 X161.375 Y146.759 E.08573
; WIPE_START
G1 X162.082 Y146.052 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z8.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 41/60
; update layer progress
M73 L41
M991 S0 P40 ;notify layer change
; OBJECT_ID: 15
G1 X186.886 Y165.754 F60000
G1 Z8.2
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.0776
G1 X189.385 Y168.631 E.08931
G1 X186.886 Y168.631 E.0776
G1 X186.886 Y171.508 E.08931
G1 X189.385 Y171.508 E.0776
G1 X189.385 Y174.385 E.08931
G1 X186.886 Y174.385 E.0776
G1 X186.886 Y177.262 E.08931
G1 X189.385 Y177.262 E.0776
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I.093 J-1.213 P1  F60000
G1 X180.584 Y176.664 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X186.509 Y176.664 E.1839
G1 X186.509 Y175.787 E.02722
G1 X183.372 Y175.787 E.09736
G1 X183.372 Y174.91 E.02722
G1 X186.509 Y174.91 E.09736
G1 X186.509 Y174.033 E.02722
G1 X183.372 Y174.033 E.09736
G1 X183.372 Y173.156 E.02722
G1 X186.509 Y173.156 E.09736
G1 X186.509 Y172.279 E.02722
G1 X183.372 Y172.279 E.09736
G1 X183.372 Y171.402 E.02722
G1 X186.509 Y171.402 E.09736
G1 X186.509 Y170.525 E.02722
G1 X183.372 Y170.525 E.09736
G1 X183.372 Y169.648 E.02722
G1 X186.509 Y169.648 E.09736
G1 X186.509 Y168.771 E.02722
G1 X183.372 Y168.771 E.09736
G1 X183.372 Y167.894 E.02722
G1 X186.509 Y167.894 E.09736
G1 X186.509 Y167.017 E.02722
G1 X180.754 Y167.017 E.17863
G1 X180.754 Y166.139 E.02722
G1 X186.678 Y166.139 E.1839
; COOLING_NODE: 0
; WIPE_START
G1 X185.678 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I-.122 J-1.211 P1  F60000
G1 X161.21 Y168.602 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X182.035 Y168.602 E.69787
G1 X182.035 Y175.398 E.22773
G1 X161.21 Y175.398 E.69787
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11991
M204 S5000
G1 X176.922 Y168.21 E.49989
G1 X177.322 Y168.21 E.01242
G1 F10730.417
G1 X177.722 Y168.21 E.01242
G1 F9484.997
G1 X178.122 Y168.21 E.01242
G1 F8316.378
G1 X178.522 Y168.21 E.01242
G1 F7224.559
G1 X178.922 Y168.21 E.01242
G1 F6209.539
G1 X179.322 Y168.21 E.01242
G1 F5271.32
G1 X179.722 Y168.21 E.01242
G1 F4409.901
G1 X180.122 Y168.21 E.01242
G1 F3625.281
G1 X180.522 Y168.21 E.01242
G1 F2917.462
G1 X180.922 Y168.21 E.01242
G1 F2286.443
G1 X181.322 Y168.21 E.01242
G1 F1732.224
G1 X181.722 Y168.21 E.01242
G1 F1254.804
G1 X182.122 Y168.21 E.01242
G1 F854.185
G1 X182.427 Y168.21 E.00948
G1 F600
G1 X182.427 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X182.122 Y175.79 E.00948
G1 F1254.804
G1 X181.722 Y175.79 E.01242
G1 F1732.224
G1 X181.322 Y175.79 E.01242
G1 F2286.443
G1 X180.922 Y175.79 E.01242
G1 F2917.462
G1 X180.522 Y175.79 E.01242
G1 F3625.281
G1 X180.122 Y175.79 E.01242
G1 F4409.901
G1 X179.722 Y175.79 E.01242
G1 F5271.32
G1 X179.322 Y175.79 E.01242
G1 F6209.539
G1 X178.922 Y175.79 E.01242
G1 F7224.559
G1 X178.522 Y175.79 E.01242
G1 F8316.378
G1 X178.122 Y175.79 E.01242
G1 F9484.997
G1 X177.722 Y175.79 E.01242
G1 F10730.417
G1 X177.322 Y175.79 E.01242
G1 F11991
G1 X176.922 Y175.79 E.01242
G1 X160.818 Y175.79 E.49989
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X163.184 Y175.05 E.08573
M73 P75 R3
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X174.698 Y175.05 E.12861
G1 X168.598 Y168.95 E.28905
G1 X172.436 Y168.95 E.12861
G1 X178.536 Y175.05 E.28905
G1 X180.915 Y175.05 E.07973
G1 X180.915 Y173.591 E.04889
G1 X176.274 Y168.95 E.21992
G1 X180.112 Y168.95 E.12861
G1 X181.098 Y169.936 E.04671
M204 S10000
G1 X181.297 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X181.297 Y175.016 E.17712
G1 X181.653 Y175.016 E.01047
G1 X181.653 Y168.984 E.17712
G1 X181.357 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X181.653 Y168.984 E-.11275
G1 X181.653 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I.913 J-.805 P1  F60000
G1 X176.106 Y163.398 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.49917
G1 X161.21 Y156.602 E.22773
G1 X176.106 Y156.602 E.49917
G1 X176.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X176.339 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11991
M204 S5000
G1 X160.818 Y163.79 E.48178
G1 X160.818 Y156.21 E.23529
G1 X172.339 Y156.21 E.35762
G1 X172.739 Y156.21 E.01242
G1 F10964.212
G1 X173.139 Y156.21 E.01242
G1 F9704.882
G1 X173.539 Y156.21 E.01242
G1 F8522.352
G1 X173.939 Y156.21 E.01242
G1 F7416.622
G1 X174.339 Y156.21 E.01242
G1 F6387.692
G1 X174.739 Y156.21 E.01242
G1 F5435.562
G1 X175.139 Y156.21 E.01242
G1 F4560.232
G1 X175.539 Y156.21 E.01242
G1 F3761.702
G1 X175.939 Y156.21 E.01242
G1 F3039.973
G1 X176.339 Y156.21 E.01242
G1 F2395.043
G1 X176.498 Y156.21 E.00494
G1 F2160
G1 X176.498 Y163.79 E.23529
G1 F2304.927
G1 X176.399 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X175.399 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I1.144 J.416 P1  F60000
G1 X175.692 Y162.984 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X175.692 Y157.076 E.20455
M204 S10000
G1 X175.461 Y160.461 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.95 Y156.95 E.16639
G1 X168.112 Y156.95 E.12861
G1 X174.212 Y163.05 E.28905
G1 X170.374 Y163.05 E.12861
G1 X164.274 Y156.95 E.28905
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I.878 J.843 P1  F60000
G1 X172.682 Y151.398 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.38444
G1 X161.21 Y144.602 E.22773
G1 X172.682 Y144.602 E.38444
G1 X172.682 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X173 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11991
M204 S5000
G1 X160.818 Y151.79 E.37814
G1 X160.818 Y144.21 E.23529
G1 X171 Y144.21 E.31606
G1 X171.4 Y144.21 E.01242
G1 F11487.801
G1 X171.8 Y144.21 E.01242
G1 F10197.847
G1 X172.2 Y144.21 E.01242
G1 F8984.692
G1 X172.6 Y144.21 E.01242
G1 F7848.337
G1 X173 Y144.21 E.01242
G1 F6788.782
G1 X173.074 Y144.21 E.00231
G1 F6600
G1 X173.074 Y151.79 E.23529
G1 F6636.473
G1 X173.06 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X172.06 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.6 I1.213 J.096 P1  F60000
G1 X172.517 Y146.003 Z8.6
G1 Z8.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.464 Y144.95 E.04989
G1 X167.626 Y144.95 E.12861
G1 X172.334 Y149.658 E.2231
G1 X172.334 Y151.05 E.04664
G1 X169.888 Y151.05 E.08197
G1 X163.788 Y144.95 E.28905
G1 X161.558 Y144.95 E.07474
G1 X161.558 Y146.558 E.05387
G1 X166.05 Y151.05 E.21286
G1 X162.212 Y151.05 E.12861
G1 X161.375 Y150.213 E.03966
; WIPE_START
G1 X162.082 Y150.92 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z8.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 42/60
; update layer progress
M73 L42
M991 S0 P41 ;notify layer change
; OBJECT_ID: 15
G1 X181.139 Y165.584 F60000
G1 Z8.4
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X181.139 Y167.462 E.05827
G1 X182.017 Y167.462 E.02722
G1 X182.017 Y165.754 E.053
G1 X182.894 Y165.754 E.02722
G1 X182.894 Y167.631 E.05827
; WIPE_START
G1 X182.894 Y166.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I.261 J1.189 P1  F60000
G1 X186.886 Y165.754 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.0776
G1 X189.385 Y168.631 E.08931
G1 X186.886 Y168.631 E.0776
G1 X186.886 Y171.508 E.08931
G1 X189.385 Y171.508 E.0776
G1 X189.385 Y174.385 E.08931
G1 X186.886 Y174.385 E.0776
G1 X186.886 Y177.262 E.08931
G1 X189.385 Y177.262 E.0776
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I-.104 J-1.213 P1  F60000
G1 X186.402 Y177.432 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X186.402 Y165.754 E.3625
G1 X185.525 Y165.754 E.02722
G1 X185.525 Y177.263 E.35724
G1 X184.648 Y177.263 E.02722
G1 X184.648 Y165.754 E.35724
G1 X183.771 Y165.754 E.02722
G1 X183.771 Y177.263 E.35724
G1 X182.894 Y177.263 E.02722
G1 X182.894 Y176.538 E.02248
G1 X182.017 Y176.538 E.02722
G1 X182.017 Y177.263 E.02248
G1 X181.139 Y177.263 E.02722
G1 X181.139 Y176.369 E.02775
; COOLING_NODE: 0
; WIPE_START
G1 X181.139 Y177.263 E-.33966
G1 X181.246 Y177.263 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I.483 J-1.117 P1  F60000
G1 X161.21 Y168.602 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X182.382 Y168.602 E.70948
G1 X182.382 Y175.398 E.22773
G1 X161.21 Y175.398 E.70948
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11992
M204 S5000
G1 X177.268 Y168.21 E.51064
G1 X177.668 Y168.21 E.01242
G1 F10730.417
G1 X178.068 Y168.21 E.01242
G1 F9484.997
G1 X178.468 Y168.21 E.01242
G1 F8316.378
G1 X178.868 Y168.21 E.01242
G1 F7224.559
G1 X179.268 Y168.21 E.01242
G1 F6209.539
G1 X179.668 Y168.21 E.01242
G1 F5271.32
G1 X180.068 Y168.21 E.01242
G1 F4409.901
G1 X180.468 Y168.21 E.01242
G1 F3625.281
G1 X180.868 Y168.21 E.01242
G1 F2917.462
G1 X181.268 Y168.21 E.01242
G1 F2286.443
G1 X181.668 Y168.21 E.01242
G1 F1732.224
G1 X182.068 Y168.21 E.01242
G1 F1254.804
G1 X182.468 Y168.21 E.01242
G1 F854.185
G1 X182.774 Y168.21 E.00948
G1 F600
G1 X182.774 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X182.468 Y175.79 E.00948
G1 F1254.804
G1 X182.068 Y175.79 E.01242
G1 F1732.224
G1 X181.668 Y175.79 E.01242
G1 F2286.443
G1 X181.268 Y175.79 E.01242
G1 F2917.462
G1 X180.868 Y175.79 E.01242
G1 F3625.281
G1 X180.468 Y175.79 E.01242
G1 F4409.901
G1 X180.068 Y175.79 E.01242
G1 F5271.32
G1 X179.668 Y175.79 E.01242
G1 F6209.539
G1 X179.268 Y175.79 E.01242
G1 F7224.559
G1 X178.868 Y175.79 E.01242
G1 F8316.378
G1 X178.468 Y175.79 E.01242
G1 F9484.997
G1 X178.068 Y175.79 E.01242
G1 F10730.417
G1 X177.668 Y175.79 E.01242
G1 F11992
G1 X177.268 Y175.79 E.01242
G1 X160.818 Y175.79 E.51064
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I-.798 J.919 P1  F60000
G1 X162.395 Y168.767 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X173.726 Y168.95 E.28905
G1 X177.564 Y168.95 E.12861
G1 X171.464 Y175.05 E.28905
G1 X175.302 Y175.05 E.12861
G1 X181.261 Y169.091 E.28241
G1 X181.261 Y172.929 E.12861
G1 X178.957 Y175.233 E.1092
M204 S10000
G1 X181.643 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
M73 P76 R3
G1 X181.643 Y175.016 E.17712
G1 X182 Y175.016 E.01047
G1 X182 Y168.984 E.17712
G1 X181.703 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X182 Y168.984 E-.11275
G1 X182 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I.902 J-.817 P1  F60000
G1 X176.306 Y163.398 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.50587
G1 X161.21 Y156.602 E.22773
G1 X176.306 Y156.602 E.50587
G1 X176.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X176.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11992
M204 S5000
G1 X160.818 Y163.79 E.48799
G1 X160.818 Y156.21 E.23529
G1 X172.539 Y156.21 E.36383
G1 X172.939 Y156.21 E.01242
G1 F10964.212
G1 X173.339 Y156.21 E.01242
G1 F9704.882
G1 X173.739 Y156.21 E.01242
G1 F8522.352
G1 X174.139 Y156.21 E.01242
G1 F7416.622
G1 X174.539 Y156.21 E.01242
G1 F6387.692
G1 X174.939 Y156.21 E.01242
G1 F5435.562
G1 X175.339 Y156.21 E.01242
G1 F4560.232
G1 X175.739 Y156.21 E.01242
G1 F3761.702
G1 X176.139 Y156.21 E.01242
G1 F3039.973
G1 X176.539 Y156.21 E.01242
G1 F2395.043
G1 X176.698 Y156.21 E.00494
G1 F2160
G1 X176.698 Y163.79 E.23529
G1 F2304.927
G1 X176.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X175.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I1.144 J.416 P1  F60000
G1 X175.892 Y162.984 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X175.892 Y157.076 E.20455
M204 S10000
G1 X171.767 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X175.478 Y159.522 E.17587
G1 X175.478 Y156.95 E.08617
G1 X174.212 Y156.95 E.04244
G1 X168.112 Y163.05 E.28905
G1 X164.274 Y163.05 E.12861
G1 X170.374 Y156.95 E.28905
G1 X166.536 Y156.95 E.12861
G1 X161.558 Y161.928 E.2359
G1 X161.558 Y158.09 E.12861
G1 X162.881 Y156.767 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 X162.174 Y157.474 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I.604 J1.056 P1  F60000
G1 X172.798 Y151.398 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.38831
G1 X161.21 Y144.602 E.22773
G1 X172.798 Y144.602 E.38831
G1 X172.798 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X173.115 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11992
M204 S5000
G1 X160.818 Y151.79 E.38173
G1 X160.818 Y144.21 E.23529
G1 X171.115 Y144.21 E.31964
G1 X171.515 Y144.21 E.01242
G1 F11487.801
G1 X171.915 Y144.21 E.01242
G1 F10197.847
G1 X172.315 Y144.21 E.01242
G1 F8984.692
G1 X172.715 Y144.21 E.01242
G1 F7848.337
G1 X173.115 Y144.21 E.01242
G1 F6788.782
G1 X173.19 Y144.21 E.00231
G1 F6600
G1 X173.19 Y151.79 E.23529
G1 F6636.473
G1 X173.175 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X172.175 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z8.8 I1.205 J.169 P1  F60000
G1 X172.253 Y151.233 Z8.8
G1 Z8.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X172.449 Y151.037 E.0093
G1 X172.449 Y147.199 E.12861
G1 X168.598 Y151.05 E.1825
G1 X164.76 Y151.05 E.12861
G1 X170.86 Y144.95 E.28905
G1 X167.022 Y144.95 E.12861
G1 X161.558 Y150.414 E.25893
G1 X161.558 Y146.576 E.12861
G1 X163.367 Y144.767 E.08573
; WIPE_START
G1 X162.66 Y145.474 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z8.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 8.6
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 43/60
; update layer progress
M73 L43
M991 S0 P42 ;notify layer change
; OBJECT_ID: 15
G1 X186.886 Y165.754 F60000
G1 Z8.6
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.0776
G1 X189.385 Y168.631 E.08931
G1 X186.886 Y168.631 E.0776
G1 X186.886 Y171.508 E.08931
G1 X189.385 Y171.508 E.0776
G1 X189.385 Y174.385 E.08931
G1 X186.886 Y174.385 E.0776
G1 X186.886 Y177.262 E.08931
G1 X189.385 Y177.262 E.0776
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I.147 J-1.208 P1  F60000
G1 X183.461 Y176.664 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X186.508 Y176.664 E.09458
G1 X186.508 Y175.787 E.02722
G1 X184.065 Y175.787 E.07585
G1 X184.065 Y174.91 E.02722
G1 X186.508 Y174.91 E.07585
G1 X186.508 Y174.033 E.02722
G1 X184.065 Y174.033 E.07585
G1 X184.065 Y173.156 E.02722
G1 X186.508 Y173.156 E.07585
G1 X186.508 Y172.279 E.02722
G1 X184.065 Y172.279 E.07585
G1 X184.065 Y171.402 E.02722
G1 X186.508 Y171.402 E.07585
G1 X186.508 Y170.525 E.02722
G1 X184.065 Y170.525 E.07585
G1 X184.065 Y169.648 E.02722
G1 X186.508 Y169.648 E.07585
G1 X186.508 Y168.771 E.02722
G1 X184.065 Y168.771 E.07585
G1 X184.065 Y167.894 E.02722
G1 X186.508 Y167.894 E.07585
G1 X186.508 Y167.017 E.02722
G1 X183.631 Y167.017 E.08932
G1 X183.631 Y166.139 E.02722
G1 X186.678 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X185.678 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I-.122 J-1.211 P1  F60000
G1 X161.21 Y168.602 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X182.728 Y168.602 E.72109
G1 X182.728 Y175.398 E.22773
G1 X161.21 Y175.398 E.72109
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11994
M204 S5000
G1 X177.615 Y168.21 E.52139
G1 X178.015 Y168.21 E.01242
G1 F10730.417
G1 X178.415 Y168.21 E.01242
G1 F9484.997
G1 X178.815 Y168.21 E.01242
G1 F8316.378
G1 X179.215 Y168.21 E.01242
G1 F7224.559
G1 X179.615 Y168.21 E.01242
G1 F6209.539
G1 X180.015 Y168.21 E.01242
G1 F5271.32
G1 X180.415 Y168.21 E.01242
G1 F4409.901
G1 X180.815 Y168.21 E.01242
G1 F3625.281
G1 X181.215 Y168.21 E.01242
G1 F2917.462
G1 X181.615 Y168.21 E.01242
G1 F2286.443
G1 X182.015 Y168.21 E.01242
G1 F1732.224
G1 X182.415 Y168.21 E.01242
G1 F1254.804
G1 X182.815 Y168.21 E.01242
G1 F854.185
G1 X183.12 Y168.21 E.00948
G1 F600
G1 X183.12 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X182.815 Y175.79 E.00948
G1 F1254.804
G1 X182.415 Y175.79 E.01242
G1 F1732.224
G1 X182.015 Y175.79 E.01242
G1 F2286.443
G1 X181.615 Y175.79 E.01242
G1 F2917.462
G1 X181.215 Y175.79 E.01242
G1 F3625.281
G1 X180.815 Y175.79 E.01242
G1 F4409.901
G1 X180.415 Y175.79 E.01242
G1 F5271.32
G1 X180.015 Y175.79 E.01242
G1 F6209.539
G1 X179.615 Y175.79 E.01242
G1 F7224.559
G1 X179.215 Y175.79 E.01242
G1 F8316.378
G1 X178.815 Y175.79 E.01242
G1 F9484.997
G1 X178.415 Y175.79 E.01242
G1 F10730.417
G1 X178.015 Y175.79 E.01242
G1 F11994
G1 X177.615 Y175.79 E.01242
G1 X160.818 Y175.79 E.52139
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.266 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X174.698 Y175.05 E.12861
G1 X168.598 Y168.95 E.28905
G1 X172.436 Y168.95 E.12861
G1 X178.536 Y175.05 E.28905
G1 X181.608 Y175.05 E.10294
G1 X181.608 Y174.284 E.02567
G1 X176.274 Y168.95 E.25275
G1 X180.112 Y168.95 E.12861
G1 X181.791 Y170.629 E.07955
M204 S10000
G1 X181.989 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X181.989 Y175.016 E.17712
G1 X182.346 Y175.016 E.01047
G1 X182.346 Y168.984 E.17712
G1 X182.049 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X182.346 Y168.984 E-.11275
G1 X182.346 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I.892 J-.828 P1  F60000
G1 X176.506 Y163.398 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.51257
G1 X161.21 Y156.602 E.22773
G1 X176.506 Y156.602 E.51257
G1 X176.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X176.739 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11994
M204 S5000
G1 X160.818 Y163.79 E.4942
G1 X160.818 Y156.21 E.23529
G1 X172.739 Y156.21 E.37004
G1 X173.139 Y156.21 E.01242
G1 F10964.212
M73 P77 R3
G1 X173.539 Y156.21 E.01242
G1 F9704.882
G1 X173.939 Y156.21 E.01242
G1 F8522.352
G1 X174.339 Y156.21 E.01242
G1 F7416.622
G1 X174.739 Y156.21 E.01242
G1 F6387.692
G1 X175.139 Y156.21 E.01242
G1 F5435.562
G1 X175.539 Y156.21 E.01242
G1 F4560.232
G1 X175.939 Y156.21 E.01242
G1 F3761.702
G1 X176.339 Y156.21 E.01242
G1 F3039.973
G1 X176.739 Y156.21 E.01242
G1 F2395.043
G1 X176.898 Y156.21 E.00494
G1 F2160
G1 X176.898 Y163.79 E.23529
G1 F2304.927
G1 X176.799 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X175.799 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I1.144 J.416 P1  F60000
G1 X176.092 Y162.984 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X176.092 Y157.076 E.20455
M204 S10000
G1 X175.861 Y160.861 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.95 Y156.95 E.18534
G1 X168.112 Y156.95 E.12861
G1 X174.212 Y163.05 E.28905
G1 X170.374 Y163.05 E.12861
G1 X164.274 Y156.95 E.28905
G1 X161.558 Y156.95 E.09103
G1 X161.558 Y158.072 E.03759
G1 X166.536 Y163.05 E.2359
G1 X162.698 Y163.05 E.12861
G1 X161.375 Y161.727 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 X162.082 Y162.434 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I.869 J.852 P1  F60000
G1 X172.913 Y151.398 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.39218
G1 X161.21 Y144.602 E.22773
G1 X172.913 Y144.602 E.39218
G1 X172.913 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X173.231 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11994
M204 S5000
G1 X160.818 Y151.79 E.38531
G1 X160.818 Y144.21 E.23529
G1 X171.231 Y144.21 E.32323
G1 X171.631 Y144.21 E.01242
G1 F11487.801
G1 X172.031 Y144.21 E.01242
G1 F10197.847
G1 X172.431 Y144.21 E.01242
G1 F8984.692
G1 X172.831 Y144.21 E.01242
G1 F7848.337
G1 X173.231 Y144.21 E.01242
G1 F6788.782
G1 X173.305 Y144.21 E.00231
G1 F6600
G1 X173.305 Y151.79 E.23529
G1 F6636.473
G1 X173.291 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X172.291 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9 I1.213 J.1 P1  F60000
G1 X172.748 Y146.234 Z9
G1 Z8.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.464 Y144.95 E.06084
G1 X167.626 Y144.95 E.12861
G1 X172.565 Y149.889 E.23404
G1 X172.565 Y151.05 E.0389
G1 X169.888 Y151.05 E.08971
G1 X163.788 Y144.95 E.28905
G1 X161.558 Y144.95 E.07474
G1 X161.558 Y146.558 E.05387
G1 X166.05 Y151.05 E.21286
G1 X162.212 Y151.05 E.12861
G1 X161.375 Y150.213 E.03966
; WIPE_START
G1 X162.082 Y150.92 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z9 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 8.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 44/60
; update layer progress
M73 L44
M991 S0 P43 ;notify layer change
; OBJECT_ID: 15
G1 X186.886 Y165.754 F60000
G1 Z8.8
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.0776
G1 X189.385 Y168.631 E.08931
G1 X186.886 Y168.631 E.0776
G1 X186.886 Y171.508 E.08931
G1 X189.385 Y171.508 E.0776
G1 X189.385 Y174.385 E.08931
G1 X186.886 Y174.385 E.0776
G1 X186.886 Y177.262 E.08931
G1 X189.385 Y177.262 E.0776
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I-.104 J-1.213 P1  F60000
G1 X186.402 Y177.432 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X186.402 Y165.754 E.3625
G1 X185.525 Y165.754 E.02722
G1 X185.525 Y177.263 E.35724
G1 X184.648 Y177.263 E.02722
G1 X184.648 Y165.754 E.35724
G1 X183.771 Y165.754 E.02722
G1 X183.771 Y167.462 E.053
G3 X184.05 Y167.612 I.064 J.214 E.01092
G1 X184.184 Y167.612 E.00417
G1 X184.411 Y167.839 E.00999
G1 X184.411 Y176.161 E.25831
G1 X184.184 Y176.388 E.00999
G2 X183.9 Y176.538 I-.067 J.217 E.01108
G1 X183.771 Y176.538 E.004
G1 X183.771 Y177.432 E.02775
; COOLING_NODE: 0
; WIPE_START
G1 X183.771 Y176.538 E-.33966
G1 X183.877 Y176.538 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I.402 J-1.149 P1  F60000
G1 X161.21 Y168.602 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X183.074 Y168.602 E.73269
G1 X183.074 Y175.398 E.22773
G1 X161.21 Y175.398 E.73269
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11995
M204 S5000
G1 X177.961 Y168.21 E.53215
G1 X178.361 Y168.21 E.01242
G1 F10730.417
G1 X178.761 Y168.21 E.01242
G1 F9484.997
G1 X179.161 Y168.21 E.01242
G1 F8316.378
G1 X179.561 Y168.21 E.01242
G1 F7224.559
G1 X179.961 Y168.21 E.01242
G1 F6209.539
G1 X180.361 Y168.21 E.01242
G1 F5271.32
G1 X180.761 Y168.21 E.01242
G1 F4409.901
G1 X181.161 Y168.21 E.01242
G1 F3625.281
G1 X181.561 Y168.21 E.01242
G1 F2917.462
G1 X181.961 Y168.21 E.01242
G1 F2286.443
G1 X182.361 Y168.21 E.01242
G1 F1732.224
G1 X182.761 Y168.21 E.01242
G1 F1254.804
G1 X183.161 Y168.21 E.01242
G1 F854.185
G1 X183.467 Y168.21 E.00948
G1 F600
G1 X183.467 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X183.161 Y175.79 E.00948
G1 F1254.804
G1 X182.761 Y175.79 E.01242
G1 F1732.224
G1 X182.361 Y175.79 E.01242
G1 F2286.443
G1 X181.961 Y175.79 E.01242
G1 F2917.462
G1 X181.561 Y175.79 E.01242
G1 F3625.281
G1 X181.161 Y175.79 E.01242
G1 F4409.901
G1 X180.761 Y175.79 E.01242
G1 F5271.32
G1 X180.361 Y175.79 E.01242
G1 F6209.539
G1 X179.961 Y175.79 E.01242
G1 F7224.559
G1 X179.561 Y175.79 E.01242
G1 F8316.378
G1 X179.161 Y175.79 E.01242
G1 F9484.997
G1 X178.761 Y175.79 E.01242
G1 F10730.417
G1 X178.361 Y175.79 E.01242
G1 F11995
G1 X177.961 Y175.79 E.01242
G1 X160.818 Y175.79 E.53215
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I-.797 J.919 P1  F60000
G1 X162.395 Y168.767 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X173.726 Y168.95 E.28905
G1 X177.564 Y168.95 E.12861
G1 X171.464 Y175.05 E.28905
G1 X175.302 Y175.05 E.12861
G1 X181.402 Y168.95 E.28905
G1 X181.954 Y168.95 E.01852
G1 X181.954 Y172.236 E.1101
G1 X178.957 Y175.233 E.14203
M204 S10000
G1 X182.336 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X182.336 Y175.016 E.17712
G1 X182.693 Y175.016 E.01047
G1 X182.693 Y168.984 E.17712
G1 X182.396 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X182.693 Y168.984 E-.11275
G1 X182.693 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I.881 J-.839 P1  F60000
G1 X176.706 Y163.398 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.51927
G1 X161.21 Y156.602 E.22773
G1 X176.706 Y156.602 E.51927
G1 X176.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X176.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11995
M204 S5000
G1 X160.818 Y163.79 E.50041
G1 X160.818 Y156.21 E.23529
G1 X172.939 Y156.21 E.37625
G1 X173.339 Y156.21 E.01242
G1 F10964.212
G1 X173.739 Y156.21 E.01242
G1 F9704.882
G1 X174.139 Y156.21 E.01242
G1 F8522.352
G1 X174.539 Y156.21 E.01242
G1 F7416.622
G1 X174.939 Y156.21 E.01242
G1 F6387.692
G1 X175.339 Y156.21 E.01242
G1 F5435.562
G1 X175.739 Y156.21 E.01242
G1 F4560.232
G1 X176.139 Y156.21 E.01242
G1 F3761.702
G1 X176.539 Y156.21 E.01242
G1 F3039.973
G1 X176.939 Y156.21 E.01242
G1 F2395.043
G1 X177.098 Y156.21 E.00494
G1 F2160
G1 X177.098 Y163.79 E.23529
G1 F2304.927
G1 X176.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X175.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I1.144 J.416 P1  F60000
G1 X176.292 Y162.984 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X176.292 Y157.076 E.20455
M204 S10000
G1 X175.605 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X175.878 Y162.96 E.01294
G1 X175.878 Y159.122 E.12861
G1 X171.95 Y163.05 E.18614
G1 X168.112 Y163.05 E.12861
G1 X174.212 Y156.95 E.28905
G1 X170.374 Y156.95 E.12861
G1 X164.274 Y163.05 E.28905
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
M73 P78 R3
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I.597 J1.06 P1  F60000
G1 X173.029 Y151.398 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.39605
G1 X161.21 Y144.602 E.22773
G1 X173.029 Y144.602 E.39605
G1 X173.029 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X173.346 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11995
M204 S5000
G1 X160.818 Y151.79 E.38889
G1 X160.818 Y144.21 E.23529
G1 X171.346 Y144.21 E.32681
G1 X171.746 Y144.21 E.01242
G1 F11487.801
G1 X172.146 Y144.21 E.01242
G1 F10197.847
G1 X172.546 Y144.21 E.01242
G1 F8984.692
G1 X172.946 Y144.21 E.01242
G1 F7848.337
G1 X173.346 Y144.21 E.01242
G1 F6788.782
G1 X173.421 Y144.21 E.00231
G1 F6600
G1 X173.421 Y151.79 E.23529
G1 F6636.473
G1 X173.406 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X172.406 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.2 I1.174 J-.322 P1  F60000
G1 X172.253 Y151.233 Z9.2
G1 Z8.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X172.68 Y150.806 E.02024
G1 X172.68 Y146.968 E.12861
G1 X168.598 Y151.05 E.19344
G1 X164.76 Y151.05 E.12861
G1 X170.86 Y144.95 E.28905
G1 X167.022 Y144.95 E.12861
G1 X161.558 Y150.414 E.25893
G1 X161.558 Y146.576 E.12861
G1 X163.367 Y144.767 E.08573
; WIPE_START
G1 X162.66 Y145.474 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z9.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 9
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 45/60
; update layer progress
M73 L45
M991 S0 P44 ;notify layer change
; OBJECT_ID: 15
G1 X186.886 Y165.754 F60000
G1 Z9
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.0776
G1 X189.385 Y168.631 E.08931
G1 X186.886 Y168.631 E.0776
G1 X186.886 Y171.508 E.08931
G1 X189.385 Y171.508 E.0776
G1 X189.385 Y174.385 E.08931
G1 X186.886 Y174.385 E.0776
G1 X186.886 Y177.262 E.08931
G1 X189.385 Y177.262 E.0776
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I.147 J-1.208 P1  F60000
G1 X183.461 Y176.664 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X186.508 Y176.664 E.09458
G1 X186.508 Y175.787 E.02722
G1 X184.758 Y175.787 E.05434
G1 X184.758 Y174.91 E.02722
G1 X186.508 Y174.91 E.05434
G1 X186.508 Y174.033 E.02722
G1 X184.758 Y174.033 E.05434
G1 X184.758 Y173.156 E.02722
G1 X186.508 Y173.156 E.05434
G1 X186.508 Y172.279 E.02722
G1 X184.758 Y172.279 E.05434
G1 X184.758 Y171.402 E.02722
G1 X186.508 Y171.402 E.05434
G1 X186.508 Y170.525 E.02722
G1 X184.758 Y170.525 E.05434
G1 X184.758 Y169.648 E.02722
G1 X186.508 Y169.648 E.05434
G1 X186.508 Y168.771 E.02722
G1 X184.758 Y168.771 E.05434
G1 X184.758 Y167.894 E.02722
G1 X186.508 Y167.894 E.05434
G1 X186.508 Y167.017 E.02722
G1 X183.631 Y167.017 E.08932
G1 X183.631 Y166.139 E.02722
G1 X186.678 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X185.678 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I-.122 J-1.211 P1  F60000
G1 X161.21 Y168.602 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17595
M204 S8000
G1 X183.421 Y168.602 E.7443
G1 X183.421 Y175.398 E.22773
G1 X161.21 Y175.398 E.7443
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11996
M204 S5000
G1 X178.308 Y168.21 E.5429
G1 X178.708 Y168.21 E.01242
G1 F10730.417
G1 X179.108 Y168.21 E.01242
G1 F9484.997
G1 X179.508 Y168.21 E.01242
G1 F8316.378
G1 X179.908 Y168.21 E.01242
G1 F7224.559
G1 X180.308 Y168.21 E.01242
G1 F6209.539
G1 X180.708 Y168.21 E.01242
G1 F5271.32
G1 X181.108 Y168.21 E.01242
G1 F4409.901
G1 X181.508 Y168.21 E.01242
G1 F3625.281
G1 X181.908 Y168.21 E.01242
G1 F2917.462
G1 X182.308 Y168.21 E.01242
G1 F2286.443
G1 X182.708 Y168.21 E.01242
G1 F1732.224
G1 X183.108 Y168.21 E.01242
G1 F1254.804
G1 X183.508 Y168.21 E.01242
G1 F854.185
G1 X183.813 Y168.21 E.00948
G1 F600
G1 X183.813 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X183.508 Y175.79 E.00948
G1 F1254.804
G1 X183.108 Y175.79 E.01242
G1 F1732.224
G1 X182.708 Y175.79 E.01242
G1 F2286.443
G1 X182.308 Y175.79 E.01242
G1 F2917.462
G1 X181.908 Y175.79 E.01242
G1 F3625.281
G1 X181.508 Y175.79 E.01242
G1 F4409.901
G1 X181.108 Y175.79 E.01242
G1 F5271.32
G1 X180.708 Y175.79 E.01242
G1 F6209.539
G1 X180.308 Y175.79 E.01242
G1 F7224.559
G1 X179.908 Y175.79 E.01242
G1 F8316.378
G1 X179.508 Y175.79 E.01242
G1 F9484.997
G1 X179.108 Y175.79 E.01242
G1 F10730.417
G1 X178.708 Y175.79 E.01242
G1 F11996
G1 X178.308 Y175.79 E.01242
G1 X160.818 Y175.79 E.5429
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17595
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X174.698 Y175.05 E.12861
G1 X168.598 Y168.95 E.28905
G1 X172.436 Y168.95 E.12861
G1 X178.536 Y175.05 E.28905
G1 X182.301 Y175.05 E.12616
G1 X182.301 Y174.976 E.00245
G1 X176.274 Y168.95 E.28558
G1 X180.112 Y168.95 E.12861
G1 X182.484 Y171.322 E.11238
M204 S10000
G1 X182.682 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X182.682 Y175.016 E.17712
G1 X183.039 Y175.016 E.01047
G1 X183.039 Y168.984 E.17712
G1 X182.742 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X183.039 Y168.984 E-.11275
G1 X183.039 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I.871 J-.85 P1  F60000
G1 X176.906 Y163.398 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17595
M204 S8000
G1 X161.21 Y163.398 E.52597
G1 X161.21 Y156.602 E.22773
G1 X176.906 Y156.602 E.52597
G1 X176.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X177.139 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11996
M204 S5000
G1 X160.818 Y163.79 E.50662
G1 X160.818 Y156.21 E.23529
G1 X173.139 Y156.21 E.38245
G1 X173.539 Y156.21 E.01242
G1 F10964.212
G1 X173.939 Y156.21 E.01242
G1 F9704.882
G1 X174.339 Y156.21 E.01242
G1 F8522.352
G1 X174.739 Y156.21 E.01242
G1 F7416.622
G1 X175.139 Y156.21 E.01242
G1 F6387.692
G1 X175.539 Y156.21 E.01242
G1 F5435.562
G1 X175.939 Y156.21 E.01242
G1 F4560.232
G1 X176.339 Y156.21 E.01242
G1 F3761.702
G1 X176.739 Y156.21 E.01242
G1 F3039.973
G1 X177.139 Y156.21 E.01242
G1 F2395.043
G1 X177.298 Y156.21 E.00494
G1 F2160
G1 X177.298 Y163.79 E.23529
G1 F2304.927
G1 X177.199 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X176.199 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I1.144 J.416 P1  F60000
G1 X176.492 Y162.984 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X176.492 Y157.076 E.20455
M204 S10000
G1 X176.261 Y157.423 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17595
M204 S8000
G1 X175.788 Y156.95 E.02241
G1 X171.95 Y156.95 E.12861
G1 X176.078 Y161.078 E.19562
G1 X176.078 Y163.05 E.06607
G1 X174.212 Y163.05 E.06254
G1 X168.112 Y156.95 E.28905
G1 X164.274 Y156.95 E.12861
G1 X170.374 Y163.05 E.28905
G1 X166.536 Y163.05 E.12861
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I.867 J.854 P1  F60000
G1 X173.144 Y151.398 Z9.4
M73 P78 R2
G1 Z9
G1 E.4 F1800
; FEATURE: Inner wall
G1 F17595
M204 S8000
G1 X161.21 Y151.398 E.39992
G1 X161.21 Y144.602 E.22773
G1 X173.144 Y144.602 E.39992
G1 X173.144 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X173.462 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11996
M204 S5000
G1 X160.818 Y151.79 E.39248
G1 X160.818 Y144.21 E.23529
G1 X171.462 Y144.21 E.3304
G1 X171.862 Y144.21 E.01242
G1 F11487.801
G1 X172.262 Y144.21 E.01242
M73 P79 R2
G1 F10197.847
G1 X172.662 Y144.21 E.01242
G1 F8984.692
G1 X173.062 Y144.21 E.01242
G1 F7848.337
G1 X173.462 Y144.21 E.01242
G1 F6788.782
G1 X173.536 Y144.21 E.00231
G1 F6600
G1 X173.536 Y151.79 E.23529
G1 F6636.473
G1 X173.522 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X172.522 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.4 I1.213 J.104 P1  F60000
G1 X172.979 Y146.465 Z9.4
G1 Z9
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17595
M204 S8000
G1 X171.464 Y144.95 E.07178
G1 X167.626 Y144.95 E.12861
G1 X172.796 Y150.12 E.24499
G1 X172.796 Y151.05 E.03116
G1 X169.888 Y151.05 E.09745
G1 X163.788 Y144.95 E.28905
G1 X161.558 Y144.95 E.07474
G1 X161.558 Y146.558 E.05387
G1 X166.05 Y151.05 E.21286
G1 X162.212 Y151.05 E.12861
G1 X161.375 Y150.213 E.03966
; WIPE_START
G1 F18423.913
G1 X162.082 Y150.92 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z9.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 9.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 46/60
; update layer progress
M73 L46
M991 S0 P45 ;notify layer change
; OBJECT_ID: 15
G1 X183.771 Y167.631 F60000
G1 Z9.2
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X183.771 Y165.754 E.05827
G1 X184.648 Y165.754 E.02722
G1 X184.648 Y167.757 E.06217
; WIPE_START
G1 X184.648 Y166.757 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.6 I.498 J1.111 P1  F60000
G1 X186.886 Y165.754 Z9.6
G1 Z9.2
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X189.385 Y165.754 E.0776
G1 X189.385 Y168.631 E.08931
G1 X186.886 Y168.631 E.0776
G1 X186.886 Y171.508 E.08931
G1 X189.385 Y171.508 E.0776
G1 X189.385 Y174.385 E.08931
G1 X186.886 Y174.385 E.0776
G1 X186.886 Y177.262 E.08931
G1 X189.385 Y177.262 E.0776
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.6 I-.104 J-1.213 P1  F60000
G1 X186.402 Y177.432 Z9.6
G1 Z9.2
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X186.402 Y165.754 E.3625
G1 X185.525 Y165.754 E.02722
G1 X185.525 Y177.263 E.35724
G1 X184.648 Y177.263 E.02722
G1 X184.648 Y176.483 E.0242
G1 X184.592 Y176.538 E.00243
G1 X183.771 Y176.538 E.02551
G1 X183.771 Y177.432 E.02775
; COOLING_NODE: 0
; WIPE_START
G1 X183.771 Y176.538 E-.33966
G1 X183.877 Y176.538 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.6 I.402 J-1.149 P1  F60000
G1 X161.21 Y168.602 Z9.6
G1 Z9.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17370
M204 S8000
G1 X183.767 Y168.602 E.75591
G1 X183.767 Y175.398 E.22773
G1 X161.21 Y175.398 E.75591
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11997
M204 S5000
G1 X178.654 Y168.21 E.55365
G1 X179.054 Y168.21 E.01242
G1 F10730.417
G1 X179.454 Y168.21 E.01242
G1 F9484.997
G1 X179.854 Y168.21 E.01242
G1 F8316.378
G1 X180.254 Y168.21 E.01242
G1 F7224.559
G1 X180.654 Y168.21 E.01242
G1 F6209.539
G1 X181.054 Y168.21 E.01242
G1 F5271.32
G1 X181.454 Y168.21 E.01242
G1 F4409.901
G1 X181.854 Y168.21 E.01242
G1 F3625.281
G1 X182.254 Y168.21 E.01242
G1 F2917.462
G1 X182.654 Y168.21 E.01242
G1 F2286.443
G1 X183.054 Y168.21 E.01242
G1 F1732.224
G1 X183.454 Y168.21 E.01242
G1 F1254.804
G1 X183.854 Y168.21 E.01242
G1 F854.185
G1 X184.159 Y168.21 E.00948
G1 F600
G1 X184.159 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X183.854 Y175.79 E.00948
G1 F1254.804
G1 X183.454 Y175.79 E.01242
G1 F1732.224
G1 X183.054 Y175.79 E.01242
G1 F2286.443
G1 X182.654 Y175.79 E.01242
G1 F2917.462
G1 X182.254 Y175.79 E.01242
G1 F3625.281
G1 X181.854 Y175.79 E.01242
G1 F4409.901
G1 X181.454 Y175.79 E.01242
G1 F5271.32
G1 X181.054 Y175.79 E.01242
G1 F6209.539
G1 X180.654 Y175.79 E.01242
G1 F7224.559
G1 X180.254 Y175.79 E.01242
G1 F8316.378
G1 X179.854 Y175.79 E.01242
G1 F9484.997
G1 X179.454 Y175.79 E.01242
G1 F10730.417
G1 X179.054 Y175.79 E.01242
G1 F11997
G1 X178.654 Y175.79 E.01242
G1 X160.818 Y175.79 E.55365
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.6 I-.797 J.919 P1  F60000
G1 X162.395 Y168.767 Z9.6
G1 Z9.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17370
M204 S8000
G1 X161.558 Y169.604 E.03966
G1 X161.558 Y173.442 E.12861
G1 X166.05 Y168.95 E.21286
G1 X169.888 Y168.95 E.12861
G1 X163.788 Y175.05 E.28905
G1 X167.626 Y175.05 E.12861
G1 X173.726 Y168.95 E.28905
G1 X177.564 Y168.95 E.12861
G1 X171.464 Y175.05 E.28905
G1 X175.302 Y175.05 E.12861
G1 X181.402 Y168.95 E.28905
G1 X182.647 Y168.95 E.04173
G1 X182.647 Y171.543 E.08688
G1 X178.957 Y175.233 E.17487
M204 S10000
G1 X183.029 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X183.029 Y175.016 E.17712
G1 X183.385 Y175.016 E.01047
G1 X183.385 Y168.984 E.17712
G1 X183.089 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X183.385 Y168.984 E-.11275
G1 X183.385 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.6 I.861 J-.86 P1  F60000
G1 X177.106 Y163.398 Z9.6
G1 Z9.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17370
M204 S8000
G1 X161.21 Y163.398 E.53268
G1 X161.21 Y156.602 E.22773
G1 X177.106 Y156.602 E.53268
G1 X177.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X177.339 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11997
M204 S5000
G1 X160.818 Y163.79 E.51282
G1 X160.818 Y156.21 E.23529
G1 X173.339 Y156.21 E.38866
G1 X173.739 Y156.21 E.01242
G1 F10964.212
G1 X174.139 Y156.21 E.01242
G1 F9704.882
G1 X174.539 Y156.21 E.01242
G1 F8522.352
G1 X174.939 Y156.21 E.01242
G1 F7416.622
G1 X175.339 Y156.21 E.01242
G1 F6387.692
G1 X175.739 Y156.21 E.01242
G1 F5435.562
G1 X176.139 Y156.21 E.01242
G1 F4560.232
G1 X176.539 Y156.21 E.01242
G1 F3761.702
G1 X176.939 Y156.21 E.01242
G1 F3039.973
G1 X177.339 Y156.21 E.01242
G1 F2395.043
G1 X177.498 Y156.21 E.00494
G1 F2160
G1 X177.498 Y163.79 E.23529
G1 F2304.927
G1 X177.399 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X176.399 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.6 I1.144 J.416 P1  F60000
G1 X176.692 Y162.984 Z9.6
G1 Z9.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X176.692 Y157.076 E.20455
M204 S10000
G1 X175.605 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17370
M204 S8000
G1 X176.278 Y162.56 E.03189
G1 X176.278 Y158.722 E.12861
G1 X171.95 Y163.05 E.2051
G1 X168.112 Y163.05 E.12861
G1 X174.212 Y156.95 E.28905
G1 X170.374 Y156.95 E.12861
G1 X164.274 Y163.05 E.28905
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.6 I.588 J1.065 P1  F60000
G1 X173.26 Y151.398 Z9.6
G1 Z9.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F17370
M204 S8000
G1 X161.21 Y151.398 E.40379
G1 X161.21 Y144.602 E.22773
G1 X173.26 Y144.602 E.40379
G1 X173.26 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X173.577 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11997
M204 S5000
G1 X160.818 Y151.79 E.39606
G1 X160.818 Y144.21 E.23529
G1 X171.577 Y144.21 E.33398
G1 X171.977 Y144.21 E.01242
G1 F11487.801
G1 X172.377 Y144.21 E.01242
G1 F10197.847
G1 X172.777 Y144.21 E.01242
G1 F8984.692
G1 X173.177 Y144.21 E.01242
G1 F7848.337
G1 X173.577 Y144.21 E.01242
G1 F6788.782
G1 X173.652 Y144.21 E.00231
G1 F6600
G1 X173.652 Y151.79 E.23529
G1 F6636.473
G1 X173.637 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X172.637 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.6 I1.002 J-.691 P1  F60000
G1 X172.253 Y151.233 Z9.6
G1 Z9.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17370
M204 S8000
G1 X172.911 Y150.575 E.03119
G1 X172.911 Y146.737 E.12861
G1 X168.598 Y151.05 E.20439
G1 X164.76 Y151.05 E.12861
G1 X170.86 Y144.95 E.28905
G1 X167.022 Y144.95 E.12861
G1 X161.558 Y150.414 E.25893
G1 X161.558 Y146.576 E.12861
G1 X163.367 Y144.767 E.08573
; WIPE_START
G1 F18423.913
G1 X162.66 Y145.474 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z9.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 9.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 47/60
; update layer progress
M73 L47
M991 S0 P46 ;notify layer change
; OBJECT_ID: 15
G1 X186.886 Y165.754 F60000
G1 Z9.4
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
M73 P80 R2
G1 X189.385 Y165.754 E.0776
G1 X189.385 Y168.631 E.08931
G1 X186.886 Y168.631 E.0776
G1 X186.886 Y171.508 E.08931
G1 X189.385 Y171.508 E.0776
G1 X189.385 Y174.385 E.08931
G1 X186.886 Y174.385 E.0776
G1 X186.886 Y177.262 E.08931
G1 X189.385 Y177.262 E.0776
; WIPE_START
G1 X188.385 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.8 I.147 J-1.208 P1  F60000
G1 X183.461 Y176.664 Z9.8
G1 Z9.4
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X186.508 Y176.664 E.09458
G1 X186.508 Y175.787 E.02722
G1 X185.451 Y175.787 E.03284
G1 X185.451 Y174.91 E.02722
G1 X186.508 Y174.91 E.03284
G1 X186.508 Y174.033 E.02722
G1 X185.451 Y174.033 E.03284
G1 X185.451 Y173.156 E.02722
G1 X186.508 Y173.156 E.03284
G1 X186.508 Y172.279 E.02722
G1 X185.451 Y172.279 E.03284
G1 X185.451 Y171.402 E.02722
G1 X186.508 Y171.402 E.03284
G1 X186.508 Y170.525 E.02722
G1 X185.451 Y170.525 E.03284
G1 X185.451 Y169.648 E.02722
G1 X186.508 Y169.648 E.03284
G1 X186.508 Y168.771 E.02722
G1 X185.451 Y168.771 E.03284
G1 X185.451 Y167.894 E.02722
G1 X186.508 Y167.894 E.03284
G1 X186.508 Y167.017 E.02722
G1 X183.631 Y167.017 E.08932
G1 X183.631 Y166.139 E.02722
G1 X186.678 Y166.139 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X185.678 Y166.139 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.8 I-.122 J-1.211 P1  F60000
G1 X161.21 Y168.602 Z9.8
G1 Z9.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F16761
M204 S8000
G1 X184.114 Y168.602 E.76752
G1 X184.114 Y175.398 E.22773
G1 X161.21 Y175.398 E.76752
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11997
M204 S5000
G1 X179 Y168.21 E.5644
G1 X179.4 Y168.21 E.01242
G1 F10730.417
G1 X179.8 Y168.21 E.01242
G1 F9484.997
G1 X180.2 Y168.21 E.01242
G1 F8316.378
G1 X180.6 Y168.21 E.01242
G1 F7224.559
G1 X181 Y168.21 E.01242
G1 F6209.539
G1 X181.4 Y168.21 E.01242
G1 F5271.32
G1 X181.8 Y168.21 E.01242
G1 F4409.901
G1 X182.2 Y168.21 E.01242
G1 F3625.281
G1 X182.6 Y168.21 E.01242
G1 F2917.462
G1 X183 Y168.21 E.01242
G1 F2286.443
G1 X183.4 Y168.21 E.01242
G1 F1732.224
G1 X183.8 Y168.21 E.01242
G1 F1254.804
G1 X184.2 Y168.21 E.01242
G1 F854.185
G1 X184.506 Y168.21 E.00948
G1 F600
G1 X184.506 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X184.2 Y175.79 E.00948
G1 F1254.804
G1 X183.8 Y175.79 E.01242
G1 F1732.224
G1 X183.4 Y175.79 E.01242
G1 F2286.443
G1 X183 Y175.79 E.01242
G1 F2917.462
G1 X182.6 Y175.79 E.01242
G1 F3625.281
G1 X182.2 Y175.79 E.01242
G1 F4409.901
G1 X181.8 Y175.79 E.01242
G1 F5271.32
G1 X181.4 Y175.79 E.01242
G1 F6209.539
G1 X181 Y175.79 E.01242
G1 F7224.559
G1 X180.6 Y175.79 E.01242
G1 F8316.378
G1 X180.2 Y175.79 E.01242
G1 F9484.997
G1 X179.8 Y175.79 E.01242
G1 F10730.417
G1 X179.4 Y175.79 E.01242
G1 F11997
G1 X179 Y175.79 E.01242
G1 X160.818 Y175.79 E.5644
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.8 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z9.8
G1 Z9.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16761
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X174.698 Y175.05 E.12861
G1 X168.598 Y168.95 E.28905
G1 X172.436 Y168.95 E.12861
G1 X178.536 Y175.05 E.28905
G1 X182.374 Y175.05 E.12861
G1 X176.274 Y168.95 E.28905
G1 X180.112 Y168.95 E.12861
G1 X183.177 Y172.015 E.14521
M204 S10000
G1 X183.375 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X183.375 Y175.016 E.17712
G1 X183.732 Y175.016 E.01047
G1 X183.732 Y168.984 E.17712
G1 X183.435 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X183.732 Y168.984 E-.11275
G1 X183.732 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.8 I.851 J-.87 P1  F60000
G1 X177.306 Y163.398 Z9.8
G1 Z9.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F16761
M204 S8000
G1 X161.21 Y163.398 E.53938
G1 X161.21 Y156.602 E.22773
G1 X177.306 Y156.602 E.53938
G1 X177.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X177.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11997
M204 S5000
G1 X160.818 Y163.79 E.51903
G1 X160.818 Y156.21 E.23529
G1 X173.539 Y156.21 E.39487
G1 X173.939 Y156.21 E.01242
G1 F10964.212
G1 X174.339 Y156.21 E.01242
G1 F9704.882
G1 X174.739 Y156.21 E.01242
G1 F8522.352
G1 X175.139 Y156.21 E.01242
G1 F7416.622
G1 X175.539 Y156.21 E.01242
G1 F6387.692
G1 X175.939 Y156.21 E.01242
G1 F5435.562
G1 X176.339 Y156.21 E.01242
G1 F4560.232
G1 X176.739 Y156.21 E.01242
G1 F3761.702
G1 X177.139 Y156.21 E.01242
G1 F3039.973
G1 X177.539 Y156.21 E.01242
G1 F2395.043
G1 X177.698 Y156.21 E.00494
G1 F2160
G1 X177.698 Y163.79 E.23529
G1 F2304.927
G1 X177.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X176.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.8 I1.144 J.416 P1  F60000
G1 X176.892 Y162.984 Z9.8
G1 Z9.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X176.892 Y157.076 E.20455
M204 S10000
G1 X176.661 Y157.823 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16761
M204 S8000
G1 X175.788 Y156.95 E.04137
G1 X171.95 Y156.95 E.12861
G1 X176.478 Y161.478 E.21457
G1 X176.478 Y163.05 E.05266
G1 X174.212 Y163.05 E.07595
G1 X168.112 Y156.95 E.28905
G1 X164.274 Y156.95 E.12861
G1 X170.374 Y163.05 E.28905
G1 X166.536 Y163.05 E.12861
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.8 I.858 J.863 P1  F60000
G1 X173.375 Y151.398 Z9.8
G1 Z9.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F16761
M204 S8000
G1 X161.21 Y151.398 E.40766
G1 X161.21 Y144.602 E.22773
G1 X173.375 Y144.602 E.40766
G1 X173.375 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X173.693 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11997
M204 S5000
G1 X160.818 Y151.79 E.39965
G1 X160.818 Y144.21 E.23529
G1 X171.693 Y144.21 E.33757
G1 X172.093 Y144.21 E.01242
G1 F11487.801
G1 X172.493 Y144.21 E.01242
G1 F10197.847
G1 X172.893 Y144.21 E.01242
G1 F8984.692
G1 X173.293 Y144.21 E.01242
G1 F7848.337
G1 X173.693 Y144.21 E.01242
G1 F6788.782
G1 X173.767 Y144.21 E.00231
G1 F6600
G1 X173.767 Y151.79 E.23529
G1 F6636.473
G1 X173.753 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X172.753 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.8 I1.212 J.109 P1  F60000
G1 X173.21 Y146.696 Z9.8
G1 Z9.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16761
M204 S8000
G1 X171.464 Y144.95 E.08273
G1 X167.626 Y144.95 E.12861
G1 X173.027 Y150.351 E.25593
G1 X173.027 Y151.05 E.02342
G1 X169.888 Y151.05 E.10519
G1 X163.788 Y144.95 E.28905
G1 X161.558 Y144.95 E.07474
G1 X161.558 Y146.558 E.05387
G1 X166.05 Y151.05 E.21286
G1 X162.212 Y151.05 E.12861
G1 X161.375 Y150.213 E.03966
; WIPE_START
G1 F18423.913
G1 X162.082 Y150.92 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z9.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 9.6
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 48/60
; update layer progress
M73 L48
M991 S0 P47 ;notify layer change
; OBJECT_ID: 15
G1 X183.771 Y167.631 F60000
G1 Z9.6
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X183.771 Y165.754 E.05827
G1 X184.648 Y165.754 E.02722
G1 X184.648 Y167.462 E.053
G1 X185.285 Y167.462 E.01979
G2 X185.525 Y167.612 I.195 J-.045 E.00975
G1 X185.525 Y165.754 E.05766
G1 X186.402 Y165.754 E.02722
G1 X186.402 Y177.432 E.3625
M204 S10000
G1 X185.525 Y177.432 F60000
G1 F4800
M204 S8000
G1 X185.525 Y176.388 E.0324
G2 X185.285 Y176.538 I-.045 J.195 E.00975
G1 X184.648 Y176.538 E.01979
G1 X184.648 Y177.263 E.02248
G1 X183.771 Y177.263 E.02722
G1 X183.771 Y176.369 E.02775
; WIPE_START
G1 X183.771 Y177.263 E-.33966
G1 X183.877 Y177.263 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10 I0 J1.217 P1  F60000
G1 X189.385 Y177.262 Z10
G1 Z9.6
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X186.886 Y177.262 E.0776
G1 X186.886 Y174.385 E.08931
G1 X189.385 Y174.385 E.0776
G1 X189.385 Y171.508 E.08931
G1 X186.886 Y171.508 E.0776
G1 X186.886 Y168.631 E.08931
G1 X189.385 Y168.631 E.0776
G1 X189.385 Y165.754 E.08931
G1 X186.886 Y165.754 E.0776
; COOLING_NODE: 0
; WIPE_START
M73 P81 R2
G1 X187.886 Y165.754 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10 I-.129 J-1.21 P1  F60000
G1 X161.21 Y168.602 Z10
G1 Z9.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F16141
M204 S8000
G1 X184.46 Y168.602 E.77913
G1 X184.46 Y175.398 E.22773
G1 X161.21 Y175.398 E.77913
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11998
M204 S5000
G1 X179.347 Y168.21 E.57516
G1 X179.747 Y168.21 E.01242
G1 F10730.417
G1 X180.147 Y168.21 E.01242
G1 F9484.997
G1 X180.547 Y168.21 E.01242
G1 F8316.378
G1 X180.947 Y168.21 E.01242
G1 F7224.559
G1 X181.347 Y168.21 E.01242
G1 F6209.539
G1 X181.747 Y168.21 E.01242
G1 F5271.32
G1 X182.147 Y168.21 E.01242
G1 F4409.901
G1 X182.547 Y168.21 E.01242
G1 F3625.281
G1 X182.947 Y168.21 E.01242
G1 F2917.462
G1 X183.347 Y168.21 E.01242
G1 F2286.443
G1 X183.747 Y168.21 E.01242
G1 F1732.224
G1 X184.147 Y168.21 E.01242
G1 F1254.804
G1 X184.547 Y168.21 E.01242
G1 F854.185
G1 X184.852 Y168.21 E.00948
G1 F600
G1 X184.852 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X184.547 Y175.79 E.00948
G1 F1254.804
G1 X184.147 Y175.79 E.01242
G1 F1732.224
G1 X183.747 Y175.79 E.01242
G1 F2286.443
G1 X183.347 Y175.79 E.01242
G1 F2917.462
G1 X182.947 Y175.79 E.01242
G1 F3625.281
G1 X182.547 Y175.79 E.01242
G1 F4409.901
G1 X182.147 Y175.79 E.01242
G1 F5271.32
G1 X181.747 Y175.79 E.01242
G1 F6209.539
G1 X181.347 Y175.79 E.01242
G1 F7224.559
G1 X180.947 Y175.79 E.01242
G1 F8316.378
G1 X180.547 Y175.79 E.01242
G1 F9484.997
G1 X180.147 Y175.79 E.01242
G1 F10730.417
G1 X179.747 Y175.79 E.01242
G1 F11998
G1 X179.347 Y175.79 E.01242
G1 X160.818 Y175.79 E.57516
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10 I-1.168 J-.34 P1  F60000
G1 X161.375 Y169.787 Z10
G1 Z9.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16141
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X173.726 Y168.95 E.12861
G1 X167.626 Y175.05 E.28905
G1 X171.464 Y175.05 E.12861
G1 X177.564 Y168.95 E.28905
G1 X181.402 Y168.95 E.12861
G1 X175.302 Y175.05 E.28905
G1 X179.14 Y175.05 E.12861
G1 X183.34 Y170.85 E.19902
G1 X183.34 Y174.688 E.12861
G1 X182.795 Y175.233 E.02582
M204 S10000
G1 X183.722 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X183.722 Y175.016 E.17712
G1 X184.078 Y175.016 E.01047
G1 X184.078 Y168.984 E.17712
G1 X183.782 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X184.078 Y168.984 E-.11275
G1 X184.078 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10 I.841 J-.879 P1  F60000
G1 X177.506 Y163.398 Z10
G1 Z9.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F16141
M204 S8000
G1 X161.21 Y163.398 E.54608
G1 X161.21 Y156.602 E.22773
G1 X177.506 Y156.602 E.54608
G1 X177.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X177.739 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11998
M204 S5000
G1 X160.818 Y163.79 E.52524
G1 X160.818 Y156.21 E.23529
G1 X173.739 Y156.21 E.40108
G1 X174.139 Y156.21 E.01242
G1 F10964.212
G1 X174.539 Y156.21 E.01242
G1 F9704.882
G1 X174.939 Y156.21 E.01242
G1 F8522.352
G1 X175.339 Y156.21 E.01242
G1 F7416.622
G1 X175.739 Y156.21 E.01242
G1 F6387.692
G1 X176.139 Y156.21 E.01242
G1 F5435.562
G1 X176.539 Y156.21 E.01242
G1 F4560.232
G1 X176.939 Y156.21 E.01242
G1 F3761.702
G1 X177.339 Y156.21 E.01242
G1 F3039.973
G1 X177.739 Y156.21 E.01242
G1 F2395.043
G1 X177.898 Y156.21 E.00494
G1 F2160
G1 X177.898 Y163.79 E.23529
G1 F2304.927
G1 X177.799 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X176.799 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10 I1.144 J.416 P1  F60000
G1 X177.092 Y162.984 Z10
G1 Z9.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X177.092 Y157.076 E.20455
M204 S10000
G1 X175.605 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16141
M204 S8000
G1 X176.678 Y162.16 E.05085
G1 X176.678 Y158.322 E.12861
G1 X171.95 Y163.05 E.22405
G1 X168.112 Y163.05 E.12861
G1 X174.212 Y156.95 E.28905
G1 X170.374 Y156.95 E.12861
G1 X164.274 Y163.05 E.28905
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10 I.579 J1.071 P1  F60000
G1 X173.49 Y151.398 Z10
G1 Z9.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F16141
M204 S8000
G1 X161.21 Y151.398 E.41153
G1 X161.21 Y144.602 E.22773
G1 X173.49 Y144.602 E.41153
G1 X173.49 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X173.808 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11998
M204 S5000
G1 X160.818 Y151.79 E.40323
G1 X160.818 Y144.21 E.23529
G1 X171.808 Y144.21 E.34115
G1 X172.208 Y144.21 E.01242
G1 F11487.801
G1 X172.608 Y144.21 E.01242
G1 F10197.847
G1 X173.008 Y144.21 E.01242
G1 F8984.692
G1 X173.408 Y144.21 E.01242
G1 F7848.337
G1 X173.808 Y144.21 E.01242
G1 F6788.782
G1 X173.883 Y144.21 E.00231
G1 F6600
G1 X173.883 Y151.79 E.23529
G1 F6636.473
G1 X173.868 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X172.868 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10 I.817 J-.902 P1  F60000
G1 X172.253 Y151.233 Z10
G1 Z9.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16141
M204 S8000
G1 X173.142 Y150.344 E.04213
G1 X173.142 Y146.506 E.12861
G1 X168.598 Y151.05 E.21533
G1 X164.76 Y151.05 E.12861
G1 X170.86 Y144.95 E.28905
G1 X167.022 Y144.95 E.12861
G1 X161.558 Y150.414 E.25893
G1 X161.558 Y146.576 E.12861
G1 X163.367 Y144.767 E.08573
; WIPE_START
G1 F18423.913
G1 X162.66 Y145.474 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z10 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

; CHANGE_LAYER
; Z_HEIGHT: 9.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 49/60
; update layer progress
M73 L49
M991 S0 P48 ;notify layer change
; OBJECT_ID: 15
G1 X186.678 Y166.139 F60000
G1 Z9.8
G1 E.4 F1800
M106 S255
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X183.631 Y166.139 E.09458
G1 X183.631 Y167.017 E.02722
G1 X186.508 Y167.017 E.08932
G1 X186.508 Y167.894 E.02722
G1 X186.143 Y167.894 E.01133
G1 X186.143 Y168.771 E.02722
G1 X186.508 Y168.771 E.01133
G1 X186.508 Y169.648 E.02722
G1 X186.143 Y169.648 E.01133
G1 X186.143 Y170.525 E.02722
G1 X186.508 Y170.525 E.01133
G1 X186.508 Y171.402 E.02722
G1 X186.143 Y171.402 E.01133
G1 X186.143 Y172.279 E.02722
G1 X186.508 Y172.279 E.01133
G1 X186.508 Y173.156 E.02722
G1 X186.143 Y173.156 E.01133
G1 X186.143 Y174.033 E.02722
G1 X186.508 Y174.033 E.01133
G1 X186.508 Y174.91 E.02722
G1 X186.143 Y174.91 E.01133
G1 X186.143 Y175.787 E.02722
G1 X186.508 Y175.787 E.01133
G1 X186.508 Y176.664 E.02722
G1 X183.461 Y176.664 E.09458
; WIPE_START
G1 X184.461 Y176.664 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.2 I-.152 J1.207 P1  F60000
G1 X189.222 Y177.263 Z10.2
G1 Z9.8
G1 E.4 F1800
; FEATURE: Support transition
G1 F3000
M204 S8000
G1 X189.386 Y177.263 E.00509
G1 X189.386 Y165.754 E.35724
G1 X189.033 Y165.754 E.01094
G1 X189.033 Y177.263 E.35724
G1 X188.156 Y177.263 E.02722
G1 X188.156 Y165.754 E.35724
G1 X187.279 Y165.754 E.02722
G1 X187.279 Y177.263 E.35724
G1 X186.885 Y177.263 E.01222
G1 X186.885 Y165.754 E.35724
G1 X187.09 Y165.754 E.00636
; COOLING_NODE: 0
; WIPE_START
G1 X186.885 Y165.754 E-.07792
G1 X186.885 Y166.549 E-.30208
; WIPE_END
M73 P82 R2
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.2 I-.097 J-1.213 P1  F60000
G1 X161.21 Y168.602 Z10.2
G1 Z9.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X184.807 Y168.602 E.79074
G1 X184.807 Y175.398 E.22773
G1 X161.21 Y175.398 E.79074
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11998
M204 S5000
G1 X179.693 Y168.21 E.58591
G1 X180.093 Y168.21 E.01242
G1 F10730.417
G1 X180.493 Y168.21 E.01242
G1 F9484.997
G1 X180.893 Y168.21 E.01242
G1 F8316.378
G1 X181.293 Y168.21 E.01242
G1 F7224.559
G1 X181.693 Y168.21 E.01242
G1 F6209.539
G1 X182.093 Y168.21 E.01242
G1 F5271.32
G1 X182.493 Y168.21 E.01242
G1 F4409.901
G1 X182.893 Y168.21 E.01242
G1 F3625.281
G1 X183.293 Y168.21 E.01242
G1 F2917.462
G1 X183.693 Y168.21 E.01242
G1 F2286.443
G1 X184.093 Y168.21 E.01242
G1 F1732.224
G1 X184.493 Y168.21 E.01242
G1 F1254.804
G1 X184.893 Y168.21 E.01242
G1 F854.185
G1 X185.199 Y168.21 E.00948
G1 F600
G1 X185.199 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X184.893 Y175.79 E.00948
G1 F1254.804
G1 X184.493 Y175.79 E.01242
G1 F1732.224
G1 X184.093 Y175.79 E.01242
G1 F2286.443
G1 X183.693 Y175.79 E.01242
G1 F2917.462
G1 X183.293 Y175.79 E.01242
G1 F3625.281
G1 X182.893 Y175.79 E.01242
G1 F4409.901
G1 X182.493 Y175.79 E.01242
G1 F5271.32
G1 X182.093 Y175.79 E.01242
G1 F6209.539
G1 X181.693 Y175.79 E.01242
G1 F7224.559
G1 X181.293 Y175.79 E.01242
G1 F8316.378
G1 X180.893 Y175.79 E.01242
G1 F9484.997
G1 X180.493 Y175.79 E.01242
G1 F10730.417
G1 X180.093 Y175.79 E.01242
G1 F11998
G1 X179.693 Y175.79 E.01242
G1 X160.818 Y175.79 E.58591
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.2 I-1.212 J-.108 P1  F60000
G1 X161.375 Y173.241 Z10.2
G1 Z9.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X163.184 Y175.05 E.08573
G1 X167.022 Y175.05 E.12861
G1 X161.558 Y169.586 E.25893
G1 X161.558 Y168.95 E.0213
G1 X164.76 Y168.95 E.10731
G1 X170.86 Y175.05 E.28905
G1 X174.698 Y175.05 E.12861
G1 X168.598 Y168.95 E.28905
G1 X172.436 Y168.95 E.12861
G1 X178.536 Y175.05 E.28905
G1 X182.374 Y175.05 E.12861
G1 X176.274 Y168.95 E.28905
G1 X180.112 Y168.95 E.12861
G1 X183.869 Y172.707 E.17805
M204 S10000
G1 X184.068 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X184.068 Y175.016 E.17712
G1 X184.425 Y175.016 E.01047
G1 X184.425 Y168.984 E.17712
G1 X184.128 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X184.425 Y168.984 E-.11275
G1 X184.425 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.2 I.832 J-.888 P1  F60000
G1 X177.706 Y163.398 Z10.2
G1 Z9.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.55278
G1 X161.21 Y156.602 E.22773
G1 X177.706 Y156.602 E.55278
G1 X177.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X177.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11998
M204 S5000
G1 X160.818 Y163.79 E.53145
G1 X160.818 Y156.21 E.23529
G1 X173.939 Y156.21 E.40729
G1 X174.339 Y156.21 E.01242
G1 F10964.212
G1 X174.739 Y156.21 E.01242
G1 F9704.882
G1 X175.139 Y156.21 E.01242
G1 F8522.352
G1 X175.539 Y156.21 E.01242
G1 F7416.622
G1 X175.939 Y156.21 E.01242
G1 F6387.692
G1 X176.339 Y156.21 E.01242
G1 F5435.562
G1 X176.739 Y156.21 E.01242
G1 F4560.232
G1 X177.139 Y156.21 E.01242
G1 F3761.702
G1 X177.539 Y156.21 E.01242
G1 F3039.973
G1 X177.939 Y156.21 E.01242
G1 F2395.043
G1 X178.098 Y156.21 E.00494
G1 F2160
G1 X178.098 Y163.79 E.23529
G1 F2304.927
G1 X177.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X176.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.2 I1.144 J.416 P1  F60000
G1 X177.292 Y162.984 Z10.2
G1 Z9.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X177.292 Y157.076 E.20455
M204 S10000
G1 X177.061 Y158.223 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X175.788 Y156.95 E.06033
G1 X171.95 Y156.95 E.12861
G1 X176.878 Y161.878 E.23353
G1 X176.878 Y163.05 E.03926
G1 X174.212 Y163.05 E.08935
G1 X168.112 Y156.95 E.28905
G1 X164.274 Y156.95 E.12861
G1 X170.374 Y163.05 E.28905
G1 X166.536 Y163.05 E.12861
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.2 I.849 J.872 P1  F60000
G1 X173.606 Y151.398 Z10.2
G1 Z9.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.4154
G1 X161.21 Y144.602 E.22773
G1 X173.606 Y144.602 E.4154
G1 X173.606 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X173.924 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11998
M204 S5000
G1 X160.818 Y151.79 E.40682
G1 X160.818 Y144.21 E.23529
G1 X171.924 Y144.21 E.34473
G1 X172.324 Y144.21 E.01242
G1 F11487.801
G1 X172.724 Y144.21 E.01242
G1 F10197.847
G1 X173.124 Y144.21 E.01242
G1 F8984.692
G1 X173.524 Y144.21 E.01242
G1 F7848.337
G1 X173.924 Y144.21 E.01242
G1 F6788.782
G1 X173.998 Y144.21 E.00231
G1 F6600
G1 X173.998 Y151.79 E.23529
G1 F6636.473
G1 X173.984 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X172.984 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.2 I1.212 J.114 P1  F60000
G1 X173.441 Y146.927 Z10.2
G1 Z9.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.464 Y144.95 E.09367
G1 X167.626 Y144.95 E.12861
G1 X173.258 Y150.582 E.26688
G1 X173.258 Y151.05 E.01568
G1 X169.888 Y151.05 E.11293
G1 X163.788 Y144.95 E.28905
G1 X161.558 Y144.95 E.07474
G1 X161.558 Y146.558 E.05387
G1 X166.05 Y151.05 E.21286
G1 X162.212 Y151.05 E.12861
G1 X161.375 Y150.213 E.03966
; WIPE_START
G1 X162.082 Y150.92 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z10.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 10
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 50/60
; update layer progress
M73 L50
M991 S0 P49 ;notify layer change
; OBJECT_ID: 15
G1 X183.771 Y165.584 F60000
G1 Z10
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X183.771 Y167.462 E.05828
G1 X184.648 Y167.462 E.02722
G1 X184.648 Y165.754 E.05301
G1 X185.525 Y165.754 E.02722
G1 X185.525 Y167.631 E.05828
; WIPE_START
G1 X185.525 Y166.631 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.4 I-1.198 J-.216 P1  F60000
G1 X183.771 Y176.369 Z10.4
G1 Z10
G1 E.4 F1800
G1 F4800
M204 S8000
G1 X183.771 Y177.263 E.02775
G1 X184.648 Y177.263 E.02722
G1 X184.648 Y176.538 E.02248
G1 X185.525 Y176.538 E.02722
G1 X185.525 Y177.263 E.02248
G1 X186.402 Y177.263 E.02722
G1 X186.402 Y165.754 E.35724
G1 X187.279 Y165.754 E.02722
G1 X187.279 Y177.263 E.35724
G1 X188.156 Y177.263 E.02722
G1 X188.156 Y165.754 E.35724
G1 X189.033 Y165.754 E.02722
G1 X189.033 Y177.432 E.36251
; COOLING_NODE: 0
; WIPE_START
G1 X189.033 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.4 I.33 J-1.171 P1  F60000
G1 X161.21 Y168.602 Z10.4
G1 Z10
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X185.153 Y168.602 E.80234
G1 X185.153 Y175.398 E.22773
G1 X161.21 Y175.398 E.80234
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X180.04 Y168.21 E.59666
G1 X180.44 Y168.21 E.01242
G1 F10730.417
G1 X180.84 Y168.21 E.01242
G1 F9484.997
G1 X181.24 Y168.21 E.01242
G1 F8316.378
G1 X181.64 Y168.21 E.01242
G1 F7224.559
G1 X182.04 Y168.21 E.01242
G1 F6209.539
G1 X182.44 Y168.21 E.01242
G1 F5271.32
G1 X182.84 Y168.21 E.01242
G1 F4409.901
G1 X183.24 Y168.21 E.01242
G1 F3625.281
G1 X183.64 Y168.21 E.01242
G1 F2917.462
M73 P83 R2
G1 X184.04 Y168.21 E.01242
G1 F2286.443
G1 X184.44 Y168.21 E.01242
G1 F1732.224
G1 X184.84 Y168.21 E.01242
G1 F1254.804
G1 X185.24 Y168.21 E.01242
G1 F854.185
G1 X185.545 Y168.21 E.00948
G1 F600
G1 X185.545 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X185.24 Y175.79 E.00948
G1 F1254.804
G1 X184.84 Y175.79 E.01242
G1 F1732.224
G1 X184.44 Y175.79 E.01242
G1 F2286.443
G1 X184.04 Y175.79 E.01242
G1 F2917.462
G1 X183.64 Y175.79 E.01242
G1 F3625.281
G1 X183.24 Y175.79 E.01242
G1 F4409.901
G1 X182.84 Y175.79 E.01242
G1 F5271.32
G1 X182.44 Y175.79 E.01242
G1 F6209.539
G1 X182.04 Y175.79 E.01242
G1 F7224.559
G1 X181.64 Y175.79 E.01242
G1 F8316.378
G1 X181.24 Y175.79 E.01242
G1 F9484.997
G1 X180.84 Y175.79 E.01242
G1 F10730.417
G1 X180.44 Y175.79 E.01242
G1 F11999
G1 X180.04 Y175.79 E.01242
G1 X160.818 Y175.79 E.59666
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.4 I-1.168 J-.34 P1  F60000
G1 X161.375 Y169.787 Z10.4
G1 Z10
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X173.726 Y168.95 E.12861
G1 X167.626 Y175.05 E.28905
G1 X171.464 Y175.05 E.12861
G1 X177.564 Y168.95 E.28905
G1 X181.402 Y168.95 E.12861
G1 X175.302 Y175.05 E.28905
G1 X179.14 Y175.05 E.12861
G1 X184.033 Y170.157 E.23185
G1 X184.033 Y173.995 E.12861
G1 X182.795 Y175.233 E.05865
M204 S10000
G1 X184.414 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X184.414 Y175.016 E.17712
G1 X184.771 Y175.016 E.01047
G1 X184.771 Y168.984 E.17712
G1 X184.474 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X184.771 Y168.984 E-.11275
G1 X184.771 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.4 I.822 J-.897 P1  F60000
G1 X177.906 Y163.398 Z10.4
G1 Z10
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.55948
G1 X161.21 Y156.602 E.22773
G1 X177.906 Y156.602 E.55948
G1 X177.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X178.139 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X160.818 Y163.79 E.53766
G1 X160.818 Y156.21 E.23529
G1 X174.139 Y156.21 E.41349
G1 X174.539 Y156.21 E.01242
G1 F10964.212
G1 X174.939 Y156.21 E.01242
G1 F9704.882
G1 X175.339 Y156.21 E.01242
G1 F8522.352
G1 X175.739 Y156.21 E.01242
G1 F7416.622
G1 X176.139 Y156.21 E.01242
G1 F6387.692
G1 X176.539 Y156.21 E.01242
G1 F5435.562
G1 X176.939 Y156.21 E.01242
G1 F4560.232
G1 X177.339 Y156.21 E.01242
G1 F3761.702
G1 X177.739 Y156.21 E.01242
G1 F3039.973
G1 X178.139 Y156.21 E.01242
G1 F2395.043
G1 X178.298 Y156.21 E.00494
G1 F2160
G1 X178.298 Y163.79 E.23529
G1 F2304.927
G1 X178.199 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X177.199 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.4 I1.144 J.416 P1  F60000
G1 X177.492 Y162.984 Z10.4
G1 Z10
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X177.492 Y157.076 E.20455
M204 S10000
G1 X175.605 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X177.078 Y161.76 E.06981
G1 X177.078 Y157.922 E.12861
G1 X171.95 Y163.05 E.24301
G1 X168.112 Y163.05 E.12861
G1 X174.212 Y156.95 E.28905
G1 X170.374 Y156.95 E.12861
G1 X164.274 Y163.05 E.28905
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.4 I.57 J1.075 P1  F60000
G1 X173.721 Y151.398 Z10.4
G1 Z10
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.41927
G1 X161.21 Y144.602 E.22773
G1 X173.721 Y144.602 E.41927
G1 X173.721 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.039 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X160.818 Y151.79 E.4104
G1 X160.818 Y144.21 E.23529
G1 X172.039 Y144.21 E.34832
G1 X172.439 Y144.21 E.01242
G1 F11487.801
G1 X172.839 Y144.21 E.01242
G1 F10197.847
G1 X173.239 Y144.21 E.01242
G1 F8984.692
G1 X173.639 Y144.21 E.01242
G1 F7848.337
G1 X174.039 Y144.21 E.01242
G1 F6788.782
G1 X174.113 Y144.21 E.00231
G1 F6600
G1 X174.113 Y151.79 E.23529
G1 F6636.473
G1 X174.099 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X173.099 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.4 I.669 J-1.016 P1  F60000
G1 X172.253 Y151.233 Z10.4
G1 Z10
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X173.373 Y150.113 E.05307
G1 X173.373 Y146.275 E.12861
G1 X168.598 Y151.05 E.22628
G1 X164.76 Y151.05 E.12861
G1 X170.86 Y144.95 E.28905
G1 X167.022 Y144.95 E.12861
G1 X161.558 Y150.414 E.25893
G1 X161.558 Y146.576 E.12861
G1 X163.367 Y144.767 E.08573
; WIPE_START
G1 X162.66 Y145.474 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z10.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 10.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 51/60
; update layer progress
M73 L51
M991 S0 P50 ;notify layer change
; OBJECT_ID: 15
G1 X183.631 Y165.754 F60000
G1 Z10.2
G1 E.4 F1800
; FEATURE: Support
; LINE_WIDTH: 0.42
G1 F9000
M204 S8000
G1 X186.131 Y165.754 E.0776
G1 X186.131 Y167.461 E.053
G1 X183.631 Y167.461 E.0776
G1 X183.631 Y165.943 E.04715
; WIPE_START
G1 X183.631 Y166.943 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.6 I.164 J1.206 P1  F60000
G1 X189.555 Y166.139 Z10.6
G1 Z10.2
G1 E.4 F1800
; FEATURE: Support interface
G1 F4800
M204 S8000
G1 X186.508 Y166.139 E.09458
G1 X186.508 Y167.017 E.02722
G1 X189.386 Y167.017 E.08932
G1 X189.386 Y167.894 E.02722
G1 X186.836 Y167.894 E.07913
G1 X186.836 Y168.771 E.02722
G1 X189.386 Y168.771 E.07913
G1 X189.386 Y169.648 E.02722
G1 X186.836 Y169.648 E.07913
G1 X186.836 Y170.525 E.02722
G1 X189.386 Y170.525 E.07913
G1 X189.386 Y171.402 E.02722
G1 X186.836 Y171.402 E.07913
G1 X186.836 Y172.279 E.02722
G1 X189.386 Y172.279 E.07913
G1 X189.386 Y173.156 E.02722
G1 X186.836 Y173.156 E.07913
G1 X186.836 Y174.033 E.02722
G1 X189.386 Y174.033 E.07913
G1 X189.386 Y174.91 E.02722
G1 X186.836 Y174.91 E.07913
G1 X186.836 Y175.787 E.02722
G1 X189.386 Y175.787 E.07913
G1 X189.386 Y176.664 E.02722
G1 X186.338 Y176.664 E.09458
; WIPE_START
G1 X187.338 Y176.664 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.6 I-.134 J-1.21 P1  F60000
G1 X183.631 Y177.074 Z10.6
G1 Z10.2
G1 E.4 F1800
; FEATURE: Support
G1 F9000
M204 S8000
G1 X183.631 Y176.539 E.01662
G1 X186.131 Y176.539 E.0776
G1 X186.131 Y177.262 E.02247
G1 X183.631 Y177.262 E.0776
; COOLING_NODE: 0
; WIPE_START
G1 X184.631 Y177.262 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.6 I.422 J-1.141 P1  F60000
G1 X161.21 Y168.602 Z10.6
G1 Z10.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X185.499 Y168.602 E.81395
G1 X185.499 Y175.398 E.22773
G1 X161.21 Y175.398 E.81395
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X180.386 Y168.21 E.60742
G1 X180.786 Y168.21 E.01242
G1 F10730.417
G1 X181.186 Y168.21 E.01242
G1 F9484.997
G1 X181.586 Y168.21 E.01242
G1 F8316.378
G1 X181.986 Y168.21 E.01242
G1 F7224.559
G1 X182.386 Y168.21 E.01242
G1 F6209.539
G1 X182.786 Y168.21 E.01242
G1 F5271.32
G1 X183.186 Y168.21 E.01242
G1 F4409.901
G1 X183.586 Y168.21 E.01242
G1 F3625.281
G1 X183.986 Y168.21 E.01242
G1 F2917.462
G1 X184.386 Y168.21 E.01242
G1 F2286.443
G1 X184.786 Y168.21 E.01242
G1 F1732.224
G1 X185.186 Y168.21 E.01242
G1 F1254.804
G1 X185.586 Y168.21 E.01242
G1 F854.185
G1 X185.891 Y168.21 E.00948
G1 F600
G1 X185.891 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X185.586 Y175.79 E.00948
G1 F1254.804
M73 P84 R2
G1 X185.186 Y175.79 E.01242
G1 F1732.224
G1 X184.786 Y175.79 E.01242
G1 F2286.443
G1 X184.386 Y175.79 E.01242
G1 F2917.462
G1 X183.986 Y175.79 E.01242
G1 F3625.281
G1 X183.586 Y175.79 E.01242
G1 F4409.901
G1 X183.186 Y175.79 E.01242
G1 F5271.32
G1 X182.786 Y175.79 E.01242
G1 F6209.539
G1 X182.386 Y175.79 E.01242
G1 F7224.559
G1 X181.986 Y175.79 E.01242
G1 F8316.378
G1 X181.586 Y175.79 E.01242
G1 F9484.997
G1 X181.186 Y175.79 E.01242
G1 F10730.417
G1 X180.786 Y175.79 E.01242
G1 F11999
G1 X180.386 Y175.79 E.01242
G1 X160.818 Y175.79 E.60742
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.6 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z10.6
G1 Z10.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X170.86 Y175.05 E.12861
G1 X164.76 Y168.95 E.28905
G1 X168.598 Y168.95 E.12861
G1 X174.698 Y175.05 E.28905
G1 X178.536 Y175.05 E.12861
G1 X172.436 Y168.95 E.28905
G1 X176.274 Y168.95 E.12861
G1 X182.374 Y175.05 E.28905
G1 X184.379 Y175.05 E.0672
G1 X184.379 Y173.217 E.06142
G1 X180.112 Y168.95 E.2022
G1 X183.95 Y168.95 E.12861
G1 X184.562 Y169.562 E.02899
M204 S10000
G1 X184.761 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X184.761 Y175.016 E.17712
G1 X185.117 Y175.016 E.01047
G1 X185.117 Y168.984 E.17712
G1 X184.821 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X185.117 Y168.984 E-.11275
G1 X185.117 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.6 I.813 J-.906 P1  F60000
G1 X178.106 Y163.398 Z10.6
G1 Z10.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.56619
G1 X161.21 Y156.602 E.22773
G1 X178.106 Y156.602 E.56619
G1 X178.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X178.339 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X160.818 Y163.79 E.54387
G1 X160.818 Y156.21 E.23529
G1 X174.339 Y156.21 E.4197
G1 X174.739 Y156.21 E.01242
G1 F10964.212
G1 X175.139 Y156.21 E.01242
G1 F9704.882
G1 X175.539 Y156.21 E.01242
G1 F8522.352
G1 X175.939 Y156.21 E.01242
G1 F7416.622
G1 X176.339 Y156.21 E.01242
G1 F6387.692
G1 X176.739 Y156.21 E.01242
G1 F5435.562
G1 X177.139 Y156.21 E.01242
G1 F4560.232
G1 X177.539 Y156.21 E.01242
G1 F3761.702
G1 X177.939 Y156.21 E.01242
G1 F3039.973
G1 X178.339 Y156.21 E.01242
G1 F2395.043
G1 X178.498 Y156.21 E.00494
G1 F2160
G1 X178.498 Y163.79 E.23529
G1 F2304.927
G1 X178.399 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X177.399 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.6 I1.144 J.416 P1  F60000
G1 X177.692 Y162.984 Z10.6
G1 Z10.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X177.692 Y157.076 E.20455
M204 S10000
G1 X177.461 Y158.623 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X175.788 Y156.95 E.07928
G1 X171.95 Y156.95 E.12861
G1 X177.278 Y162.278 E.25249
G1 X177.278 Y163.05 E.02586
G1 X174.212 Y163.05 E.10276
G1 X168.112 Y156.95 E.28905
G1 X164.274 Y156.95 E.12861
G1 X170.374 Y163.05 E.28905
G1 X166.536 Y163.05 E.12861
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.6 I.84 J.88 P1  F60000
G1 X173.837 Y151.398 Z10.6
G1 Z10.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.42314
G1 X161.21 Y144.602 E.22773
G1 X173.837 Y144.602 E.42314
G1 X173.837 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.154 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X160.818 Y151.79 E.41398
G1 X160.818 Y144.21 E.23529
G1 X172.154 Y144.21 E.3519
G1 X172.554 Y144.21 E.01242
G1 F11487.801
G1 X172.954 Y144.21 E.01242
G1 F10197.847
G1 X173.354 Y144.21 E.01242
G1 F8984.692
G1 X173.754 Y144.21 E.01242
G1 F7848.337
G1 X174.154 Y144.21 E.01242
G1 F6788.782
G1 X174.229 Y144.21 E.00231
G1 F6600
G1 X174.229 Y151.79 E.23529
G1 F6636.473
G1 X174.214 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X173.214 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.6 I1.211 J.12 P1  F60000
G1 X173.672 Y147.158 Z10.6
G1 Z10.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.464 Y144.95 E.10462
G1 X167.626 Y144.95 E.12861
G1 X173.489 Y150.813 E.27782
G1 X173.489 Y151.05 E.00794
G1 X169.888 Y151.05 E.12067
G1 X163.788 Y144.95 E.28905
G1 X161.558 Y144.95 E.07474
G1 X161.558 Y146.558 E.05387
G1 X166.05 Y151.05 E.21286
G1 X162.212 Y151.05 E.12861
G1 X161.375 Y150.213 E.03966
; WIPE_START
G1 X162.082 Y150.92 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z10.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 10.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 52/60
; update layer progress
M73 L52
M991 S0 P51 ;notify layer change
; OBJECT_ID: 15
G1 X187.279 Y165.584 F60000
G1 Z10.4
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X187.279 Y177.263 E.3625
G1 X188.156 Y177.263 E.02722
G1 X188.156 Y165.754 E.35724
G1 X189.033 Y165.754 E.02722
G1 X189.033 Y177.432 E.3625
; COOLING_NODE: 0
; WIPE_START
G1 X189.033 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.8 I.33 J-1.171 P1  F60000
G1 X161.21 Y168.602 Z10.8
G1 Z10.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F16622
M204 S8000
G1 X185.846 Y168.602 E.82556
G1 X185.846 Y175.398 E.22773
G1 X161.21 Y175.398 E.82556
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X180.732 Y168.21 E.61817
G1 X181.132 Y168.21 E.01242
G1 F10730.417
G1 X181.532 Y168.21 E.01242
G1 F9484.997
G1 X181.932 Y168.21 E.01242
G1 F8316.378
G1 X182.332 Y168.21 E.01242
G1 F7224.559
G1 X182.732 Y168.21 E.01242
G1 F6209.539
G1 X183.132 Y168.21 E.01242
G1 F5271.32
G1 X183.532 Y168.21 E.01242
G1 F4409.901
G1 X183.932 Y168.21 E.01242
G1 F3625.281
G1 X184.332 Y168.21 E.01242
G1 F2917.462
G1 X184.732 Y168.21 E.01242
G1 F2286.443
G1 X185.132 Y168.21 E.01242
G1 F1732.224
G1 X185.532 Y168.21 E.01242
G1 F1254.804
G1 X185.932 Y168.21 E.01242
G1 F854.185
G1 X186.238 Y168.21 E.00948
G1 F600
G1 X186.238 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X185.932 Y175.79 E.00948
G1 F1254.804
G1 X185.532 Y175.79 E.01242
G1 F1732.224
G1 X185.132 Y175.79 E.01242
G1 F2286.443
G1 X184.732 Y175.79 E.01242
G1 F2917.462
G1 X184.332 Y175.79 E.01242
G1 F3625.281
G1 X183.932 Y175.79 E.01242
G1 F4409.901
G1 X183.532 Y175.79 E.01242
G1 F5271.32
G1 X183.132 Y175.79 E.01242
G1 F6209.539
G1 X182.732 Y175.79 E.01242
G1 F7224.559
G1 X182.332 Y175.79 E.01242
G1 F8316.378
G1 X181.932 Y175.79 E.01242
G1 F9484.997
G1 X181.532 Y175.79 E.01242
G1 F10730.417
G1 X181.132 Y175.79 E.01242
G1 F11999
G1 X180.732 Y175.79 E.01242
G1 X160.818 Y175.79 E.61817
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.8 I-1.168 J-.34 P1  F60000
G1 X161.375 Y169.787 Z10.8
G1 Z10.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16622
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X173.726 Y168.95 E.12861
G1 X167.626 Y175.05 E.28905
G1 X171.464 Y175.05 E.12861
G1 X177.564 Y168.95 E.28905
G1 X181.402 Y168.95 E.12861
G1 X175.302 Y175.05 E.28905
G1 X179.14 Y175.05 E.12861
G1 X184.725 Y169.464 E.26469
G1 X184.725 Y173.302 E.12861
G1 X182.795 Y175.233 E.09148
M204 S10000
G1 X185.107 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
M73 P85 R2
G1 F15000
M204 S8000
G1 X185.107 Y175.016 E.17712
G1 X185.464 Y175.016 E.01047
G1 X185.464 Y168.984 E.17712
G1 X185.167 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X185.464 Y168.984 E-.11275
G1 X185.464 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.8 I.803 J-.914 P1  F60000
G1 X178.306 Y163.398 Z10.8
G1 Z10.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F16622
M204 S8000
G1 X161.21 Y163.398 E.57289
G1 X161.21 Y156.602 E.22773
G1 X178.306 Y156.602 E.57289
G1 X178.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X178.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X160.818 Y163.79 E.55007
G1 X160.818 Y156.21 E.23529
G1 X174.539 Y156.21 E.42591
G1 X174.939 Y156.21 E.01242
G1 F10964.212
G1 X175.339 Y156.21 E.01242
G1 F9704.882
G1 X175.739 Y156.21 E.01242
G1 F8522.352
G1 X176.139 Y156.21 E.01242
G1 F7416.622
G1 X176.539 Y156.21 E.01242
G1 F6387.692
G1 X176.939 Y156.21 E.01242
G1 F5435.562
G1 X177.339 Y156.21 E.01242
G1 F4560.232
G1 X177.739 Y156.21 E.01242
G1 F3761.702
G1 X178.139 Y156.21 E.01242
G1 F3039.973
G1 X178.539 Y156.21 E.01242
G1 F2395.043
G1 X178.698 Y156.21 E.00494
G1 F2160
G1 X178.698 Y163.79 E.23529
G1 F2304.927
G1 X178.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X177.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.8 I1.144 J.416 P1  F60000
G1 X177.892 Y162.984 Z10.8
G1 Z10.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X177.892 Y157.076 E.20455
M204 S10000
G1 X175.605 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16622
M204 S8000
G1 X177.478 Y161.36 E.08876
G1 X177.478 Y157.522 E.12861
G1 X171.95 Y163.05 E.26197
G1 X168.112 Y163.05 E.12861
G1 X174.212 Y156.95 E.28905
G1 X170.374 Y156.95 E.12861
G1 X164.274 Y163.05 E.28905
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.8 I.561 J1.08 P1  F60000
G1 X173.952 Y151.398 Z10.8
G1 Z10.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F16622
M204 S8000
G1 X161.21 Y151.398 E.42701
G1 X161.21 Y144.602 E.22773
G1 X173.952 Y144.602 E.42701
G1 X173.952 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.27 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X160.818 Y151.79 E.41757
G1 X160.818 Y144.21 E.23529
G1 X172.27 Y144.21 E.35549
G1 X172.67 Y144.21 E.01242
G1 F11487.801
G1 X173.07 Y144.21 E.01242
G1 F10197.847
G1 X173.47 Y144.21 E.01242
G1 F8984.692
G1 X173.87 Y144.21 E.01242
G1 F7848.337
G1 X174.27 Y144.21 E.01242
G1 F6788.782
G1 X174.344 Y144.21 E.00231
G1 F6600
G1 X174.344 Y151.79 E.23529
G1 F6636.473
G1 X174.33 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X173.33 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z10.8 I.559 J-1.081 P1  F60000
G1 X172.253 Y151.233 Z10.8
G1 Z10.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F16622
M204 S8000
G1 X173.604 Y149.882 E.06402
G1 X173.604 Y146.044 E.12861
G1 X168.598 Y151.05 E.23722
G1 X164.76 Y151.05 E.12861
G1 X170.86 Y144.95 E.28905
G1 X167.022 Y144.95 E.12861
G1 X161.558 Y150.414 E.25893
G1 X161.558 Y146.576 E.12861
G1 X163.367 Y144.767 E.08573
; WIPE_START
G1 F18423.913
G1 X162.66 Y145.474 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z10.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 10.6
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 53/60
; update layer progress
M73 L53
M991 S0 P52 ;notify layer change
; OBJECT_ID: 15
G1 X189.555 Y166.139 F60000
G1 Z10.6
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X186.508 Y166.139 E.09458
G1 X186.508 Y167.017 E.02722
G1 X189.386 Y167.017 E.08932
G1 X189.386 Y167.894 E.02722
G1 X187.529 Y167.894 E.05763
G1 X187.529 Y168.771 E.02722
G1 X189.386 Y168.771 E.05763
G1 X189.386 Y169.648 E.02722
G1 X187.529 Y169.648 E.05763
G1 X187.529 Y170.525 E.02722
G1 X189.386 Y170.525 E.05763
G1 X189.386 Y171.402 E.02722
G1 X187.529 Y171.402 E.05763
G1 X187.529 Y172.279 E.02722
G1 X189.386 Y172.279 E.05763
G1 X189.386 Y173.156 E.02722
G1 X187.529 Y173.156 E.05763
G1 X187.529 Y174.033 E.02722
G1 X189.386 Y174.033 E.05763
G1 X189.386 Y174.91 E.02722
G1 X187.529 Y174.91 E.05763
G1 X187.529 Y175.787 E.02722
G1 X189.386 Y175.787 E.05763
G1 X189.386 Y176.664 E.02722
G1 X186.338 Y176.664 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X187.338 Y176.664 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11 I.359 J-1.163 P1  F60000
G1 X161.21 Y168.602 Z11
G1 Z10.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17158
M204 S8000
G1 X186.192 Y168.602 E.83717
G1 X186.192 Y175.398 E.22773
G1 X161.21 Y175.398 E.83717
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X181.079 Y168.21 E.62892
G1 X181.479 Y168.21 E.01242
G1 F10730.417
G1 X181.879 Y168.21 E.01242
G1 F9484.997
G1 X182.279 Y168.21 E.01242
G1 F8316.378
G1 X182.679 Y168.21 E.01242
G1 F7224.559
G1 X183.079 Y168.21 E.01242
G1 F6209.539
G1 X183.479 Y168.21 E.01242
G1 F5271.32
G1 X183.879 Y168.21 E.01242
G1 F4409.901
G1 X184.279 Y168.21 E.01242
G1 F3625.281
G1 X184.679 Y168.21 E.01242
G1 F2917.462
G1 X185.079 Y168.21 E.01242
G1 F2286.443
G1 X185.479 Y168.21 E.01242
G1 F1732.224
G1 X185.879 Y168.21 E.01242
G1 F1254.804
G1 X186.279 Y168.21 E.01242
G1 F854.185
G1 X186.584 Y168.21 E.00948
G1 F600
G1 X186.584 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X186.279 Y175.79 E.00948
G1 F1254.804
G1 X185.879 Y175.79 E.01242
G1 F1732.224
G1 X185.479 Y175.79 E.01242
G1 F2286.443
G1 X185.079 Y175.79 E.01242
G1 F2917.462
G1 X184.679 Y175.79 E.01242
G1 F3625.281
G1 X184.279 Y175.79 E.01242
G1 F4409.901
G1 X183.879 Y175.79 E.01242
G1 F5271.32
G1 X183.479 Y175.79 E.01242
G1 F6209.539
G1 X183.079 Y175.79 E.01242
G1 F7224.559
G1 X182.679 Y175.79 E.01242
G1 F8316.378
G1 X182.279 Y175.79 E.01242
G1 F9484.997
G1 X181.879 Y175.79 E.01242
G1 F10730.417
G1 X181.479 Y175.79 E.01242
G1 F11999
G1 X181.079 Y175.79 E.01242
G1 X160.818 Y175.79 E.62892
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11 I-1.188 J.264 P1  F60000
G1 X163.367 Y175.233 Z11
G1 Z10.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17158
M204 S8000
G1 X161.558 Y173.424 E.08573
G1 X161.558 Y169.586 E.12861
G1 X167.022 Y175.05 E.25893
G1 X170.86 Y175.05 E.12861
G1 X164.76 Y168.95 E.28905
G1 X168.598 Y168.95 E.12861
G1 X174.698 Y175.05 E.28905
G1 X178.536 Y175.05 E.12861
G1 X172.436 Y168.95 E.28905
G1 X176.274 Y168.95 E.12861
G1 X182.374 Y175.05 E.28905
G1 X185.072 Y175.05 E.09041
G1 X185.072 Y173.91 E.0382
G1 X180.112 Y168.95 E.23503
G1 X183.95 Y168.95 E.12861
G1 X185.255 Y170.255 E.06183
M204 S10000
G1 X185.454 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X185.454 Y175.016 E.17712
G1 X185.81 Y175.016 E.01047
G1 X185.81 Y168.984 E.17712
G1 X185.514 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X185.81 Y168.984 E-.11275
G1 X185.81 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11 I.794 J-.922 P1  F60000
G1 X178.506 Y163.398 Z11
G1 Z10.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17158
M204 S8000
G1 X161.21 Y163.398 E.57959
G1 X161.21 Y156.602 E.22773
G1 X178.506 Y156.602 E.57959
G1 X178.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X178.739 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X160.818 Y163.79 E.55628
G1 X160.818 Y156.21 E.23529
G1 X174.739 Y156.21 E.43212
G1 X175.139 Y156.21 E.01242
M73 P85 R1
G1 F10964.212
G1 X175.539 Y156.21 E.01242
G1 F9704.882
G1 X175.939 Y156.21 E.01242
G1 F8522.352
G1 X176.339 Y156.21 E.01242
G1 F7416.622
G1 X176.739 Y156.21 E.01242
G1 F6387.692
G1 X177.139 Y156.21 E.01242
G1 F5435.562
G1 X177.539 Y156.21 E.01242
G1 F4560.232
G1 X177.939 Y156.21 E.01242
G1 F3761.702
G1 X178.339 Y156.21 E.01242
G1 F3039.973
G1 X178.739 Y156.21 E.01242
G1 F2395.043
M73 P86 R1
G1 X178.898 Y156.21 E.00494
G1 F2160
G1 X178.898 Y163.79 E.23529
G1 F2304.927
G1 X178.799 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X177.799 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11 I1.144 J.416 P1  F60000
G1 X178.092 Y162.984 Z11
G1 Z10.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X178.092 Y157.076 E.20455
M204 S10000
G1 X177.861 Y159.023 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17158
M204 S8000
G1 X175.788 Y156.95 E.09824
G1 X171.95 Y156.95 E.12861
G1 X177.678 Y162.678 E.27144
G1 X177.678 Y163.05 E.01245
G1 X174.212 Y163.05 E.11616
G1 X168.112 Y156.95 E.28905
G1 X164.274 Y156.95 E.12861
G1 X170.374 Y163.05 E.28905
G1 X166.536 Y163.05 E.12861
G1 X161.558 Y158.072 E.2359
G1 X161.558 Y161.91 E.12861
G1 X162.881 Y163.233 E.0627
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.174 Y162.526 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11 I.831 J.889 P1  F60000
G1 X174.068 Y151.398 Z11
G1 Z10.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F17158
M204 S8000
G1 X161.21 Y151.398 E.43088
G1 X161.21 Y144.602 E.22773
G1 X174.068 Y144.602 E.43088
G1 X174.068 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.385 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X160.818 Y151.79 E.42115
G1 X160.818 Y144.21 E.23529
G1 X172.385 Y144.21 E.35907
G1 X172.785 Y144.21 E.01242
G1 F11487.801
G1 X173.185 Y144.21 E.01242
G1 F10197.847
G1 X173.585 Y144.21 E.01242
G1 F8984.692
G1 X173.985 Y144.21 E.01242
G1 F7848.337
G1 X174.385 Y144.21 E.01242
G1 F6788.782
G1 X174.46 Y144.21 E.00231
G1 F6600
G1 X174.46 Y151.79 E.23529
G1 F6636.473
G1 X174.445 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X173.445 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11 I1.21 J.126 P1  F60000
G1 X173.903 Y147.389 Z11
G1 Z10.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17158
M204 S8000
G1 X171.464 Y144.95 E.11556
G1 X167.626 Y144.95 E.12861
G1 X173.72 Y151.044 E.28876
G1 X169.888 Y151.05 E.12841
G1 X163.788 Y144.95 E.28905
G1 X161.558 Y144.95 E.07474
G1 X161.558 Y146.558 E.05387
G1 X166.05 Y151.05 E.21286
G1 X162.212 Y151.05 E.12861
G1 X161.375 Y150.213 E.03966
; WIPE_START
G1 F18423.913
G1 X162.082 Y150.92 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z11 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 10.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 54/60
; update layer progress
M73 L54
M991 S0 P53 ;notify layer change
; OBJECT_ID: 15
G1 X187.279 Y165.584 F60000
G1 Z10.8
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X187.279 Y167.462 E.05827
G1 X187.364 Y167.462 E.00263
G2 X187.648 Y167.612 I.217 J-.067 E.01108
G1 X187.875 Y167.839 E.00999
G1 X187.875 Y176.161 E.25831
G1 X187.648 Y176.388 E.00999
G1 X187.514 Y176.388 E.00417
G3 X187.279 Y176.538 I-.192 J-.042 E.0096
G1 X187.279 Y177.263 E.02248
G1 X188.156 Y177.263 E.02722
G1 X188.156 Y165.754 E.35724
G1 X189.033 Y165.754 E.02722
G1 X189.033 Y177.432 E.3625
; COOLING_NODE: 0
; WIPE_START
G1 X189.033 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.2 I.33 J-1.171 P1  F60000
G1 X161.21 Y168.602 Z11.2
G1 Z10.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17283
M204 S8000
G1 X186.539 Y168.602 E.84878
G1 X186.539 Y175.398 E.22773
G1 X161.21 Y175.398 E.84878
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X181.425 Y168.21 E.63967
G1 X181.825 Y168.21 E.01242
G1 F10730.417
G1 X182.225 Y168.21 E.01242
G1 F9484.997
G1 X182.625 Y168.21 E.01242
G1 F8316.378
G1 X183.025 Y168.21 E.01242
G1 F7224.559
G1 X183.425 Y168.21 E.01242
G1 F6209.539
G1 X183.825 Y168.21 E.01242
G1 F5271.32
G1 X184.225 Y168.21 E.01242
G1 F4409.901
G1 X184.625 Y168.21 E.01242
G1 F3625.281
G1 X185.025 Y168.21 E.01242
G1 F2917.462
G1 X185.425 Y168.21 E.01242
G1 F2286.443
G1 X185.825 Y168.21 E.01242
G1 F1732.224
G1 X186.225 Y168.21 E.01242
G1 F1254.804
G1 X186.625 Y168.21 E.01242
G1 F854.185
G1 X186.931 Y168.21 E.00948
G1 F600
G1 X186.931 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X186.625 Y175.79 E.00948
G1 F1254.804
G1 X186.225 Y175.79 E.01242
G1 F1732.224
G1 X185.825 Y175.79 E.01242
G1 F2286.443
G1 X185.425 Y175.79 E.01242
G1 F2917.462
G1 X185.025 Y175.79 E.01242
G1 F3625.281
G1 X184.625 Y175.79 E.01242
G1 F4409.901
G1 X184.225 Y175.79 E.01242
G1 F5271.32
G1 X183.825 Y175.79 E.01242
G1 F6209.539
G1 X183.425 Y175.79 E.01242
G1 F7224.559
G1 X183.025 Y175.79 E.01242
G1 F8316.378
G1 X182.625 Y175.79 E.01242
G1 F9484.997
G1 X182.225 Y175.79 E.01242
G1 F10730.417
G1 X181.825 Y175.79 E.01242
G1 F11999
G1 X181.425 Y175.79 E.01242
G1 X160.818 Y175.79 E.63967
G1 X160.818 Y168.27 E.23343
; WIPE_START
G1 F12000
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.2 I-1.168 J-.34 P1  F60000
G1 X161.375 Y169.787 Z11.2
G1 Z10.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17283
M204 S8000
G1 X162.212 Y168.95 E.03966
G1 X166.05 Y168.95 E.12861
G1 X161.558 Y173.442 E.21286
G1 X161.558 Y175.05 E.05388
G1 X163.788 Y175.05 E.07474
G1 X169.888 Y168.95 E.28905
G1 X173.726 Y168.95 E.12861
G1 X167.626 Y175.05 E.28905
G1 X171.464 Y175.05 E.12861
G1 X177.564 Y168.95 E.28905
G1 X181.402 Y168.95 E.12861
G1 X175.302 Y175.05 E.28905
G1 X179.14 Y175.05 E.12861
G1 X185.24 Y168.95 E.28905
G1 X185.418 Y168.95 E.00599
G1 X185.418 Y172.61 E.12262
G1 X182.795 Y175.233 E.12432
M204 S10000
G1 X185.8 Y168.984 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.39962
G1 F15000
M204 S8000
G1 X185.8 Y175.016 E.17712
G1 X186.157 Y175.016 E.01047
G1 X186.157 Y168.984 E.17712
G1 X185.86 Y168.984 E.00871
; COOLING_NODE: 1
; WIPE_START
G1 X186.157 Y168.984 E-.11275
G1 X186.157 Y169.687 E-.26725
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.2 I.785 J-.93 P1  F60000
G1 X178.706 Y163.398 Z11.2
G1 Z10.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F17283
M204 S8000
G1 X161.21 Y163.398 E.58629
G1 X161.21 Y156.602 E.22773
G1 X178.706 Y156.602 E.58629
G1 X178.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X178.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X160.818 Y163.79 E.56249
G1 X160.818 Y156.21 E.23529
G1 X174.939 Y156.21 E.43833
G1 X175.339 Y156.21 E.01242
G1 F10964.212
G1 X175.739 Y156.21 E.01242
G1 F9704.882
G1 X176.139 Y156.21 E.01242
G1 F8522.352
G1 X176.539 Y156.21 E.01242
G1 F7416.622
G1 X176.939 Y156.21 E.01242
G1 F6387.692
G1 X177.339 Y156.21 E.01242
G1 F5435.562
G1 X177.739 Y156.21 E.01242
G1 F4560.232
G1 X178.139 Y156.21 E.01242
G1 F3761.702
G1 X178.539 Y156.21 E.01242
G1 F3039.973
G1 X178.939 Y156.21 E.01242
G1 F2395.043
G1 X179.098 Y156.21 E.00494
G1 F2160
G1 X179.098 Y163.79 E.23529
G1 F2304.927
G1 X178.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X177.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.2 I1.144 J.416 P1  F60000
G1 X178.292 Y162.984 Z11.2
G1 Z10.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4635
G1 F15000
M204 S8000
G1 X178.292 Y157.076 E.20455
M204 S10000
G1 X175.605 Y163.233 F60000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17283
M204 S8000
G1 X177.878 Y160.96 E.10772
G1 X177.878 Y157.122 E.12861
G1 X171.95 Y163.05 E.28092
G1 X168.112 Y163.05 E.12861
G1 X174.212 Y156.95 E.28905
G1 X170.374 Y156.95 E.12861
G1 X164.274 Y163.05 E.28905
G1 X161.558 Y163.05 E.09103
G1 X161.558 Y161.928 E.03759
G1 X166.536 Y156.95 E.2359
G1 X162.698 Y156.95 E.12861
G1 X161.375 Y158.273 E.06269
; COOLING_NODE: 2
; WIPE_START
G1 F18423.913
G1 X162.082 Y157.566 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.2 I.553 J1.084 P1  F60000
G1 X174.183 Y151.398 Z11.2
G1 Z10.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F17283
M204 S8000
G1 X161.21 Y151.398 E.43475
G1 X161.21 Y144.602 E.22773
M73 P87 R1
G1 X174.183 Y144.602 E.43475
G1 X174.183 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.501 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F11999
M204 S5000
G1 X160.818 Y151.79 E.42474
G1 X160.818 Y144.21 E.23529
G1 X172.501 Y144.21 E.36266
G1 X172.901 Y144.21 E.01242
G1 F11487.801
G1 X173.301 Y144.21 E.01242
G1 F10197.847
G1 X173.701 Y144.21 E.01242
G1 F8984.692
G1 X174.101 Y144.21 E.01242
G1 F7848.337
G1 X174.501 Y144.21 E.01242
G1 F6788.782
G1 X174.575 Y144.21 E.00231
G1 F6600
G1 X174.575 Y151.79 E.23529
G1 F6636.473
G1 X174.561 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X173.561 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.2 I.477 J-1.12 P1  F60000
G1 X172.253 Y151.233 Z11.2
G1 Z10.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F17283
M204 S8000
G1 X173.835 Y149.651 E.07496
G1 X173.835 Y145.813 E.12861
G1 X168.598 Y151.05 E.24817
G1 X164.76 Y151.05 E.12861
G1 X170.86 Y144.95 E.28905
G1 X167.022 Y144.95 E.12861
G1 X161.558 Y150.414 E.25893
G1 X161.558 Y146.576 E.12861
G1 X163.367 Y144.767 E.08573
; WIPE_START
G1 F18423.913
G1 X162.66 Y145.474 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z11.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 11
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 55/60
; update layer progress
M73 L55
M991 S0 P54 ;notify layer change
; OBJECT_ID: 15
G1 X189.555 Y166.139 F60000
G1 Z11
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X186.508 Y166.139 E.09458
G1 X186.508 Y167.017 E.02722
G1 X189.386 Y167.017 E.08932
G1 X189.386 Y167.894 E.02722
G1 X188.222 Y167.894 E.03612
G1 X188.222 Y168.771 E.02722
G1 X189.386 Y168.771 E.03612
G1 X189.386 Y169.648 E.02722
G1 X188.222 Y169.648 E.03612
G1 X188.222 Y170.525 E.02722
G1 X189.386 Y170.525 E.03612
G1 X189.386 Y171.402 E.02722
G1 X188.222 Y171.402 E.03612
G1 X188.222 Y172.279 E.02722
G1 X189.386 Y172.279 E.03612
G1 X189.386 Y173.156 E.02722
G1 X188.222 Y173.156 E.03612
G1 X188.222 Y174.033 E.02722
G1 X189.386 Y174.033 E.03612
G1 X189.386 Y174.91 E.02722
G1 X188.222 Y174.91 E.03612
G1 X188.222 Y175.787 E.02722
G1 X189.386 Y175.787 E.03612
G1 X189.386 Y176.664 E.02722
G1 X186.338 Y176.664 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X187.338 Y176.664 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.4 I.359 J-1.163 P1  F60000
G1 X161.21 Y168.602 Z11.4
G1 Z11
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X186.885 Y168.602 E.86039
G1 X186.885 Y175.398 E.22773
G1 X161.21 Y175.398 E.86039
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X181.772 Y168.21 E.65043
G1 X182.172 Y168.21 E.01242
G1 F10730.417
G1 X182.572 Y168.21 E.01242
G1 F9484.997
G1 X182.972 Y168.21 E.01242
G1 F8316.378
G1 X183.372 Y168.21 E.01242
G1 F7224.559
G1 X183.772 Y168.21 E.01242
G1 F6209.539
G1 X184.172 Y168.21 E.01242
G1 F5271.32
G1 X184.572 Y168.21 E.01242
G1 F4409.901
G1 X184.972 Y168.21 E.01242
G1 F3625.281
G1 X185.372 Y168.21 E.01242
G1 F2917.462
G1 X185.772 Y168.21 E.01242
G1 F2286.443
G1 X186.172 Y168.21 E.01242
G1 F1732.224
G1 X186.572 Y168.21 E.01242
G1 F1254.804
G1 X186.972 Y168.21 E.01242
G1 F854.185
G1 X187.277 Y168.21 E.00948
G1 F600
G1 X187.277 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X186.972 Y175.79 E.00948
G1 F1254.804
G1 X186.572 Y175.79 E.01242
G1 F1732.224
G1 X186.172 Y175.79 E.01242
G1 F2286.443
G1 X185.772 Y175.79 E.01242
G1 F2917.462
G1 X185.372 Y175.79 E.01242
G1 F3625.281
G1 X184.972 Y175.79 E.01242
G1 F4409.901
G1 X184.572 Y175.79 E.01242
G1 F5271.32
G1 X184.172 Y175.79 E.01242
G1 F6209.539
G1 X183.772 Y175.79 E.01242
G1 F7224.559
G1 X183.372 Y175.79 E.01242
G1 F8316.378
G1 X182.972 Y175.79 E.01242
G1 F9484.997
G1 X182.572 Y175.79 E.01242
G1 F10730.417
G1 X182.172 Y175.79 E.01242
G1 F12000
G1 X181.772 Y175.79 E.01242
G1 X160.818 Y175.79 E.65043
G1 X160.818 Y168.27 E.23343
; WIPE_START
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.4 I-1.198 J.213 P1  F60000
G1 X162.99 Y174.856 Z11.4
G1 Z11
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X161.935 Y173.801 E.04998
G1 X161.935 Y169.963 E.12861
G1 X166.645 Y174.673 E.22318
G1 X170.483 Y174.673 E.12861
G1 X165.138 Y169.328 E.2533
G1 X168.976 Y169.328 E.12861
G1 X174.321 Y174.673 E.2533
G1 X178.159 Y174.673 E.12861
G1 X172.814 Y169.328 E.2533
G1 X176.652 Y169.328 E.12861
G1 X181.997 Y174.673 E.2533
G1 X185.765 Y174.673 E.12627
G1 X185.765 Y174.603 E.00235
G1 X180.49 Y169.328 E.24999
G1 X184.328 Y169.328 E.12861
G1 X185.948 Y170.948 E.07678
M204 S10000
G1 X186.128 Y174.962 F60000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.390928
G1 F12000
M204 S8000
G1 X185.968 Y175.035 E.00505
G1 X185.622 Y175.035 E.00992
; Slow Down Start
; LINE_WIDTH: 0.383085
G1 F3000;_EXTRUDE_SET_SPEED
G1 X161.732 Y175.035 E.66897
G1 X161.6 Y175.008 E.00377
G1 X161.573 Y174.876 E.00377
G1 X161.573 Y169.124 E.16106
G1 X161.6 Y168.992 E.00377
G1 X161.732 Y168.965 E.00377
G1 X185.622 Y168.965 E.66897
; Slow Down End
; LINE_WIDTH: 0.38292
G1 F12000
G1 X185.908 Y168.965 E.00801
M204 S10000
G1 X185.968 Y168.965 F60000
; LINE_WIDTH: 0.399284
G1 F12000
M204 S8000
G1 X186.146 Y169.162 E.00781
G1 X186.146 Y174.672 E.16162
; LINE_WIDTH: 0.422474
G1 X186.169 Y174.74 E.00224
; LINE_WIDTH: 0.46808
G1 X186.192 Y174.808 E.00251
; LINE_WIDTH: 0.513687
G1 X186.215 Y174.876 E.00278
; LINE_WIDTH: 0.514852
G1 X186.186 Y174.905 E.00158
; LINE_WIDTH: 0.471575
G1 X186.157 Y174.933 E.00143
; LINE_WIDTH: 0.428299
G1 X186.128 Y174.962 E.00129
; LINE_WIDTH: 0.43014
G1 X186.229 Y174.955 E.0032
; LINE_WIDTH: 0.4771
G1 X186.329 Y174.949 E.00359
; LINE_WIDTH: 0.536024
G1 X186.429 Y174.942 E.00408
G1 X186.429 Y174.838 E.00424
; LINE_WIDTH: 0.522895
G1 X186.454 Y174.782 E.00239
; LINE_WIDTH: 0.473605
G1 X186.478 Y174.727 E.00215
; LINE_WIDTH: 0.39993
G1 X186.503 Y174.672 E.00178
G1 X186.503 Y168.984 E.16716
; LINE_WIDTH: 0.391295
G1 X186.028 Y168.967 E.01364
; COOLING_NODE: 1
; WIPE_START
G1 X186.503 Y168.984 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.4 I.721 J-.98 P1  F60000
G1 X178.906 Y163.398 Z11.4
G1 Z11
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.59299
G1 X161.21 Y156.602 E.22773
G1 X178.906 Y156.602 E.59299
G1 X178.906 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X179.139 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y163.79 E.5687
G1 X160.818 Y156.21 E.23529
G1 X175.139 Y156.21 E.44453
G1 X175.539 Y156.21 E.01242
G1 F10964.212
G1 X175.939 Y156.21 E.01242
G1 F9704.882
G1 X176.339 Y156.21 E.01242
G1 F8522.352
G1 X176.739 Y156.21 E.01242
G1 F7416.622
G1 X177.139 Y156.21 E.01242
G1 F6387.692
G1 X177.539 Y156.21 E.01242
G1 F5435.562
G1 X177.939 Y156.21 E.01242
G1 F4560.232
G1 X178.339 Y156.21 E.01242
G1 F3761.702
G1 X178.739 Y156.21 E.01242
G1 F3039.973
G1 X179.139 Y156.21 E.01242
G1 F2395.043
G1 X179.298 Y156.21 E.00494
G1 F2160
G1 X179.298 Y163.79 E.23529
G1 F2304.927
G1 X179.199 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X178.199 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.4 I1.217 J.017 P1  F60000
G1 X178.261 Y159.423 Z11.4
G1 Z11
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X176.165 Y157.328 E.09932
G1 X172.328 Y157.328 E.12861
G1 X177.673 Y162.673 E.2533
G1 X173.835 Y162.673 E.12861
G1 X168.49 Y157.328 E.2533
G1 X164.652 Y157.328 E.12861
G1 X169.997 Y162.673 E.2533
G1 X166.159 Y162.673 E.12861
G1 X161.935 Y158.449 E.20015
G1 X161.935 Y162.287 E.12861
G1 X162.504 Y162.856 E.02695
M204 S10000
G1 X178.082 Y156.965 F60000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.459321
G1 F12000
M204 S8000
G3 X178.481 Y157.027 I.1 J.669 E.01406
; LINE_WIDTH: 0.47477
G1 X178.492 Y162.876 E.20792
; LINE_WIDTH: 0.44343
G1 X178.486 Y162.924 E.00161
; LINE_WIDTH: 0.428491
G1 X178.481 Y162.973 E.00155
G1 X178.281 Y163.035 E.00662
; LINE_WIDTH: 0.38292
G1 X178.082 Y163.035 E.00559
; LINE_WIDTH: 0.399264
G1 X161.732 Y163.035 E.4796
G1 X161.6 Y163.008 E.00395
G1 X161.573 Y162.876 E.00395
G1 X161.573 Y157.124 E.16872
G1 X161.6 Y156.992 E.00395
G1 X161.732 Y156.965 E.00395
; LINE_WIDTH: 0.399883
G1 X167.162 Y156.965 E.15956
; LINE_WIDTH: 0.433809
G1 X172.592 Y156.965 E.17472
; LINE_WIDTH: 0.467734
G1 X178.022 Y156.965 E.18989
; COOLING_NODE: 2
; WIPE_START
G1 X177.022 Y156.965 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.4 I1.093 J-.535 P1  F60000
G1 X174.299 Y151.398 Z11.4
G1 Z11
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
M73 P88 R1
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.43862
G1 X161.21 Y144.602 E.22773
G1 X174.299 Y144.602 E.43862
G1 X174.299 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.616 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y151.79 E.42832
G1 X160.818 Y144.21 E.23529
G1 X172.616 Y144.21 E.36624
G1 X173.016 Y144.21 E.01242
G1 F11487.801
G1 X173.416 Y144.21 E.01242
G1 F10197.847
G1 X173.816 Y144.21 E.01242
G1 F8984.692
G1 X174.216 Y144.21 E.01242
G1 F7848.337
G1 X174.616 Y144.21 E.01242
G1 F6788.782
G1 X174.691 Y144.21 E.00231
G1 F6600
G1 X174.691 Y151.79 E.23529
G1 F6636.473
G1 X174.676 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X173.676 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.4 I1.216 J.054 P1  F60000
G1 X173.872 Y147.358 Z11.4
G1 Z11
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F18423.913
M204 S8000
G1 X171.842 Y145.328 E.09622
G1 X168.004 Y145.328 E.12861
G1 X173.348 Y150.672 E.2533
G1 X169.51 Y150.672 E.12861
G1 X164.166 Y145.328 E.2533
G1 X161.935 Y145.328 E.07474
G1 X161.935 Y146.935 E.05387
G1 X165.856 Y150.856 E.18579
M204 S10000
G1 X173.994 Y145.124 F60000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.39111
G1 F3000;_EXTRUDE_SET_SPEED
M204 S8000
G1 X173.994 Y150.876 E.16486
G1 X173.933 Y151.032 E.00481
G1 X161.732 Y151.035 E.34973
G1 X161.6 Y151.008 E.00386
G1 X161.573 Y150.876 E.00386
G1 X161.573 Y145.124 E.16486
G1 X161.6 Y144.992 E.00386
G1 X161.732 Y144.965 E.00386
G1 X173.892 Y144.965 E.34855
G1 X173.933 Y144.968 E.00118
G1 X173.972 Y145.068 E.00309
; Slow Down End
; WIPE_START
G1 X173.933 Y144.968 E-.04099
G1 X173.892 Y144.965 E-.01567
G1 X173.041 Y144.965 E-.32333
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
    

    

    
        M9711 M0 E0 U257 V159 Z11.4 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 11.2
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 56/60
; update layer progress
M73 L56
M991 S0 P55 ;notify layer change
M106 S255
; OBJECT_ID: 15
G1 X187.279 Y165.584 F60000
G1 Z11.2
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X187.279 Y167.462 E.05827
G1 X188.056 Y167.462 E.02413
G1 X188.156 Y167.561 E.00437
G1 X188.156 Y165.754 E.0561
G1 X189.033 Y165.754 E.02722
G1 X189.033 Y177.432 E.3625
M204 S10000
G1 X188.156 Y177.432 F60000
G1 F4800
M204 S8000
G1 X188.156 Y176.439 E.03084
G1 X188.056 Y176.538 E.00437
G1 X187.279 Y176.538 E.02413
G1 X187.279 Y177.432 E.02775
; COOLING_NODE: 0
; WIPE_START
G1 X187.279 Y176.538 E-.33966
G1 X187.385 Y176.538 E-.04034
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.6 I.353 J-1.165 P1  F60000
G1 X161.21 Y168.602 Z11.6
G1 Z11.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X187.231 Y168.602 E.87199
G1 X187.231 Y175.398 E.22773
G1 X161.21 Y175.398 E.87199
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X182.118 Y168.21 E.66118
G1 X182.518 Y168.21 E.01242
G1 F10730.417
G1 X182.918 Y168.21 E.01242
G1 F9484.997
G1 X183.318 Y168.21 E.01242
G1 F8316.378
G1 X183.718 Y168.21 E.01242
G1 F7224.559
G1 X184.118 Y168.21 E.01242
G1 F6209.539
G1 X184.518 Y168.21 E.01242
G1 F5271.32
G1 X184.918 Y168.21 E.01242
G1 F4409.901
G1 X185.318 Y168.21 E.01242
G1 F3625.281
G1 X185.718 Y168.21 E.01242
G1 F2917.462
G1 X186.118 Y168.21 E.01242
G1 F2286.443
G1 X186.518 Y168.21 E.01242
G1 F1732.224
G1 X186.918 Y168.21 E.01242
G1 F1254.804
G1 X187.318 Y168.21 E.01242
G1 F854.185
G1 X187.623 Y168.21 E.00948
G1 F600
G1 X187.623 Y175.79 E.23529
M106 S193.8
M106 S255
G1 F854.185
G1 X187.318 Y175.79 E.00948
G1 F1254.804
G1 X186.918 Y175.79 E.01242
G1 F1732.224
G1 X186.518 Y175.79 E.01242
G1 F2286.443
G1 X186.118 Y175.79 E.01242
G1 F2917.462
G1 X185.718 Y175.79 E.01242
G1 F3625.281
G1 X185.318 Y175.79 E.01242
G1 F4409.901
G1 X184.918 Y175.79 E.01242
G1 F5271.32
G1 X184.518 Y175.79 E.01242
G1 F6209.539
G1 X184.118 Y175.79 E.01242
G1 F7224.559
G1 X183.718 Y175.79 E.01242
G1 F8316.378
G1 X183.318 Y175.79 E.01242
G1 F9484.997
G1 X182.918 Y175.79 E.01242
G1 F10730.417
G1 X182.518 Y175.79 E.01242
G1 F12000
G1 X182.118 Y175.79 E.01242
G1 X160.818 Y175.79 E.66118
G1 X160.818 Y168.27 E.23343
; WIPE_START
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.6 I-.873 J.848 P1  F60000
G1 X162.306 Y168.769 Z11.6
G1 Z11.2
G1 E.4 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40882
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S8000
G1 X161.579 Y169.496 E.0555
G1 X161.579 Y170.144 E.03506
G1 X162.752 Y168.972 E.0896
G1 X163.401 Y168.972 E.03506
G1 X161.579 Y170.793 E.13918
G1 X161.579 Y171.442 E.03506
G1 X164.05 Y168.972 E.18876
G1 X164.699 Y168.972 E.03506
G1 X161.579 Y172.091 E.23834
G1 X161.579 Y172.74 E.03506
G1 X165.348 Y168.972 E.28792
G1 X165.997 Y168.972 E.03506
G1 X161.579 Y173.389 E.3375
G1 X161.579 Y174.038 E.03506
G1 X166.645 Y168.972 E.38707
G1 X167.294 Y168.972 E.03506
G1 X161.579 Y174.687 E.43665
G1 X161.579 Y175.028 E.01846
G1 X161.887 Y175.028 E.0166
G1 X167.943 Y168.972 E.46276
G1 X168.592 Y168.972 E.03506
G1 X162.536 Y175.028 E.46276
G1 X163.184 Y175.028 E.03506
G1 X169.241 Y168.972 E.46276
G1 X169.89 Y168.972 E.03506
G1 X163.833 Y175.028 E.46276
G1 X164.482 Y175.028 E.03506
G1 X170.539 Y168.972 E.46276
G1 X171.187 Y168.972 E.03506
G1 X165.131 Y175.028 E.46276
G1 X165.78 Y175.028 E.03506
G1 X171.836 Y168.972 E.46276
G1 X172.485 Y168.972 E.03506
G1 X166.429 Y175.028 E.46276
G1 X167.078 Y175.028 E.03506
G1 X173.134 Y168.972 E.46276
G1 X173.783 Y168.972 E.03506
G1 X167.727 Y175.028 E.46276
G1 X168.375 Y175.028 E.03506
G1 X174.432 Y168.972 E.46276
G1 X175.081 Y168.972 E.03506
G1 X169.024 Y175.028 E.46276
G1 X169.673 Y175.028 E.03506
G1 X175.73 Y168.972 E.46276
G1 X176.378 Y168.972 E.03506
G1 X170.322 Y175.028 E.46276
G1 X170.971 Y175.028 E.03506
G1 X177.027 Y168.972 E.46276
G1 X177.676 Y168.972 E.03506
M73 P89 R1
G1 X171.62 Y175.028 E.46276
G1 X172.269 Y175.028 E.03506
G1 X178.325 Y168.972 E.46276
G1 X178.974 Y168.972 E.03506
G1 X172.918 Y175.028 E.46276
G1 X173.566 Y175.028 E.03506
G1 X179.623 Y168.972 E.46276
G1 X180.272 Y168.972 E.03506
G1 X174.215 Y175.028 E.46276
G1 X174.864 Y175.028 E.03506
G1 X180.921 Y168.972 E.46276
G1 X181.569 Y168.972 E.03506
G1 X175.513 Y175.028 E.46276
G1 X176.162 Y175.028 E.03506
G1 X182.218 Y168.972 E.46276
G1 X182.867 Y168.972 E.03506
G1 X176.811 Y175.028 E.46276
G1 X177.46 Y175.028 E.03506
G1 X183.516 Y168.972 E.46276
G1 X184.165 Y168.972 E.03506
G1 X178.108 Y175.028 E.46276
G1 X178.757 Y175.028 E.03506
G1 X184.814 Y168.972 E.46276
G1 X185.463 Y168.972 E.03506
G1 X179.406 Y175.028 E.46276
G1 X180.055 Y175.028 E.03506
G1 X186.111 Y168.972 E.46276
G1 X186.418 Y168.972 E.01658
G1 X186.418 Y169.314 E.01848
G1 X180.704 Y175.028 E.43662
G1 X181.353 Y175.028 E.03506
G1 X186.418 Y169.963 E.38704
G1 X186.418 Y170.612 E.03506
G1 X182.002 Y175.028 E.33746
G1 X182.651 Y175.028 E.03506
G1 X186.418 Y171.261 E.28788
G1 X186.418 Y171.909 E.03506
G1 X183.299 Y175.028 E.23831
G1 X183.948 Y175.028 E.03506
G1 X186.418 Y172.558 E.18873
G1 X186.418 Y173.207 E.03506
G1 X184.597 Y175.028 E.13915
G1 X185.246 Y175.028 E.03506
G1 X186.418 Y173.856 E.08957
G1 X186.418 Y174.505 E.03506
G1 X185.692 Y175.231 E.05546
M106 S193.8
M106 S255
M204 S10000
G1 X186.836 Y175.002 F60000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42752
; LAYER_HEIGHT: 0.2
G1 F15000
M204 S8000
G1 X186.836 Y169.058 E.18819
; COOLING_NODE: 1
; WIPE_START
G1 X186.836 Y170.058 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.6 I.794 J-.922 P1  F60000
G1 X179.106 Y163.398 Z11.6
G1 Z11.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.5997
G1 X161.21 Y156.602 E.22773
G1 X179.106 Y156.602 E.5997
G1 X179.106 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X179.339 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y163.79 E.57491
G1 X160.818 Y156.21 E.23529
G1 X175.339 Y156.21 E.45074
G1 X175.739 Y156.21 E.01242
G1 F10964.212
G1 X176.139 Y156.21 E.01242
G1 F9704.882
G1 X176.539 Y156.21 E.01242
G1 F8522.352
G1 X176.939 Y156.21 E.01242
G1 F7416.622
G1 X177.339 Y156.21 E.01242
G1 F6387.692
G1 X177.739 Y156.21 E.01242
G1 F5435.562
G1 X178.139 Y156.21 E.01242
G1 F4560.232
G1 X178.539 Y156.21 E.01242
G1 F3761.702
G1 X178.939 Y156.21 E.01242
G1 F3039.973
G1 X179.339 Y156.21 E.01242
G1 F2395.043
G1 X179.498 Y156.21 E.00494
G1 F2160
G1 X179.498 Y163.79 E.23529
G1 F2304.927
G1 X179.399 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X178.399 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.6 I.992 J-.704 P1  F60000
G1 X178.002 Y163.231 Z11.6
G1 Z11.2
G1 E.4 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.41074
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S8000
G1 X178.732 Y162.501 E.0563
G1 X178.732 Y161.849 E.03554
G1 X177.553 Y163.028 E.09094
G1 X176.901 Y163.028 E.03554
G1 X178.732 Y161.198 E.14119
G1 X178.732 Y160.546 E.03554
G1 X176.25 Y163.028 E.19145
G1 X175.598 Y163.028 E.03554
G1 X178.732 Y159.894 E.2417
G1 X178.732 Y159.243 E.03554
G1 X174.946 Y163.028 E.29196
G1 X174.295 Y163.028 E.03554
G1 X178.732 Y158.591 E.34221
G1 X178.732 Y157.94 E.03554
G1 X173.643 Y163.028 E.39246
G1 X172.992 Y163.028 E.03554
G1 X178.732 Y157.288 E.44272
G1 X178.732 Y156.972 E.01725
G1 X178.396 Y156.972 E.01829
G1 X172.34 Y163.028 E.46711
G1 X171.688 Y163.028 E.03554
G1 X177.745 Y156.972 E.46711
G1 X177.093 Y156.972 E.03554
G1 X171.037 Y163.028 E.46711
G1 X170.385 Y163.028 E.03554
G1 X176.442 Y156.972 E.46711
G1 X175.79 Y156.972 E.03554
G1 X169.734 Y163.028 E.46712
G1 X169.082 Y163.028 E.03554
G1 X175.139 Y156.972 E.46712
G1 X174.487 Y156.972 E.03554
G1 X168.431 Y163.028 E.46712
G1 X167.779 Y163.028 E.03554
G1 X173.835 Y156.972 E.46712
G1 X173.184 Y156.972 E.03554
G1 X167.127 Y163.028 E.46712
G1 X166.476 Y163.028 E.03554
G1 X172.532 Y156.972 E.46712
G1 X171.881 Y156.972 E.03554
G1 X165.824 Y163.028 E.46712
G1 X165.173 Y163.028 E.03554
G1 X171.229 Y156.972 E.46712
G1 X170.577 Y156.972 E.03554
G1 X164.521 Y163.028 E.46712
G1 X163.869 Y163.028 E.03554
M73 P90 R1
G1 X169.926 Y156.972 E.46712
G1 X169.274 Y156.972 E.03554
G1 X163.218 Y163.028 E.46712
G1 X162.566 Y163.028 E.03554
G1 X168.623 Y156.972 E.46712
G1 X167.971 Y156.972 E.03554
G1 X161.915 Y163.028 E.46712
G1 X161.579 Y163.028 E.01828
G1 X161.579 Y162.712 E.01726
G1 X167.319 Y156.972 E.44271
G1 X166.668 Y156.972 E.03554
G1 X161.579 Y162.06 E.39246
G1 X161.579 Y161.409 E.03554
G1 X166.016 Y156.972 E.3422
G1 X165.365 Y156.972 E.03554
G1 X161.579 Y160.757 E.29195
G1 X161.579 Y160.105 E.03554
G1 X164.713 Y156.972 E.24169
G1 X164.062 Y156.972 E.03554
G1 X161.58 Y159.454 E.19144
G1 X161.58 Y158.802 E.03554
G1 X163.41 Y156.972 E.14118
G1 X162.758 Y156.972 E.03554
G1 X161.58 Y158.151 E.09093
G1 X161.58 Y157.499 E.03554
G1 X162.309 Y156.769 E.05629
M106 S193.8
M106 S255
; COOLING_NODE: 2
; WIPE_START
G1 X161.602 Y157.476 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.6 I.522 J1.099 P1  F60000
G1 X174.414 Y151.398 Z11.6
G1 Z11.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.44249
G1 X161.21 Y144.602 E.22773
G1 X174.414 Y144.602 E.44249
G1 X174.414 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.732 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y151.79 E.43191
G1 X160.818 Y144.21 E.23529
G1 X172.732 Y144.21 E.36982
G1 X173.132 Y144.21 E.01242
G1 F11487.801
G1 X173.532 Y144.21 E.01242
G1 F10197.847
G1 X173.932 Y144.21 E.01242
G1 F8984.692
G1 X174.332 Y144.21 E.01242
G1 F7848.337
G1 X174.732 Y144.21 E.01242
G1 F6788.782
G1 X174.806 Y144.21 E.00231
G1 F6600
G1 X174.806 Y151.79 E.23529
G1 F6636.473
G1 X174.792 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X173.792 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.6 I.931 J-.784 P1  F60000
G1 X173.321 Y151.231 Z11.6
G1 Z11.2
G1 E.4 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40776
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S8000
G1 X174.044 Y150.507 E.055
G1 X174.044 Y149.86 E.0348
G1 X172.876 Y151.028 E.08882
G1 X172.229 Y151.028 E.0348
G1 X174.044 Y149.212 E.13803
G1 X174.044 Y148.565 E.0348
G1 X171.581 Y151.028 E.18724
G1 X170.934 Y151.028 E.0348
G1 X174.044 Y147.918 E.23644
G1 X174.044 Y147.27 E.0348
G1 X170.287 Y151.028 E.28565
G1 X169.639 Y151.028 E.0348
G1 X174.044 Y146.623 E.33486
G1 X174.044 Y145.975 E.0348
G1 X168.992 Y151.028 E.38407
G1 X168.344 Y151.028 E.0348
G1 X174.044 Y145.328 E.43328
G1 X174.044 Y144.972 E.01915
G1 X173.753 Y144.972 E.01564
G1 X167.697 Y151.028 E.46036
G1 X167.05 Y151.028 E.0348
G1 X173.106 Y144.972 E.46036
G1 X172.459 Y144.972 E.0348
G1 X166.402 Y151.028 E.46036
G1 X165.755 Y151.028 E.0348
G1 X171.811 Y144.972 E.46036
G1 X171.164 Y144.972 E.0348
G1 X165.108 Y151.028 E.46036
G1 X164.46 Y151.028 E.0348
G1 X170.517 Y144.972 E.46036
G1 X169.869 Y144.972 E.0348
G1 X163.813 Y151.028 E.46036
G1 X163.165 Y151.028 E.0348
G1 X169.222 Y144.972 E.46036
G1 X168.574 Y144.972 E.0348
G1 X162.518 Y151.028 E.46036
G1 X161.871 Y151.028 E.0348
G1 X167.927 Y144.972 E.46036
G1 X167.28 Y144.972 E.0348
G1 X161.579 Y150.672 E.43329
G1 X161.579 Y150.025 E.0348
G1 X166.632 Y144.972 E.38408
G1 X165.985 Y144.972 E.0348
G1 X161.579 Y149.377 E.33487
G1 X161.579 Y148.73 E.0348
G1 X165.338 Y144.972 E.28566
G1 X164.69 Y144.972 E.0348
G1 X161.579 Y148.083 E.23646
G1 X161.579 Y147.435 E.0348
G1 X164.043 Y144.972 E.18725
G1 X163.396 Y144.972 E.0348
G1 X161.579 Y146.788 E.13804
G1 X161.579 Y146.14 E.0348
G1 X162.748 Y144.972 E.08883
G1 X162.101 Y144.972 E.0348
G1 X161.377 Y145.696 E.05502
M106 S193.8
; WIPE_START
G1 X162.084 Y144.988 E-.38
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
    

    

    
        M9711 M0 E0 U257 V159 Z11.6 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 11.4
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 57/60
; update layer progress
M73 L57
M991 S0 P56 ;notify layer change
M106 S255
; OBJECT_ID: 15
G1 X189.555 Y166.139 F60000
G1 Z11.4
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X186.508 Y166.139 E.09458
G1 X186.508 Y167.017 E.02722
G1 X189.386 Y167.017 E.08932
G1 X189.386 Y167.894 E.02722
G1 X188.915 Y167.894 E.01461
G1 X188.915 Y168.771 E.02722
G1 X189.386 Y168.771 E.01461
G1 X189.386 Y169.648 E.02722
G1 X188.915 Y169.648 E.01461
G1 X188.915 Y170.525 E.02722
G1 X189.386 Y170.525 E.01461
G1 X189.386 Y171.402 E.02722
G1 X188.915 Y171.402 E.01461
G1 X188.915 Y172.279 E.02722
G1 X189.386 Y172.279 E.01461
G1 X189.386 Y173.156 E.02722
G1 X188.915 Y173.156 E.01461
G1 X188.915 Y174.033 E.02722
G1 X189.386 Y174.033 E.01461
G1 X189.386 Y174.91 E.02722
G1 X188.915 Y174.91 E.01461
G1 X188.915 Y175.787 E.02722
G1 X189.386 Y175.787 E.01461
G1 X189.386 Y176.664 E.02722
G1 X186.338 Y176.664 E.09458
; COOLING_NODE: 0
; WIPE_START
G1 X187.338 Y176.664 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.8 I.359 J-1.163 P1  F60000
G1 X161.21 Y168.602 Z11.8
G1 Z11.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X187.578 Y168.602 E.8836
G1 X187.578 Y175.398 E.22773
G1 X161.21 Y175.398 E.8836
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X182.464 Y168.21 E.67193
G1 X182.864 Y168.21 E.01242
G1 F10730.417
G1 X183.264 Y168.21 E.01242
M73 P91 R1
G1 F9484.997
G1 X183.664 Y168.21 E.01242
G1 F8316.378
G1 X184.064 Y168.21 E.01242
G1 F7224.559
G1 X184.464 Y168.21 E.01242
G1 F6209.539
G1 X184.864 Y168.21 E.01242
G1 F5271.32
G1 X185.264 Y168.21 E.01242
G1 F4409.901
G1 X185.664 Y168.21 E.01242
G1 F3625.281
G1 X186.064 Y168.21 E.01242
G1 F2917.462
G1 X186.464 Y168.21 E.01242
G1 F2286.443
G1 X186.864 Y168.21 E.01242
G1 F1732.224
G1 X187.264 Y168.21 E.01242
G1 F1254.804
G1 X187.664 Y168.21 E.01242
G1 F854.185
G1 X187.97 Y168.21 E.00948
G1 F600
G1 X187.97 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X187.664 Y175.79 E.00948
G1 F1254.804
G1 X187.264 Y175.79 E.01242
G1 F1732.224
G1 X186.864 Y175.79 E.01242
G1 F2286.443
G1 X186.464 Y175.79 E.01242
G1 F2917.462
G1 X186.064 Y175.79 E.01242
G1 F3625.281
G1 X185.664 Y175.79 E.01242
G1 F4409.901
G1 X185.264 Y175.79 E.01242
G1 F5271.32
G1 X184.864 Y175.79 E.01242
G1 F6209.539
G1 X184.464 Y175.79 E.01242
G1 F7224.559
G1 X184.064 Y175.79 E.01242
G1 F8316.378
G1 X183.664 Y175.79 E.01242
G1 F9484.997
G1 X183.264 Y175.79 E.01242
G1 F10730.417
G1 X182.864 Y175.79 E.01242
G1 F12000
G1 X182.464 Y175.79 E.01242
G1 X160.818 Y175.79 E.67193
G1 X160.818 Y168.27 E.23343
; WIPE_START
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.8 I-1.214 J-.087 P1  F60000
G1 X161.373 Y174.47 Z11.8
G1 Z11.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42064
G1 F15000
M204 S8000
G1 X161.968 Y175.065 E.02614
G1 X162.502 Y175.065 E.01661
G1 X161.543 Y174.106 E.04217
G1 X161.543 Y173.572 E.01661
G1 X163.036 Y175.065 E.06566
G1 X163.57 Y175.065 E.01661
G1 X161.543 Y173.038 E.08915
G1 X161.543 Y172.503 E.01661
G1 X164.104 Y175.065 E.11263
G1 X164.639 Y175.065 E.01661
G1 X161.543 Y171.969 E.13612
G1 X161.543 Y171.435 E.01661
G1 X165.173 Y175.065 E.15961
G1 X165.707 Y175.065 E.01661
G1 X161.543 Y170.901 E.1831
G1 X161.543 Y170.367 E.01661
G1 X166.241 Y175.065 E.20659
G1 X166.775 Y175.065 E.01661
G1 X161.543 Y169.832 E.23008
G1 X161.543 Y169.298 E.01661
G1 X167.309 Y175.065 E.25357
G1 X167.844 Y175.065 E.01661
G1 X161.714 Y168.935 E.26953
G1 X162.248 Y168.935 E.01661
G1 X168.378 Y175.065 E.26953
G1 X168.912 Y175.065 E.01661
G1 X162.782 Y168.935 E.26953
G1 X163.317 Y168.935 E.01661
G1 X169.446 Y175.065 E.26953
G1 X169.98 Y175.065 E.01661
G1 X163.851 Y168.935 E.26953
G1 X164.385 Y168.935 E.01661
G1 X170.515 Y175.065 E.26953
G1 X171.049 Y175.065 E.01661
G1 X164.919 Y168.935 E.26953
G1 X165.453 Y168.935 E.01661
G1 X171.583 Y175.065 E.26953
G1 X172.117 Y175.065 E.01661
G1 X165.987 Y168.935 E.26953
G1 X166.522 Y168.935 E.01661
G1 X172.651 Y175.065 E.26953
G1 X173.185 Y175.065 E.01661
G1 X167.056 Y168.935 E.26953
G1 X167.59 Y168.935 E.01661
G1 X173.72 Y175.065 E.26953
G1 X174.254 Y175.065 E.01661
G1 X168.124 Y168.935 E.26953
G1 X168.658 Y168.935 E.01661
G1 X174.788 Y175.065 E.26953
G1 X175.322 Y175.065 E.01661
G1 X169.193 Y168.935 E.26953
G1 X169.727 Y168.935 E.01661
G1 X175.856 Y175.065 E.26953
G1 X176.39 Y175.065 E.01661
G1 X170.261 Y168.935 E.26953
G1 X170.795 Y168.935 E.01661
G1 X176.925 Y175.065 E.26953
G1 X177.459 Y175.065 E.01661
G1 X171.329 Y168.935 E.26953
G1 X171.863 Y168.935 E.01661
G1 X177.993 Y175.065 E.26953
G1 X178.527 Y175.065 E.01661
G1 X172.398 Y168.935 E.26953
G1 X172.932 Y168.935 E.01661
G1 X179.061 Y175.065 E.26953
G1 X179.596 Y175.065 E.01661
G1 X173.466 Y168.935 E.26953
G1 X174 Y168.935 E.01661
G1 X180.13 Y175.065 E.26953
G1 X180.664 Y175.065 E.01661
G1 X174.534 Y168.935 E.26953
G1 X175.068 Y168.935 E.01661
G1 X181.198 Y175.065 E.26953
G1 X181.732 Y175.065 E.01661
G1 X175.603 Y168.935 E.26953
G1 X176.137 Y168.935 E.01661
G1 X182.266 Y175.065 E.26953
G1 X182.801 Y175.065 E.01661
G1 X176.671 Y168.935 E.26953
G1 X177.205 Y168.935 E.01661
G1 X183.335 Y175.065 E.26953
G1 X183.869 Y175.065 E.01661
G1 X177.739 Y168.935 E.26953
G1 X178.274 Y168.935 E.01661
G1 X184.403 Y175.065 E.26953
G1 X184.937 Y175.065 E.01661
G1 X178.808 Y168.935 E.26953
G1 X179.342 Y168.935 E.01661
G1 X185.471 Y175.065 E.26953
G1 X186.006 Y175.065 E.01661
G1 X179.876 Y168.935 E.26953
G1 X180.41 Y168.935 E.01661
G1 X186.54 Y175.065 E.26953
G1 X187.074 Y175.065 E.01661
G1 X180.944 Y168.935 E.26953
G1 X181.479 Y168.935 E.01661
G1 X187.245 Y174.701 E.25355
G1 X187.245 Y174.167 E.01661
G1 X182.013 Y168.935 E.23006
G1 X182.547 Y168.935 E.01661
G1 X187.245 Y173.633 E.20657
G1 X187.245 Y173.099 E.01661
G1 X183.081 Y168.935 E.18308
G1 X183.615 Y168.935 E.01661
G1 X187.245 Y172.565 E.15959
G1 X187.245 Y172.03 E.01661
G1 X184.149 Y168.935 E.1361
G1 X184.684 Y168.935 E.01661
G1 X187.245 Y171.496 E.11261
G1 X187.245 Y170.962 E.01661
G1 X185.218 Y168.935 E.08912
G1 X185.752 Y168.935 E.01661
G1 X187.245 Y170.428 E.06564
G1 X187.245 Y169.894 E.01661
G1 X186.286 Y168.935 E.04215
G1 X186.82 Y168.935 E.01661
G1 X187.414 Y169.529 E.02612
; COOLING_NODE: 1
; WIPE_START
G1 X186.82 Y168.935 E-.31919
G1 X186.66 Y168.935 E-.06081
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.8 I.732 J-.972 P1  F60000
G1 X179.306 Y163.398 Z11.8
G1 Z11.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.6064
G1 X161.21 Y156.602 E.22773
G1 X179.306 Y156.602 E.6064
G1 X179.306 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X179.539 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y163.79 E.58111
G1 X160.818 Y156.21 E.23529
G1 X175.539 Y156.21 E.45695
G1 X175.939 Y156.21 E.01242
G1 F10964.212
G1 X176.339 Y156.21 E.01242
G1 F9704.882
G1 X176.739 Y156.21 E.01242
G1 F8522.352
G1 X177.139 Y156.21 E.01242
G1 F7416.622
G1 X177.539 Y156.21 E.01242
G1 F6387.692
G1 X177.939 Y156.21 E.01242
G1 F5435.562
G1 X178.339 Y156.21 E.01242
G1 F4560.232
G1 X178.739 Y156.21 E.01242
G1 F3761.702
G1 X179.139 Y156.21 E.01242
G1 F3039.973
G1 X179.539 Y156.21 E.01242
G1 F2395.043
G1 X179.698 Y156.21 E.00494
G1 F2160
G1 X179.698 Y163.79 E.23529
G1 F2304.927
G1 X179.599 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X178.599 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.8 I1.212 J.105 P1  F60000
G1 X179.142 Y157.538 Z11.8
G1 Z11.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42496
G1 F15000
M204 S8000
G1 X178.539 Y156.935 E.02682
G1 X177.999 Y156.935 E.01699
G1 X178.972 Y157.909 E.04331
G1 X178.972 Y158.449 E.01699
G1 X177.458 Y156.935 E.06734
G1 X176.918 Y156.935 E.01699
G1 X178.972 Y158.99 E.09137
G1 X178.972 Y159.53 E.01699
G1 X176.378 Y156.935 E.1154
G1 X175.838 Y156.935 E.01699
G1 X178.972 Y160.07 E.13943
G1 X178.972 Y160.61 E.01699
G1 X175.297 Y156.935 E.16346
G1 X174.757 Y156.935 E.01699
G1 X178.972 Y161.151 E.18748
G1 X178.972 Y161.691 E.01699
G1 X174.217 Y156.935 E.21151
G1 X173.676 Y156.935 E.01699
G1 X178.972 Y162.231 E.23554
G1 X178.972 Y162.772 E.01699
G1 X173.136 Y156.935 E.25957
G1 X172.596 Y156.935 E.01699
G1 X178.725 Y163.065 E.27262
G1 X178.185 Y163.065 E.01699
G1 X172.056 Y156.935 E.27262
G1 X171.515 Y156.935 E.01699
G1 X177.645 Y163.065 E.27262
G1 X177.105 Y163.065 E.01699
G1 X170.975 Y156.935 E.27262
G1 X170.435 Y156.935 E.01699
G1 X176.564 Y163.065 E.27262
G1 X176.024 Y163.065 E.01699
G1 X169.894 Y156.935 E.27262
G1 X169.354 Y156.935 E.01699
G1 X175.484 Y163.065 E.27262
G1 X174.943 Y163.065 E.01699
G1 X168.814 Y156.935 E.27262
G1 X168.274 Y156.935 E.01699
G1 X174.403 Y163.065 E.27262
G1 X173.863 Y163.065 E.01699
G1 X167.733 Y156.935 E.27262
G1 X167.193 Y156.935 E.01699
G1 X173.323 Y163.065 E.27262
G1 X172.782 Y163.065 E.01699
G1 X166.653 Y156.935 E.27262
G1 X166.112 Y156.935 E.01699
G1 X172.242 Y163.065 E.27262
G1 X171.702 Y163.065 E.01699
G1 X165.572 Y156.935 E.27262
G1 X165.032 Y156.935 E.01699
G1 X171.161 Y163.065 E.27262
G1 X170.621 Y163.065 E.01699
M73 P92 R1
G1 X164.492 Y156.935 E.27262
G1 X163.951 Y156.935 E.01699
G1 X170.081 Y163.065 E.27262
G1 X169.541 Y163.065 E.01699
G1 X163.411 Y156.935 E.27262
G1 X162.871 Y156.935 E.01699
G1 X169 Y163.065 E.27262
G1 X168.46 Y163.065 E.01699
G1 X162.33 Y156.935 E.27262
G1 X161.79 Y156.935 E.01699
G1 X167.92 Y163.065 E.27262
G1 X167.379 Y163.065 E.01699
G1 X161.543 Y157.228 E.25958
G1 X161.543 Y157.769 E.01699
G1 X166.839 Y163.065 E.23555
G1 X166.299 Y163.065 E.01699
G1 X161.543 Y158.309 E.21152
G1 X161.543 Y158.849 E.01699
G1 X165.759 Y163.065 E.18749
G1 X165.218 Y163.065 E.01699
G1 X161.543 Y159.389 E.16347
G1 X161.543 Y159.93 E.01699
G1 X164.678 Y163.065 E.13944
G1 X164.138 Y163.065 E.01699
G1 X161.543 Y160.47 E.11541
G1 X161.543 Y161.01 E.01699
G1 X163.597 Y163.065 E.09138
G1 X163.057 Y163.065 E.01699
G1 X161.543 Y161.551 E.06735
G1 X161.543 Y162.091 E.01699
G1 X162.517 Y163.065 E.04332
G1 X161.977 Y163.065 E.01699
G1 X161.373 Y162.461 E.02683
; COOLING_NODE: 2
; WIPE_START
G1 X161.977 Y163.065 E-.32424
G1 X162.123 Y163.065 E-.05577
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.8 I.834 J.887 P1  F60000
G1 X174.53 Y151.398 Z11.8
G1 Z11.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.44636
G1 X161.21 Y144.602 E.22773
G1 X174.53 Y144.602 E.44636
G1 X174.53 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.847 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y151.79 E.43549
G1 X160.818 Y144.21 E.23529
G1 X172.847 Y144.21 E.37341
G1 X173.247 Y144.21 E.01242
G1 F11487.801
G1 X173.647 Y144.21 E.01242
G1 F10197.847
G1 X174.047 Y144.21 E.01242
G1 F8984.692
G1 X174.447 Y144.21 E.01242
G1 F7848.337
G1 X174.847 Y144.21 E.01242
G1 F6788.782
G1 X174.922 Y144.21 E.00231
G1 F6600
G1 X174.922 Y151.79 E.23529
G1 F6636.473
G1 X174.907 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X173.907 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z11.8 I1.214 J.089 P1  F60000
G1 X174.366 Y145.542 Z11.8
G1 Z11.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42666
G1 F15000
M204 S8000
G1 X173.759 Y144.935 E.0271
G1 X173.217 Y144.935 E.01714
G1 X174.197 Y145.915 E.04377
G1 X174.197 Y146.458 E.01714
G1 X172.674 Y144.935 E.06801
G1 X172.131 Y144.935 E.01714
G1 X174.197 Y147 E.09226
G1 X174.197 Y147.543 E.01714
G1 X171.589 Y144.935 E.1165
G1 X171.046 Y144.935 E.01714
G1 X174.197 Y148.086 E.14074
G1 X174.197 Y148.628 E.01714
G1 X170.503 Y144.935 E.16499
G1 X169.961 Y144.935 E.01714
G1 X174.197 Y149.171 E.18923
G1 X174.197 Y149.714 E.01714
G1 X169.418 Y144.935 E.21348
G1 X168.875 Y144.935 E.01714
G1 X174.197 Y150.257 E.23772
G1 X174.197 Y150.799 E.01714
G1 X168.333 Y144.935 E.26196
G1 X167.79 Y144.935 E.01714
G1 X173.919 Y151.065 E.27383
G1 X173.377 Y151.065 E.01714
G1 X167.247 Y144.935 E.27383
G1 X166.705 Y144.935 E.01714
G1 X172.834 Y151.065 E.27383
G1 X172.291 Y151.065 E.01714
G1 X166.162 Y144.935 E.27383
G1 X165.619 Y144.935 E.01714
G1 X171.749 Y151.065 E.27383
G1 X171.206 Y151.065 E.01714
G1 X165.076 Y144.935 E.27383
G1 X164.534 Y144.935 E.01714
G1 X170.663 Y151.065 E.27383
G1 X170.121 Y151.065 E.01714
G1 X163.991 Y144.935 E.27383
G1 X163.448 Y144.935 E.01714
G1 X169.578 Y151.065 E.27383
G1 X169.035 Y151.065 E.01714
G1 X162.906 Y144.935 E.27383
G1 X162.363 Y144.935 E.01714
G1 X168.493 Y151.065 E.27383
G1 X167.95 Y151.065 E.01714
G1 X161.82 Y144.935 E.27383
G1 X161.543 Y144.935 E.00876
G1 X161.543 Y145.201 E.00838
G1 X167.407 Y151.065 E.26198
G1 X166.864 Y151.065 E.01714
G1 X161.543 Y145.743 E.23773
G1 X161.543 Y146.286 E.01714
G1 X166.322 Y151.065 E.21349
G1 X165.779 Y151.065 E.01714
G1 X161.543 Y146.829 E.18924
G1 X161.543 Y147.371 E.01714
G1 X165.236 Y151.065 E.165
G1 X164.694 Y151.065 E.01714
G1 X161.543 Y147.914 E.14076
G1 X161.543 Y148.457 E.01714
G1 X164.151 Y151.065 E.11651
G1 X163.608 Y151.065 E.01714
G1 X161.543 Y148.999 E.09227
G1 X161.543 Y149.542 E.01714
G1 X163.066 Y151.065 E.06802
G1 X162.523 Y151.065 E.01714
G1 X161.543 Y150.085 E.04378
G1 X161.543 Y150.627 E.01714
G1 X162.15 Y151.234 E.02712
; WIPE_START
G1 X161.543 Y150.627 E-.32621
G1 X161.543 Y150.486 E-.05379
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
    

    

    
        M9711 M0 E0 U257 V159 Z11.8 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 11.6
; LAYER_HEIGHT: 0.200001
; layer num/total_layer_count: 58/60
; update layer progress
M73 L58
M991 S0 P57 ;notify layer change
; OBJECT_ID: 15
G1 X187.279 Y165.584 F60000
G1 Z11.6
G1 E.4 F1800
; FEATURE: Support interface
; LINE_WIDTH: 0.42
G1 F4800
M204 S8000
G1 X187.279 Y167.462 E.05827
G1 X188.156 Y167.462 E.02722
G1 X188.156 Y165.754 E.053
G1 X189.033 Y165.754 E.02722
G1 X189.033 Y167.851 E.0651
; WIPE_START
G1 X189.033 Y166.851 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12 I-1.197 J-.221 P1  F60000
G1 X187.279 Y176.369 Z12
G1 Z11.6
G1 E.4 F1800
G1 F4800
M204 S8000
G1 X187.279 Y177.263 E.02775
G1 X188.156 Y177.263 E.02722
G1 X188.156 Y176.538 E.02248
G1 X188.749 Y176.538 E.01841
G3 X189.033 Y176.388 I.217 J.067 E.01107
G1 X189.033 Y177.432 E.0324
; COOLING_NODE: 0
; WIPE_START
G1 X189.033 Y176.432 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12 I.33 J-1.171 P1  F60000
G1 X161.21 Y168.602 Z12
G1 Z11.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X187.924 Y168.602 E.89521
G1 X187.924 Y175.398 E.22773
G1 X161.21 Y175.398 E.89521
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X182.811 Y168.21 E.68269
G1 X183.211 Y168.21 E.01242
G1 F10730.417
G1 X183.611 Y168.21 E.01242
G1 F9484.997
G1 X184.011 Y168.21 E.01242
G1 F8316.378
G1 X184.411 Y168.21 E.01242
G1 F7224.559
G1 X184.811 Y168.21 E.01242
G1 F6209.539
G1 X185.211 Y168.21 E.01242
G1 F5271.32
G1 X185.611 Y168.21 E.01242
G1 F4409.901
G1 X186.011 Y168.21 E.01242
G1 F3625.281
G1 X186.411 Y168.21 E.01242
G1 F2917.462
G1 X186.811 Y168.21 E.01242
G1 F2286.443
G1 X187.211 Y168.21 E.01242
G1 F1732.224
G1 X187.611 Y168.21 E.01242
G1 F1254.804
G1 X188.011 Y168.21 E.01242
G1 F854.185
G1 X188.316 Y168.21 E.00948
G1 F600
G1 X188.316 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X188.011 Y175.79 E.00948
G1 F1254.804
G1 X187.611 Y175.79 E.01242
G1 F1732.224
G1 X187.211 Y175.79 E.01242
G1 F2286.443
G1 X186.811 Y175.79 E.01242
G1 F2917.462
G1 X186.411 Y175.79 E.01242
G1 F3625.281
G1 X186.011 Y175.79 E.01242
G1 F4409.901
G1 X185.611 Y175.79 E.01242
G1 F5271.32
G1 X185.211 Y175.79 E.01242
G1 F6209.539
G1 X184.811 Y175.79 E.01242
G1 F7224.559
G1 X184.411 Y175.79 E.01242
G1 F8316.378
G1 X184.011 Y175.79 E.01242
G1 F9484.997
G1 X183.611 Y175.79 E.01242
G1 F10730.417
G1 X183.211 Y175.79 E.01242
G1 F12000
G1 X182.811 Y175.79 E.01242
G1 X160.818 Y175.79 E.68269
G1 X160.818 Y168.27 E.23343
; WIPE_START
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12 I-1.017 J.669 P1  F60000
G1 X162.145 Y168.766 Z12
G1 Z11.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42466
G1 F15000
M204 S8000
G1 X161.543 Y169.368 E.02678
G1 X161.543 Y169.908 E.01696
G1 X162.516 Y168.935 E.04323
G1 X163.056 Y168.935 E.01697
G1 X161.543 Y170.448 E.06722
G1 X161.543 Y170.988 E.01697
G1 X163.595 Y168.935 E.09121
G1 X164.135 Y168.935 E.01696
G1 X161.543 Y171.528 E.11521
G1 X161.543 Y172.067 E.01696
G1 X164.675 Y168.935 E.1392
G1 X165.215 Y168.935 E.01696
G1 X161.543 Y172.607 E.16319
G1 X161.543 Y173.147 E.01696
G1 X165.755 Y168.935 E.18718
G1 X166.295 Y168.935 E.01696
G1 X161.543 Y173.687 E.21117
G1 X161.543 Y174.227 E.01696
G1 X166.835 Y168.935 E.23517
G1 X167.374 Y168.935 E.01696
G1 X161.543 Y174.767 E.25916
G1 X161.543 Y175.065 E.00937
G1 X161.785 Y175.065 E.0076
G1 X167.914 Y168.935 E.2724
G1 X168.454 Y168.935 E.01697
G1 X162.325 Y175.065 E.2724
G1 X162.864 Y175.065 E.01696
G1 X168.994 Y168.935 E.2724
G1 X169.534 Y168.935 E.01696
G1 X163.404 Y175.065 E.2724
G1 X163.944 Y175.065 E.01696
G1 X170.074 Y168.935 E.2724
G1 X170.614 Y168.935 E.01696
G1 X164.484 Y175.065 E.2724
G1 X165.024 Y175.065 E.01696
G1 X171.153 Y168.935 E.2724
G1 X171.693 Y168.935 E.01697
G1 X165.564 Y175.065 E.2724
G1 X166.104 Y175.065 E.01696
M73 P93 R1
G1 X172.233 Y168.935 E.2724
G1 X172.773 Y168.935 E.01696
G1 X166.643 Y175.065 E.2724
M73 P93 R0
G1 X167.183 Y175.065 E.01697
G1 X173.313 Y168.935 E.2724
G1 X173.853 Y168.935 E.01696
G1 X167.723 Y175.065 E.2724
G1 X168.263 Y175.065 E.01696
G1 X174.393 Y168.935 E.2724
G1 X174.933 Y168.935 E.01697
G1 X168.803 Y175.065 E.2724
G1 X169.343 Y175.065 E.01696
G1 X175.472 Y168.935 E.2724
G1 X176.012 Y168.935 E.01696
G1 X169.883 Y175.065 E.2724
G1 X170.423 Y175.065 E.01696
G1 X176.552 Y168.935 E.2724
G1 X177.092 Y168.935 E.01696
G1 X170.962 Y175.065 E.2724
G1 X171.502 Y175.065 E.01696
G1 X177.632 Y168.935 E.2724
G1 X178.172 Y168.935 E.01697
G1 X172.042 Y175.065 E.2724
G1 X172.582 Y175.065 E.01697
G1 X178.712 Y168.935 E.2724
G1 X179.251 Y168.935 E.01696
G1 X173.122 Y175.065 E.2724
G1 X173.662 Y175.065 E.01696
G1 X179.791 Y168.935 E.2724
G1 X180.331 Y168.935 E.01696
G1 X174.202 Y175.065 E.2724
G1 X174.741 Y175.065 E.01697
G1 X180.871 Y168.935 E.2724
G1 X181.411 Y168.935 E.01696
G1 X175.281 Y175.065 E.2724
G1 X175.821 Y175.065 E.01696
G1 X181.951 Y168.935 E.2724
G1 X182.491 Y168.935 E.01696
G1 X176.361 Y175.065 E.2724
G1 X176.901 Y175.065 E.01696
G1 X183.03 Y168.935 E.2724
G1 X183.57 Y168.935 E.01697
G1 X177.441 Y175.065 E.2724
G1 X177.981 Y175.065 E.01696
G1 X184.11 Y168.935 E.2724
G1 X184.65 Y168.935 E.01696
G1 X178.52 Y175.065 E.2724
G1 X179.06 Y175.065 E.01696
G1 X185.19 Y168.935 E.2724
G1 X185.73 Y168.935 E.01696
G1 X179.6 Y175.065 E.2724
G1 X180.14 Y175.065 E.01696
G1 X186.27 Y168.935 E.2724
G1 X186.809 Y168.935 E.01697
G1 X180.68 Y175.065 E.2724
G1 X181.22 Y175.065 E.01696
G1 X187.349 Y168.935 E.2724
G1 X187.591 Y168.935 E.0076
G1 X187.591 Y169.233 E.00937
G1 X181.76 Y175.065 E.25915
G1 X182.3 Y175.065 E.01697
G1 X187.591 Y169.773 E.23516
G1 X187.591 Y170.313 E.01696
G1 X182.839 Y175.065 E.21117
G1 X183.379 Y175.065 E.01696
G1 X187.591 Y170.853 E.18718
G1 X187.591 Y171.393 E.01696
G1 X183.919 Y175.065 E.16319
G1 X184.459 Y175.065 E.01696
G1 X187.591 Y171.933 E.13919
G1 X187.591 Y172.473 E.01696
G1 X184.999 Y175.065 E.1152
G1 X185.539 Y175.065 E.01696
G1 X187.591 Y173.012 E.09121
G1 X187.591 Y173.552 E.01696
G1 X186.079 Y175.065 E.06722
G1 X186.618 Y175.065 E.01696
G1 X187.591 Y174.092 E.04323
G1 X187.591 Y174.632 E.01697
G1 X186.989 Y175.234 E.02677
; COOLING_NODE: 1
; WIPE_START
G1 X187.591 Y174.632 E-.32377
G1 X187.591 Y174.484 E-.05623
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12 I.983 J-.717 P1  F60000
G1 X179.506 Y163.398 Z12
G1 Z11.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.6131
G1 X161.21 Y156.602 E.22773
G1 X179.506 Y156.602 E.6131
G1 X179.506 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X179.739 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y163.79 E.58732
G1 X160.818 Y156.21 E.23529
G1 X175.739 Y156.21 E.46316
G1 X176.139 Y156.21 E.01242
G1 F10964.212
G1 X176.539 Y156.21 E.01242
G1 F9704.882
G1 X176.939 Y156.21 E.01242
G1 F8522.352
G1 X177.339 Y156.21 E.01242
G1 F7416.622
G1 X177.739 Y156.21 E.01242
G1 F6387.692
G1 X178.139 Y156.21 E.01242
G1 F5435.562
G1 X178.539 Y156.21 E.01242
G1 F4560.232
G1 X178.939 Y156.21 E.01242
G1 F3761.702
G1 X179.339 Y156.21 E.01242
G1 F3039.973
G1 X179.739 Y156.21 E.01242
G1 F2395.043
G1 X179.898 Y156.21 E.00494
G1 F2160
G1 X179.898 Y163.79 E.23529
G1 F2304.927
G1 X179.799 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X178.799 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12 I1.12 J-.476 P1  F60000
G1 X178.563 Y163.234 Z12
G1 Z11.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4281
G1 F15000
M204 S8000
G1 X179.172 Y162.625 E.02734
G1 X179.172 Y162.08 E.01727
G1 X178.188 Y163.065 E.04416
G1 X177.643 Y163.065 E.01727
G1 X179.172 Y161.535 E.06859
G1 X179.172 Y160.991 E.01727
G1 X177.098 Y163.065 E.09301
G1 X176.553 Y163.065 E.01727
G1 X179.172 Y160.446 E.11744
G1 X179.172 Y159.901 E.01727
G1 X176.009 Y163.065 E.14187
G1 X175.464 Y163.065 E.01727
G1 X179.172 Y159.356 E.16629
G1 X179.172 Y158.812 E.01727
G1 X174.919 Y163.065 E.19072
G1 X174.375 Y163.065 E.01727
G1 X179.172 Y158.267 E.21514
G1 X179.172 Y157.722 E.01727
G1 X173.83 Y163.065 E.23957
G1 X173.285 Y163.065 E.01727
G1 X179.172 Y157.177 E.264
G1 X179.172 Y156.935 E.00768
G1 X178.87 Y156.935 E.00959
G1 X172.74 Y163.065 E.27486
G1 X172.196 Y163.065 E.01727
G1 X178.325 Y156.935 E.27486
G1 X177.78 Y156.935 E.01727
G1 X171.651 Y163.065 E.27486
G1 X171.106 Y163.065 E.01727
G1 X177.236 Y156.935 E.27486
G1 X176.691 Y156.935 E.01727
G1 X170.561 Y163.065 E.27486
G1 X170.017 Y163.065 E.01727
G1 X176.146 Y156.935 E.27486
G1 X175.602 Y156.935 E.01727
G1 X169.472 Y163.065 E.27486
G1 X168.927 Y163.065 E.01727
G1 X175.057 Y156.935 E.27486
G1 X174.512 Y156.935 E.01727
G1 X168.383 Y163.065 E.27486
G1 X167.838 Y163.065 E.01727
G1 X173.967 Y156.935 E.27486
G1 X173.423 Y156.935 E.01727
G1 X167.293 Y163.065 E.27486
G1 X166.748 Y163.065 E.01727
G1 X172.878 Y156.935 E.27486
G1 X172.333 Y156.935 E.01727
G1 X166.204 Y163.065 E.27486
G1 X165.659 Y163.065 E.01727
G1 X171.788 Y156.935 E.27486
G1 X171.244 Y156.935 E.01727
G1 X165.114 Y163.065 E.27486
G1 X164.569 Y163.065 E.01727
G1 X170.699 Y156.935 E.27486
G1 X170.154 Y156.935 E.01727
G1 X164.025 Y163.065 E.27486
G1 X163.48 Y163.065 E.01727
G1 X169.61 Y156.935 E.27486
G1 X169.065 Y156.935 E.01727
G1 X162.935 Y163.065 E.27486
G1 X162.391 Y163.065 E.01727
G1 X168.52 Y156.935 E.27486
G1 X167.975 Y156.935 E.01727
G1 X161.846 Y163.065 E.27486
G1 X161.543 Y163.065 E.0096
G1 X161.543 Y162.823 E.00767
G1 X167.431 Y156.935 E.26401
G1 X166.886 Y156.935 E.01727
G1 X161.543 Y162.278 E.23959
G1 X161.543 Y161.734 E.01727
G1 X166.341 Y156.935 E.21516
G1 X165.797 Y156.935 E.01727
G1 X161.543 Y161.189 E.19074
G1 X161.543 Y160.644 E.01727
G1 X165.252 Y156.935 E.16631
G1 X164.707 Y156.935 E.01727
G1 X161.543 Y160.099 E.14188
G1 X161.543 Y159.555 E.01727
G1 X164.162 Y156.935 E.11746
G1 X163.618 Y156.935 E.01727
G1 X161.543 Y159.01 E.09303
G1 X161.543 Y158.465 E.01727
G1 X163.073 Y156.935 E.0686
G1 X162.528 Y156.935 E.01727
G1 X161.543 Y157.92 E.04418
G1 X161.543 Y157.376 E.01727
G1 X162.153 Y156.766 E.02736
; COOLING_NODE: 2
; WIPE_START
G1 X161.543 Y157.376 E-.3279
G1 X161.543 Y157.513 E-.0521
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12 I.515 J1.103 P1  F60000
G1 X174.645 Y151.398 Z12
G1 Z11.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.45022
G1 X161.21 Y144.602 E.22773
G1 X174.645 Y144.602 E.45022
G1 X174.645 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X174.963 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y151.79 E.43907
G1 X160.818 Y144.21 E.23529
G1 X172.963 Y144.21 E.37699
G1 X173.363 Y144.21 E.01242
G1 F11487.835
G1 X173.763 Y144.21 E.01242
G1 F10197.878
G1 X174.163 Y144.21 E.01242
G1 F8984.721
G1 X174.563 Y144.21 E.01242
G1 F7848.365
G1 X174.963 Y144.21 E.01242
G1 F6788.808
G1 X175.037 Y144.21 E.00231
G1 F6600
G1 X175.037 Y151.79 E.23529
G1 F6636.499
G1 X175.023 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X174.023 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12 I1.053 J-.611 P1  F60000
G1 X173.7 Y151.234 Z12
G1 Z11.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42893
G1 F15000
M204 S8000
G1 X174.312 Y150.623 E.02748
G1 X174.312 Y150.077 E.01735
G1 X173.324 Y151.065 E.04439
G1 X172.778 Y151.065 E.01735
G1 X174.312 Y149.531 E.06892
G1 X174.312 Y148.985 E.01735
G1 X172.232 Y151.065 E.09345
G1 X171.687 Y151.065 E.01735
G1 X174.312 Y148.439 E.11798
G1 X174.312 Y147.893 E.01735
G1 X171.141 Y151.065 E.14251
G1 X170.595 Y151.065 E.01735
G1 X174.312 Y147.348 E.16705
G1 X174.312 Y146.802 E.01735
M73 P94 R0
G1 X170.049 Y151.065 E.19158
G1 X169.503 Y151.065 E.01735
G1 X174.312 Y146.256 E.21611
G1 X174.312 Y145.71 E.01735
G1 X168.957 Y151.065 E.24064
G1 X168.411 Y151.065 E.01735
G1 X174.312 Y145.164 E.26517
G1 X174.312 Y144.935 E.00727
G1 X173.995 Y144.935 E.01008
G1 X167.865 Y151.065 E.27545
G1 X167.319 Y151.065 E.01735
G1 X173.449 Y144.935 E.27545
G1 X172.903 Y144.935 E.01735
G1 X166.773 Y151.065 E.27545
G1 X166.228 Y151.065 E.01735
G1 X172.357 Y144.935 E.27545
G1 X171.811 Y144.935 E.01735
G1 X165.682 Y151.065 E.27545
G1 X165.136 Y151.065 E.01735
G1 X171.265 Y144.935 E.27545
G1 X170.719 Y144.935 E.01735
G1 X164.59 Y151.065 E.27545
G1 X164.044 Y151.065 E.01735
G1 X170.174 Y144.935 E.27545
G1 X169.628 Y144.935 E.01735
G1 X163.498 Y151.065 E.27545
G1 X162.952 Y151.065 E.01735
G1 X169.082 Y144.935 E.27545
G1 X168.536 Y144.935 E.01735
G1 X162.406 Y151.065 E.27545
G1 X161.86 Y151.065 E.01735
G1 X167.99 Y144.935 E.27545
G1 X167.444 Y144.935 E.01735
G1 X161.543 Y150.836 E.26518
G1 X161.543 Y150.29 E.01735
G1 X166.898 Y144.935 E.24065
G1 X166.352 Y144.935 E.01735
G1 X161.543 Y149.745 E.21612
G1 X161.543 Y149.199 E.01735
G1 X165.806 Y144.935 E.19159
G1 X165.26 Y144.935 E.01735
G1 X161.543 Y148.653 E.16706
G1 X161.543 Y148.107 E.01735
G1 X164.714 Y144.935 E.14252
G1 X164.169 Y144.935 E.01735
G1 X161.543 Y147.561 E.11799
G1 X161.543 Y147.015 E.01735
G1 X163.623 Y144.935 E.09346
G1 X163.077 Y144.935 E.01735
G1 X161.543 Y146.469 E.06893
G1 X161.543 Y145.923 E.01735
G1 X162.531 Y144.935 E.0444
G1 X161.985 Y144.935 E.01735
G1 X161.373 Y145.547 E.02749
; WIPE_START
G1 X161.985 Y144.935 E-.32876
G1 X162.12 Y144.935 E-.05125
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
    

    

    
        M9711 M0 E0 U257 V159 Z12 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 11.8
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 59/60
; update layer progress
M73 L59
M991 S0 P58 ;notify layer change
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X161.21 Y168.602 F60000
G1 Z11.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X188.271 Y168.602 E.90682
G1 X188.271 Y175.398 E.22773
G1 X161.21 Y175.398 E.90682
G1 X161.21 Y168.662 E.22572
; COOLING_NODE: 0
M204 S250
G1 X160.818 Y168.21 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X183.157 Y168.21 E.69344
G1 X183.557 Y168.21 E.01242
G1 F10730.417
G1 X183.957 Y168.21 E.01242
G1 F9484.997
G1 X184.357 Y168.21 E.01242
G1 F8316.378
G1 X184.757 Y168.21 E.01242
G1 F7224.559
G1 X185.157 Y168.21 E.01242
G1 F6209.539
G1 X185.557 Y168.21 E.01242
G1 F5271.32
G1 X185.957 Y168.21 E.01242
G1 F4409.901
G1 X186.357 Y168.21 E.01242
G1 F3625.281
G1 X186.757 Y168.21 E.01242
G1 F2917.462
G1 X187.157 Y168.21 E.01242
G1 F2286.443
G1 X187.557 Y168.21 E.01242
G1 F1732.224
G1 X187.957 Y168.21 E.01242
G1 F1254.804
G1 X188.357 Y168.21 E.01242
G1 F854.185
G1 X188.663 Y168.21 E.00948
G1 F600
G1 X188.663 Y175.79 E.23529
M106 S201.45
G1 F854.185
G1 X188.357 Y175.79 E.00948
G1 F1254.804
G1 X187.957 Y175.79 E.01242
G1 F1732.224
G1 X187.557 Y175.79 E.01242
G1 F2286.443
G1 X187.157 Y175.79 E.01242
G1 F2917.462
G1 X186.757 Y175.79 E.01242
G1 F3625.281
G1 X186.357 Y175.79 E.01242
G1 F4409.901
G1 X185.957 Y175.79 E.01242
G1 F5271.32
G1 X185.557 Y175.79 E.01242
G1 F6209.539
G1 X185.157 Y175.79 E.01242
G1 F7224.559
G1 X184.757 Y175.79 E.01242
G1 F8316.378
G1 X184.357 Y175.79 E.01242
G1 F9484.997
G1 X183.957 Y175.79 E.01242
G1 F10730.417
G1 X183.557 Y175.79 E.01242
G1 F12000
G1 X183.157 Y175.79 E.01242
G1 X160.818 Y175.79 E.69344
G1 X160.818 Y168.27 E.23343
; WIPE_START
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.2 I-1.216 J.056 P1  F60000
G1 X162.141 Y175.234 Z12.2
G1 Z11.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42245
G1 F15000
M204 S8000
G1 X161.543 Y174.636 E.02643
G1 X161.543 Y174.1 E.01677
G1 X162.508 Y175.065 E.04265
G1 X163.045 Y175.065 E.01677
G1 X161.543 Y173.563 E.06636
G1 X161.543 Y173.026 E.01677
G1 X163.582 Y175.065 E.09008
G1 X164.118 Y175.065 E.01677
G1 X161.543 Y172.489 E.11379
G1 X161.543 Y171.953 E.01677
G1 X164.655 Y175.065 E.13751
G1 X165.192 Y175.065 E.01677
G1 X161.543 Y171.416 E.16122
G1 X161.543 Y170.879 E.01677
G1 X165.729 Y175.065 E.18494
G1 X166.265 Y175.065 E.01677
G1 X161.543 Y170.342 E.20865
G1 X161.543 Y169.806 E.01677
G1 X166.802 Y175.065 E.23237
G1 X167.339 Y175.065 E.01677
G1 X161.543 Y169.269 E.25608
G1 X161.543 Y168.935 E.01042
G1 X161.746 Y168.935 E.00635
G1 X167.876 Y175.065 E.27083
G1 X168.412 Y175.065 E.01677
G1 X162.283 Y168.935 E.27083
G1 X162.819 Y168.935 E.01677
G1 X168.949 Y175.065 E.27083
G1 X169.486 Y175.065 E.01677
G1 X163.356 Y168.935 E.27083
G1 X163.893 Y168.935 E.01677
G1 X170.023 Y175.065 E.27083
G1 X170.559 Y175.065 E.01677
G1 X164.43 Y168.935 E.27083
G1 X164.966 Y168.935 E.01677
G1 X171.096 Y175.065 E.27083
G1 X171.633 Y175.065 E.01677
G1 X165.503 Y168.935 E.27083
G1 X166.04 Y168.935 E.01677
G1 X172.169 Y175.065 E.27083
G1 X172.706 Y175.065 E.01677
G1 X166.577 Y168.935 E.27083
G1 X167.113 Y168.935 E.01677
G1 X173.243 Y175.065 E.27083
G1 X173.78 Y175.065 E.01677
G1 X167.65 Y168.935 E.27083
G1 X168.187 Y168.935 E.01677
G1 X174.316 Y175.065 E.27083
G1 X174.853 Y175.065 E.01677
G1 X168.724 Y168.935 E.27083
G1 X169.26 Y168.935 E.01677
G1 X175.39 Y175.065 E.27083
G1 X175.927 Y175.065 E.01677
G1 X169.797 Y168.935 E.27083
G1 X170.334 Y168.935 E.01677
G1 X176.463 Y175.065 E.27083
G1 X177 Y175.065 E.01677
G1 X170.871 Y168.935 E.27083
G1 X171.407 Y168.935 E.01677
G1 X177.537 Y175.065 E.27083
G1 X178.074 Y175.065 E.01677
G1 X171.944 Y168.935 E.27083
G1 X172.481 Y168.935 E.01677
G1 X178.61 Y175.065 E.27083
G1 X179.147 Y175.065 E.01677
G1 X173.017 Y168.935 E.27083
G1 X173.554 Y168.935 E.01677
G1 X179.684 Y175.065 E.27083
G1 X180.221 Y175.065 E.01677
G1 X174.091 Y168.935 E.27083
G1 X174.628 Y168.935 E.01677
G1 X180.757 Y175.065 E.27083
G1 X181.294 Y175.065 E.01677
G1 X175.164 Y168.935 E.27083
G1 X175.701 Y168.935 E.01677
G1 X181.831 Y175.065 E.27083
G1 X182.367 Y175.065 E.01677
G1 X176.238 Y168.935 E.27083
G1 X176.775 Y168.935 E.01677
G1 X182.904 Y175.065 E.27083
G1 X183.441 Y175.065 E.01677
G1 X177.311 Y168.935 E.27083
G1 X177.848 Y168.935 E.01677
G1 X183.978 Y175.065 E.27083
G1 X184.514 Y175.065 E.01677
G1 X178.385 Y168.935 E.27083
G1 X178.922 Y168.935 E.01677
G1 X185.051 Y175.065 E.27083
G1 X185.588 Y175.065 E.01677
G1 X179.458 Y168.935 E.27083
G1 X179.995 Y168.935 E.01677
G1 X186.125 Y175.065 E.27083
G1 X186.661 Y175.065 E.01677
G1 X180.532 Y168.935 E.27083
G1 X181.069 Y168.935 E.01677
G1 X187.198 Y175.065 E.27083
G1 X187.735 Y175.065 E.01677
G1 X181.605 Y168.935 E.27083
G1 X182.142 Y168.935 E.01677
G1 X187.937 Y174.731 E.25606
G1 X187.937 Y174.194 E.01677
G1 X182.679 Y168.935 E.23235
G1 X183.215 Y168.935 E.01677
G1 X187.937 Y173.657 E.20863
G1 X187.937 Y173.121 E.01677
G1 X183.752 Y168.935 E.18492
G1 X184.289 Y168.935 E.01677
G1 X187.937 Y172.584 E.1612
G1 X187.937 Y172.047 E.01677
G1 X184.826 Y168.935 E.13749
G1 X185.362 Y168.935 E.01677
G1 X187.937 Y171.51 E.11378
G1 X187.937 Y170.974 E.01677
G1 X185.899 Y168.935 E.09006
G1 X186.436 Y168.935 E.01677
G1 X187.937 Y170.437 E.06635
G1 X187.937 Y169.9 E.01677
G1 X186.973 Y168.935 E.04263
G1 X187.509 Y168.935 E.01677
G1 X188.107 Y169.533 E.02641
; COOLING_NODE: 1
; WIPE_START
G1 X187.509 Y168.935 E-.32125
G1 X187.355 Y168.935 E-.05875
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.2 I.714 J-.986 P1  F60000
G1 X179.706 Y163.398 Z12.2
G1 Z11.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y163.398 E.6198
M73 P95 R0
G1 X161.21 Y156.602 E.22773
G1 X179.706 Y156.602 E.6198
G1 X179.706 Y163.338 E.22572
; COOLING_NODE: 1
M204 S250
G1 X179.939 Y163.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y163.79 E.59353
G1 X160.818 Y156.21 E.23529
G1 X175.939 Y156.21 E.46937
G1 X176.339 Y156.21 E.01242
G1 F10964.212
G1 X176.739 Y156.21 E.01242
G1 F9704.882
G1 X177.139 Y156.21 E.01242
G1 F8522.352
G1 X177.539 Y156.21 E.01242
G1 F7416.622
G1 X177.939 Y156.21 E.01242
G1 F6387.692
G1 X178.339 Y156.21 E.01242
G1 F5435.562
G1 X178.739 Y156.21 E.01242
G1 F4560.232
G1 X179.139 Y156.21 E.01242
G1 F3761.702
G1 X179.539 Y156.21 E.01242
G1 F3039.973
G1 X179.939 Y156.21 E.01242
G1 F2395.043
G1 X180.098 Y156.21 E.00494
G1 F2160
G1 X180.098 Y163.79 E.23529
G1 F2304.927
G1 X179.999 Y163.79 E.00307
; WIPE_START
M204 S8000
G1 X178.999 Y163.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.2 I1.212 J.105 P1  F60000
G1 X179.542 Y157.534 Z12.2
G1 Z11.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4228
G1 F15000
M204 S8000
G1 X178.944 Y156.935 E.02647
G1 X178.406 Y156.935 E.0168
G1 X179.372 Y157.901 E.04272
G1 X179.372 Y158.439 E.0168
G1 X177.869 Y156.935 E.06648
G1 X177.332 Y156.935 E.0168
G1 X179.372 Y158.976 E.09024
G1 X179.372 Y159.513 E.0168
G1 X176.795 Y156.935 E.114
G1 X176.257 Y156.935 E.0168
G1 X179.372 Y160.05 E.13776
G1 X179.372 Y160.587 E.0168
G1 X175.72 Y156.935 E.16152
G1 X175.183 Y156.935 E.0168
G1 X179.372 Y161.125 E.18528
G1 X179.372 Y161.662 E.0168
G1 X174.646 Y156.935 E.20904
G1 X174.109 Y156.935 E.0168
G1 X179.372 Y162.199 E.23279
G1 X179.372 Y162.736 E.0168
G1 X173.571 Y156.935 E.25655
G1 X173.034 Y156.935 E.0168
G1 X179.164 Y163.065 E.27108
G1 X178.626 Y163.065 E.0168
G1 X172.497 Y156.935 E.27108
G1 X171.96 Y156.935 E.0168
G1 X178.089 Y163.065 E.27108
G1 X177.552 Y163.065 E.0168
G1 X171.422 Y156.935 E.27108
G1 X170.885 Y156.935 E.0168
G1 X177.015 Y163.065 E.27108
G1 X176.477 Y163.065 E.0168
G1 X170.348 Y156.935 E.27108
G1 X169.811 Y156.935 E.0168
G1 X175.94 Y163.065 E.27108
G1 X175.403 Y163.065 E.0168
G1 X169.273 Y156.935 E.27108
G1 X168.736 Y156.935 E.0168
G1 X174.866 Y163.065 E.27108
G1 X174.329 Y163.065 E.0168
G1 X168.199 Y156.935 E.27108
G1 X167.662 Y156.935 E.0168
G1 X173.791 Y163.065 E.27108
G1 X173.254 Y163.065 E.0168
G1 X167.125 Y156.935 E.27108
G1 X166.587 Y156.935 E.0168
G1 X172.717 Y163.065 E.27108
G1 X172.18 Y163.065 E.0168
G1 X166.05 Y156.935 E.27108
G1 X165.513 Y156.935 E.0168
G1 X171.642 Y163.065 E.27108
G1 X171.105 Y163.065 E.0168
G1 X164.976 Y156.935 E.27108
G1 X164.438 Y156.935 E.0168
G1 X170.568 Y163.065 E.27108
G1 X170.031 Y163.065 E.0168
G1 X163.901 Y156.935 E.27108
G1 X163.364 Y156.935 E.0168
G1 X169.493 Y163.065 E.27108
G1 X168.956 Y163.065 E.0168
G1 X162.827 Y156.935 E.27108
G1 X162.289 Y156.935 E.0168
G1 X168.419 Y163.065 E.27108
G1 X167.882 Y163.065 E.0168
G1 X161.752 Y156.935 E.27108
G1 X161.543 Y156.935 E.00654
G1 X161.543 Y157.263 E.01026
G1 X167.345 Y163.065 E.25657
G1 X166.807 Y163.065 E.0168
G1 X161.543 Y157.8 E.23281
G1 X161.543 Y158.338 E.0168
G1 X166.27 Y163.065 E.20906
G1 X165.733 Y163.065 E.0168
G1 X161.543 Y158.875 E.1853
G1 X161.543 Y159.412 E.0168
G1 X165.196 Y163.065 E.16154
G1 X164.658 Y163.065 E.0168
G1 X161.543 Y159.949 E.13778
G1 X161.543 Y160.487 E.0168
G1 X164.121 Y163.065 E.11402
G1 X163.584 Y163.065 E.0168
G1 X161.543 Y161.024 E.09026
G1 X161.543 Y161.561 E.0168
G1 X163.047 Y163.065 E.0665
G1 X162.509 Y163.065 E.0168
G1 X161.543 Y162.098 E.04274
G1 X161.543 Y162.635 E.0168
G1 X162.142 Y163.234 E.02649
; COOLING_NODE: 2
; WIPE_START
G1 X161.543 Y162.635 E-.3219
G1 X161.543 Y162.483 E-.05811
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.2 I.782 J.932 P1  F60000
G1 X174.761 Y151.398 Z12.2
G1 Z11.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F18000
M204 S8000
G1 X161.21 Y151.398 E.45409
G1 X161.21 Y144.602 E.22773
G1 X174.761 Y144.602 E.45409
G1 X174.761 Y151.338 E.22572
; COOLING_NODE: 2
M204 S250
G1 X175.078 Y151.79 F60000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X160.818 Y151.79 E.44266
G1 X160.818 Y144.21 E.23529
G1 X173.078 Y144.21 E.38058
G1 X173.478 Y144.21 E.01242
G1 F11487.835
G1 X173.878 Y144.21 E.01242
G1 F10197.878
G1 X174.278 Y144.21 E.01242
G1 F8984.721
G1 X174.678 Y144.21 E.01242
G1 F7848.365
G1 X175.078 Y144.21 E.01242
G1 F6788.808
G1 X175.153 Y144.21 E.00231
G1 F6600
G1 X175.153 Y151.79 E.23529
G1 F6636.499
G1 X175.138 Y151.79 E.00045
; WIPE_START
M204 S8000
G1 X174.138 Y151.79 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.2 I1.214 J.089 P1  F60000
G1 X174.597 Y145.529 Z12.2
G1 Z11.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42071
G1 F15000
M204 S8000
G1 X174.003 Y144.935 E.02613
G1 X173.469 Y144.935 E.01662
G1 X174.427 Y145.894 E.04216
G1 X174.427 Y146.428 E.01662
G1 X172.935 Y144.935 E.06566
G1 X172.4 Y144.935 E.01662
G1 X174.427 Y146.962 E.08916
G1 X174.427 Y147.497 E.01662
G1 X171.866 Y144.935 E.11266
G1 X171.332 Y144.935 E.01662
G1 X174.427 Y148.031 E.13616
G1 X174.427 Y148.565 E.01662
G1 X170.797 Y144.935 E.15965
G1 X170.263 Y144.935 E.01662
G1 X174.427 Y149.1 E.18315
G1 X174.427 Y149.634 E.01662
G1 X169.729 Y144.935 E.20665
G1 X169.195 Y144.935 E.01662
G1 X174.427 Y150.168 E.23015
G1 X174.427 Y150.702 E.01662
G1 X168.66 Y144.935 E.25365
G1 X168.126 Y144.935 E.01662
G1 X174.256 Y151.065 E.26958
G1 X173.721 Y151.065 E.01662
G1 X167.592 Y144.935 E.26958
G1 X167.057 Y144.935 E.01662
G1 X173.187 Y151.065 E.26958
G1 X172.653 Y151.065 E.01662
G1 X166.523 Y144.935 E.26958
G1 X165.989 Y144.935 E.01662
G1 X172.118 Y151.065 E.26958
G1 X171.584 Y151.065 E.01662
G1 X165.455 Y144.935 E.26958
G1 X164.92 Y144.935 E.01662
G1 X171.05 Y151.065 E.26958
G1 X170.516 Y151.065 E.01662
G1 X164.386 Y144.935 E.26958
G1 X163.852 Y144.935 E.01662
G1 X169.981 Y151.065 E.26958
G1 X169.447 Y151.065 E.01662
G1 X163.318 Y144.935 E.26958
G1 X162.783 Y144.935 E.01662
G1 X168.913 Y151.065 E.26958
G1 X168.379 Y151.065 E.01662
G1 X162.249 Y144.935 E.26958
G1 X161.715 Y144.935 E.01662
G1 X167.844 Y151.065 E.26958
G1 X167.31 Y151.065 E.01662
G1 X161.543 Y145.298 E.25364
G1 X161.543 Y145.832 E.01662
G1 X166.776 Y151.065 E.23014
G1 X166.241 Y151.065 E.01662
G1 X161.543 Y146.366 E.20665
G1 X161.543 Y146.901 E.01662
G1 X165.707 Y151.065 E.18315
G1 X165.173 Y151.065 E.01662
G1 X161.543 Y147.435 E.15965
G1 X161.543 Y147.969 E.01662
G1 X164.639 Y151.065 E.13615
G1 X164.104 Y151.065 E.01662
G1 X161.543 Y148.503 E.11265
G1 X161.543 Y149.038 E.01662
G1 X163.57 Y151.065 E.08916
G1 X163.036 Y151.065 E.01662
G1 X161.543 Y149.572 E.06566
G1 X161.543 Y150.106 E.01662
G1 X162.502 Y151.065 E.04216
G1 X161.967 Y151.065 E.01662
G1 X161.373 Y150.471 E.02612
; WIPE_START
G1 X161.967 Y151.065 E-.31922
G1 X162.127 Y151.065 E-.06078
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
    

    

    
        M9711 M0 E0 U257 V159 Z12.2 S11 C10 O0 T3000
    

    
    
    
        M993 A3 B3 C3
    
M623
; SKIPPABLE_END

M106 S255
; CHANGE_LAYER
; Z_HEIGHT: 12
; LAYER_HEIGHT: 0.2
; layer num/total_layer_count: 60/60
; update layer progress
M73 L60
M991 S0 P59 ;notify layer change
M106 S255
; OBJECT_ID: 15
; COOLING_NODE: 0
G1 X160.818 Y168.21 F60000
G1 Z12
G1 E.4 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X183.504 Y168.21 E.70419
G1 X183.904 Y168.21 E.01242
G1 F10730.417
G1 X184.304 Y168.21 E.01242
G1 F9484.997
G1 X184.704 Y168.21 E.01242
G1 F8316.378
G1 X185.104 Y168.21 E.01242
G1 F7224.559
G1 X185.504 Y168.21 E.01242
G1 F6209.539
G1 X185.904 Y168.21 E.01242
G1 F5271.32
G1 X186.304 Y168.21 E.01242
G1 F4409.901
G1 X186.704 Y168.21 E.01242
G1 F3625.281
G1 X187.104 Y168.21 E.01242
G1 F2917.462
G1 X187.504 Y168.21 E.01242
G1 F2286.443
G1 X187.904 Y168.21 E.01242
G1 F1732.224
G1 X188.304 Y168.21 E.01242
G1 F1254.804
G1 X188.704 Y168.21 E.01242
G1 F854.185
G1 X189.009 Y168.21 E.00948
G1 F600
G1 X189.009 Y175.79 E.23529
M106 S198.9
M106 S255
G1 F854.185
G1 X188.704 Y175.79 E.00948
G1 F1254.804
M73 P96 R0
G1 X188.304 Y175.79 E.01242
G1 F1732.224
G1 X187.904 Y175.79 E.01242
G1 F2286.443
G1 X187.504 Y175.79 E.01242
G1 F2917.462
G1 X187.104 Y175.79 E.01242
G1 F3625.281
G1 X186.704 Y175.79 E.01242
G1 F4409.901
G1 X186.304 Y175.79 E.01242
G1 F5271.32
G1 X185.904 Y175.79 E.01242
G1 F6209.539
G1 X185.504 Y175.79 E.01242
G1 F7224.559
G1 X185.104 Y175.79 E.01242
G1 F8316.378
G1 X184.704 Y175.79 E.01242
G1 F9484.997
G1 X184.304 Y175.79 E.01242
G1 F10730.417
G1 X183.904 Y175.79 E.01242
G1 F12000
G1 X183.504 Y175.79 E.01242
G1 X160.818 Y175.79 E.70419
G1 X160.818 Y168.27 E.23343
; WIPE_START
M204 S8000
G1 X161.818 Y168.267 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.4 I-.004 J1.217 P1  F60000
G1 X187.746 Y168.361 Z12.4
G1 Z12
G1 E.4 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.4954
G1 F3000
M204 S8000
G1 X187.746 Y175.47 E.26478
G1 X188.198 Y175.47 E.01685
G1 X188.198 Y168.531 E.25846
G1 X188.651 Y168.531 E.01685
G1 X188.651 Y175.639 E.26478
M106 S198.9
; WIPE_START
G1 X188.651 Y174.639 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.4 I-.363 J-1.162 P1  F60000
G1 X187.448 Y175.015 Z12.4
G1 Z12
G1 E.4 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F12000
M204 S2000
G1 X186.88 Y175.583 E.02493
G1 X186.746 Y175.716
G1 X186.213 Y175.716
G1 X186.347 Y175.583
G1 X187.448 Y174.481 E.04834
G1 X187.582 Y174.348
G1 X187.582 Y173.815
G1 X187.448 Y173.948
G1 X185.814 Y175.583 E.07175
G1 X185.68 Y175.716
G1 X185.147 Y175.716
G1 X185.28 Y175.583
G1 X187.448 Y173.415 E.09516
G1 X187.582 Y173.281
G1 X187.582 Y172.748
G1 X187.448 Y172.882
G1 X184.747 Y175.583 E.11857
G1 X184.613 Y175.716
G1 X184.08 Y175.716
G1 X184.214 Y175.583
G1 X187.448 Y172.348 E.14198
G1 X187.582 Y172.215
G1 X187.582 Y171.681
G1 X187.448 Y171.815
G1 X183.681 Y175.583 E.16539
G1 X183.547 Y175.716
G1 X183.014 Y175.716
G1 X183.147 Y175.583
G1 X187.448 Y171.282 E.1888
G1 X187.582 Y171.148
G1 X187.582 Y170.615
G1 X187.448 Y170.749
G1 X182.614 Y175.583 E.21221
G1 X182.48 Y175.716
G1 X181.947 Y175.716
G1 X182.081 Y175.583
G1 X187.448 Y170.215 E.23561
G1 X187.582 Y170.082
G1 X187.582 Y169.548
G1 X187.448 Y169.682
G1 X181.547 Y175.583 E.25902
G1 X181.414 Y175.716
G1 X180.881 Y175.716
G1 X181.014 Y175.583
G1 X187.448 Y169.149 E.28243
G1 X187.582 Y169.015
G1 X187.582 Y168.482
G1 X187.448 Y168.616
G1 X180.481 Y175.583 E.30584
G1 X180.347 Y175.716
G1 X179.814 Y175.716
G1 X179.948 Y175.583
G1 X187.113 Y168.417 E.31454
G1 X187.247 Y168.284
G1 X186.713 Y168.284
G1 X186.58 Y168.417
G1 X179.414 Y175.583 E.31454
G1 X179.281 Y175.716
G1 X178.748 Y175.716
G1 X178.881 Y175.583
G1 X186.046 Y168.417 E.31454
G1 X186.18 Y168.284
G1 X185.647 Y168.284
G1 X185.513 Y168.417
G1 X178.348 Y175.583 E.31454
G1 X178.214 Y175.716
G1 X177.681 Y175.716
G1 X177.815 Y175.583
G1 X184.98 Y168.417 E.31454
G1 X185.114 Y168.284
G1 X184.58 Y168.284
G1 X184.447 Y168.417
G1 X177.281 Y175.583 E.31454
G1 X177.148 Y175.716
G1 X176.615 Y175.716
G1 X176.748 Y175.583
G1 X183.913 Y168.417 E.31454
G1 X184.047 Y168.284
G1 X183.514 Y168.284
G1 X183.38 Y168.417
G1 X176.215 Y175.583 E.31454
G1 X176.081 Y175.716
G1 X175.548 Y175.716
G1 X175.682 Y175.583
G1 X182.847 Y168.417 E.31454
G1 X182.981 Y168.284
G1 X182.447 Y168.284
G1 X182.314 Y168.417
G1 X175.148 Y175.583 E.31454
G1 X175.015 Y175.716
G1 X174.481 Y175.716
G1 X174.615 Y175.583
G1 X181.78 Y168.417 E.31454
G1 X181.914 Y168.284
G1 X181.381 Y168.284
G1 X181.247 Y168.417
G1 X174.082 Y175.583 E.31454
G1 X173.948 Y175.716
G1 X173.415 Y175.716
G1 X173.549 Y175.583
G1 X180.714 Y168.417 E.31454
G1 X180.848 Y168.284
G1 X180.314 Y168.284
G1 X180.181 Y168.417
G1 X173.015 Y175.583 E.31454
G1 X172.882 Y175.716
G1 X172.348 Y175.716
G1 X172.482 Y175.583
G1 X179.647 Y168.417 E.31454
G1 X179.781 Y168.284
G1 X179.248 Y168.284
G1 X179.114 Y168.417
G1 X171.949 Y175.583 E.31454
G1 X171.815 Y175.716
G1 X171.282 Y175.716
G1 X171.416 Y175.583
G1 X178.581 Y168.417 E.31454
G1 X178.714 Y168.284
G1 X178.181 Y168.284
G1 X178.048 Y168.417
G1 X170.882 Y175.583 E.31454
G1 X170.749 Y175.716
G1 X170.215 Y175.716
G1 X170.349 Y175.583
G1 X177.514 Y168.417 E.31454
G1 X177.648 Y168.284
G1 X177.115 Y168.284
G1 X176.981 Y168.417
G1 X169.816 Y175.583 E.31454
G1 X169.682 Y175.716
G1 X169.149 Y175.716
G1 X169.283 Y175.583
G1 X176.448 Y168.417 E.31454
G1 X176.581 Y168.284
G1 X176.048 Y168.284
G1 X175.915 Y168.417
G1 X168.749 Y175.583 E.31454
G1 X168.616 Y175.716
G1 X168.082 Y175.716
G1 X168.216 Y175.583
G1 X175.381 Y168.417 E.31454
G1 X175.515 Y168.284
G1 X174.982 Y168.284
G1 X174.848 Y168.417
G1 X167.683 Y175.583 E.31454
G1 X167.549 Y175.716
G1 X167.016 Y175.716
G1 X167.15 Y175.583
G1 X174.315 Y168.417 E.31454
G1 X174.448 Y168.284
G1 X173.915 Y168.284
G1 X173.782 Y168.417
G1 X166.616 Y175.583 E.31454
G1 X166.483 Y175.716
G1 X165.949 Y175.716
G1 X166.083 Y175.583
G1 X173.248 Y168.417 E.31454
G1 X173.382 Y168.284
G1 X172.849 Y168.284
G1 X172.715 Y168.417
G1 X165.55 Y175.583 E.31454
G1 X165.416 Y175.716
G1 X164.883 Y175.716
G1 X165.016 Y175.583
G1 X172.182 Y168.417 E.31454
G1 X172.315 Y168.284
G1 X171.782 Y168.284
G1 X171.648 Y168.417
G1 X164.483 Y175.583 E.31454
G1 X164.35 Y175.716
G1 X163.816 Y175.716
G1 X163.95 Y175.583
G1 X171.115 Y168.417 E.31454
G1 X171.249 Y168.284
G1 X170.716 Y168.284
G1 X170.582 Y168.417
G1 X163.417 Y175.583 E.31454
G1 X163.283 Y175.716
G1 X162.75 Y175.716
G1 X162.883 Y175.583
G1 X170.049 Y168.417 E.31454
G1 X170.182 Y168.284
G1 X169.649 Y168.284
G1 X169.515 Y168.417
G1 X162.35 Y175.583 E.31454
G1 X162.217 Y175.716
G1 X161.683 Y175.716
G1 X161.817 Y175.583
G1 X168.982 Y168.417 E.31454
G1 X169.116 Y168.284
G1 X168.583 Y168.284
G1 X168.449 Y168.417
G1 X161.284 Y175.583 E.31454
G1 X161.15 Y175.716
G1 X160.891 Y175.442
G1 X161.025 Y175.308
G1 X167.916 Y168.417 E.30249
G1 X168.049 Y168.284
G1 X167.516 Y168.284
G1 X167.382 Y168.417
G1 X161.025 Y174.775 E.27908
G1 X160.891 Y174.908
G1 X160.891 Y174.375
G1 X161.025 Y174.241
G1 X166.849 Y168.417 E.25567
G1 X166.983 Y168.284
G1 X166.45 Y168.284
G1 X166.316 Y168.417
G1 X161.025 Y173.708 E.23226
G1 X160.891 Y173.842
G1 X160.891 Y173.309
G1 X161.025 Y173.175
G1 X165.783 Y168.417 E.20885
G1 X165.916 Y168.284
G1 X165.383 Y168.284
G1 X165.249 Y168.417
G1 X161.025 Y172.642 E.18544
G1 X160.891 Y172.775
G1 X160.891 Y172.242
G1 X161.025 Y172.108
G1 X164.716 Y168.417 E.16203
G1 X164.85 Y168.284
G1 X164.317 Y168.284
G1 X164.183 Y168.417
G1 X161.025 Y171.575 E.13862
G1 X160.891 Y171.709
G1 X160.891 Y171.176
G1 X161.025 Y171.042
G1 X163.65 Y168.417 E.11521
G1 X163.783 Y168.284
G1 X163.25 Y168.284
G1 X163.116 Y168.417
G1 X161.025 Y170.509 E.0918
G1 X160.891 Y170.642
G1 X160.891 Y170.109
G1 X161.025 Y169.975
G1 X162.583 Y168.417 E.0684
G1 X162.717 Y168.284
G1 X162.183 Y168.284
G1 X162.05 Y168.417
G1 X161.025 Y169.442 E.04499
G1 X160.891 Y169.576
G1 X160.891 Y169.043
G1 X161.025 Y168.909
G1 X161.517 Y168.417 E.02158
; COOLING_NODE: 1
; WIPE_START
M204 S8000
M73 P97 R0
G1 X161.025 Y168.909 E-.26415
G1 X160.891 Y169.043 E-.07182
G1 X160.891 Y169.158 E-.04403
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.4 I.327 J1.172 P1  F60000
G1 X180.139 Y163.79 Z12.4
G1 Z12
G1 E.4 F1800
; FEATURE: Outer wall
G1 F12000
M204 S5000
G1 X160.818 Y163.79 E.59974
G1 X160.818 Y156.21 E.23529
G1 X176.139 Y156.21 E.47558
G1 X176.539 Y156.21 E.01242
G1 F10964.212
G1 X176.939 Y156.21 E.01242
G1 F9704.882
G1 X177.339 Y156.21 E.01242
G1 F8522.352
G1 X177.739 Y156.21 E.01242
G1 F7416.622
G1 X178.139 Y156.21 E.01242
G1 F6387.692
G1 X178.539 Y156.21 E.01242
G1 F5435.562
G1 X178.939 Y156.21 E.01242
G1 F4560.232
G1 X179.339 Y156.21 E.01242
G1 F3761.702
G1 X179.739 Y156.21 E.01242
G1 F3039.973
G1 X180.139 Y156.21 E.01242
G1 F2395.043
G1 X180.298 Y156.21 E.00494
G1 F2160
G1 X180.298 Y163.79 E.23529
G1 F2304.927
G1 X180.199 Y163.79 E.00307
M204 S10000
G1 X179.683 Y163.583 F60000
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X180.09 Y163.175 E.01789
G1 X180.224 Y163.041
G1 X180.224 Y162.508
G1 X180.09 Y162.642
G1 X179.15 Y163.583 E.0413
G1 X179.016 Y163.716
G1 X178.483 Y163.716
G1 X178.616 Y163.583
G1 X180.09 Y162.109 E.06471
G1 X180.224 Y161.975
G1 X180.224 Y161.442
G1 X180.09 Y161.575
G1 X178.083 Y163.583 E.08812
G1 X177.949 Y163.716
G1 X177.416 Y163.716
G1 X177.55 Y163.583
G1 X180.09 Y161.042 E.11153
G1 X180.224 Y160.908
G1 X180.224 Y160.375
G1 X180.09 Y160.509
G1 X177.017 Y163.583 E.13494
G1 X176.883 Y163.716
G1 X176.35 Y163.716
G1 X176.483 Y163.583
G1 X180.09 Y159.976 E.15834
G1 X180.224 Y159.842
G1 X180.224 Y159.309
G1 X180.09 Y159.442
G1 X175.95 Y163.583 E.18175
G1 X175.816 Y163.716
G1 X175.283 Y163.716
G1 X175.417 Y163.583
G1 X180.09 Y158.909 E.20516
G1 X180.224 Y158.775
G1 X180.224 Y158.242
G1 X180.09 Y158.376
G1 X174.883 Y163.583 E.22857
G1 X174.75 Y163.716
G1 X174.217 Y163.716
G1 X174.35 Y163.583
G1 X180.09 Y157.843 E.25198
G1 X180.224 Y157.709
G1 X180.224 Y157.176
G1 X180.09 Y157.309
G1 X173.817 Y163.583 E.27539
G1 X173.683 Y163.716
G1 X173.15 Y163.716
G1 X173.284 Y163.583
G1 X180.09 Y156.776 E.2988
G1 X180.224 Y156.642
G1 X180.049 Y156.284
G1 X179.916 Y156.417
G1 X172.75 Y163.583 E.31454
G1 X172.617 Y163.716
G1 X172.084 Y163.716
G1 X172.217 Y163.583
G1 X179.382 Y156.417 E.31454
G1 X179.516 Y156.284
G1 X178.983 Y156.284
G1 X178.849 Y156.417
G1 X171.684 Y163.583 E.31454
G1 X171.55 Y163.716
G1 X171.017 Y163.716
G1 X171.151 Y163.583
G1 X178.316 Y156.417 E.31454
G1 X178.45 Y156.284
G1 X177.916 Y156.284
G1 X177.783 Y156.417
G1 X170.617 Y163.583 E.31454
G1 X170.484 Y163.716
G1 X169.951 Y163.716
G1 X170.084 Y163.583
G1 X177.249 Y156.417 E.31454
G1 X177.383 Y156.284
G1 X176.85 Y156.284
G1 X176.716 Y156.417
G1 X169.551 Y163.583 E.31454
G1 X169.417 Y163.716
G1 X168.884 Y163.716
G1 X169.018 Y163.583
G1 X176.183 Y156.417 E.31454
G1 X176.317 Y156.284
G1 X175.783 Y156.284
G1 X175.65 Y156.417
G1 X168.484 Y163.583 E.31454
G1 X168.351 Y163.716
G1 X167.817 Y163.716
G1 X167.951 Y163.583
G1 X175.116 Y156.417 E.31454
G1 X175.25 Y156.284
G1 X174.717 Y156.284
G1 X174.583 Y156.417
G1 X167.418 Y163.583 E.31454
G1 X167.284 Y163.716
G1 X166.751 Y163.716
G1 X166.885 Y163.583
G1 X174.05 Y156.417 E.31454
G1 X174.184 Y156.284
G1 X173.65 Y156.284
G1 X173.517 Y156.417
G1 X166.351 Y163.583 E.31454
G1 X166.218 Y163.716
G1 X165.684 Y163.716
G1 X165.818 Y163.583
G1 X172.983 Y156.417 E.31454
G1 X173.117 Y156.284
G1 X172.584 Y156.284
G1 X172.45 Y156.417
G1 X165.285 Y163.583 E.31454
G1 X165.151 Y163.716
G1 X164.618 Y163.716
G1 X164.752 Y163.583
G1 X171.917 Y156.417 E.31454
G1 X172.05 Y156.284
G1 X171.517 Y156.284
G1 X171.384 Y156.417
G1 X164.218 Y163.583 E.31454
G1 X164.085 Y163.716
G1 X163.551 Y163.716
G1 X163.685 Y163.583
G1 X170.85 Y156.417 E.31454
G1 X170.984 Y156.284
G1 X170.451 Y156.284
G1 X170.317 Y156.417
G1 X163.152 Y163.583 E.31454
G1 X163.018 Y163.716
G1 X162.485 Y163.716
G1 X162.619 Y163.583
G1 X169.784 Y156.417 E.31454
G1 X169.917 Y156.284
G1 X169.384 Y156.284
G1 X169.251 Y156.417
G1 X162.085 Y163.583 E.31454
G1 X161.952 Y163.716
G1 X161.418 Y163.716
G1 X161.552 Y163.583
M73 P98 R0
G1 X168.717 Y156.417 E.31454
G1 X168.851 Y156.284
G1 X168.318 Y156.284
G1 X168.184 Y156.417
G1 X161.025 Y163.576 E.31427
G1 X160.891 Y163.71
G1 X160.891 Y163.177
G1 X161.025 Y163.043
G1 X167.651 Y156.417 E.29086
G1 X167.784 Y156.284
G1 X167.251 Y156.284
G1 X167.118 Y156.417
G1 X161.025 Y162.51 E.26745
G1 X160.891 Y162.643
G1 X160.891 Y162.11
G1 X161.025 Y161.977
G1 X166.584 Y156.417 E.24404
G1 X166.718 Y156.284
G1 X166.185 Y156.284
G1 X166.051 Y156.417
G1 X161.025 Y161.443 E.22063
G1 X160.891 Y161.577
G1 X160.891 Y161.044
G1 X161.025 Y160.91
G1 X165.518 Y156.417 E.19722
G1 X165.651 Y156.284
G1 X165.118 Y156.284
G1 X164.984 Y156.417
G1 X161.025 Y160.377 E.17381
G1 X160.891 Y160.51
G1 X160.891 Y159.977
G1 X161.025 Y159.844
G1 X164.451 Y156.417 E.1504
G1 X164.585 Y156.284
G1 X164.052 Y156.284
G1 X163.918 Y156.417
G1 X161.025 Y159.31 E.12699
G1 X160.891 Y159.444
G1 X160.891 Y158.911
G1 X161.025 Y158.777
G1 X163.385 Y156.417 E.10358
G1 X163.518 Y156.284
G1 X162.985 Y156.284
G1 X162.851 Y156.417
G1 X161.025 Y158.244 E.08018
G1 X160.891 Y158.377
G1 X160.891 Y157.844
G1 X161.025 Y157.711
G1 X162.318 Y156.417 E.05677
G1 X162.452 Y156.284
G1 X161.919 Y156.284
G1 X161.785 Y156.417
G1 X161.025 Y157.177 E.03336
; COOLING_NODE: 2
; WIPE_START
M204 S8000
G1 X161.732 Y156.47 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z12.4 I.4 J1.149 P1  F60000
G1 X175.194 Y151.79 Z12.4
G1 Z12
G1 E.4 F1800
; FEATURE: Outer wall
G1 F12000
M204 S5000
G1 X160.818 Y151.79 E.44624
G1 X160.818 Y144.21 E.23529
G1 X173.194 Y144.21 E.38416
G1 X173.594 Y144.21 E.01242
G1 F11487.835
G1 X173.994 Y144.21 E.01242
G1 F10197.878
G1 X174.394 Y144.21 E.01242
G1 F8984.721
G1 X174.794 Y144.21 E.01242
G1 F7848.365
G1 X175.194 Y144.21 E.01242
G1 F6788.808
G1 X175.268 Y144.21 E.00231
G1 F6600
G1 X175.268 Y151.79 E.23529
G1 F6636.499
G1 X175.254 Y151.79 E.00045
M204 S10000
G1 X174.619 Y151.583 F60000
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X175.061 Y151.14 E.01941
G1 X175.194 Y151.007
G1 X175.194 Y150.473
G1 X175.061 Y150.607
G1 X174.085 Y151.583 E.04282
G1 X173.952 Y151.716
G1 X173.418 Y151.716
G1 X173.552 Y151.583
G1 X175.061 Y150.074 E.06623
G1 X175.194 Y149.94
G1 X175.194 Y149.407
G1 X175.061 Y149.541
G1 X173.019 Y151.583 E.08964
G1 X172.885 Y151.716
G1 X172.352 Y151.716
G1 X172.486 Y151.583
G1 X175.061 Y149.007 E.11305
G1 X175.194 Y148.874
G1 X175.194 Y148.34
G1 X175.061 Y148.474
G1 X171.952 Y151.583 E.13646
G1 X171.819 Y151.716
G1 X171.285 Y151.716
G1 X171.419 Y151.583
G1 X175.061 Y147.941 E.15987
G1 X175.194 Y147.807
G1 X175.194 Y147.274
G1 X175.061 Y147.408
G1 X170.886 Y151.583 E.18328
G1 X170.752 Y151.716
G1 X170.219 Y151.716
G1 X170.353 Y151.583
G1 X175.061 Y146.874 E.20669
G1 X175.194 Y146.741
G1 X175.194 Y146.207
G1 X175.061 Y146.341
G1 X169.819 Y151.583 E.23009
G1 X169.686 Y151.716
G1 X169.152 Y151.716
G1 X169.286 Y151.583
G1 X175.061 Y145.808 E.2535
G1 X175.194 Y145.674
G1 X175.194 Y145.141
G1 X175.061 Y145.275
G1 X168.753 Y151.583 E.27691
G1 X168.619 Y151.716
G1 X168.086 Y151.716
G1 X168.219 Y151.583
G1 X175.061 Y144.741 E.30032
G1 X175.194 Y144.608
G1 X174.985 Y144.284
G1 X174.851 Y144.417
G1 X167.686 Y151.583 E.31454
G1 X167.553 Y151.716
G1 X167.019 Y151.716
G1 X167.153 Y151.583
G1 X174.318 Y144.417 E.31454
G1 X174.452 Y144.284
G1 X173.919 Y144.284
G1 X173.785 Y144.417
G1 X166.62 Y151.583 E.31454
G1 X166.486 Y151.716
G1 X165.953 Y151.716
G1 X166.086 Y151.583
G1 X173.252 Y144.417 E.31454
G1 X173.385 Y144.284
G1 X172.852 Y144.284
G1 X172.718 Y144.417
G1 X165.553 Y151.583 E.31454
G1 X165.42 Y151.716
G1 X164.886 Y151.716
G1 X165.02 Y151.583
G1 X172.185 Y144.417 E.31454
G1 X172.319 Y144.284
G1 X171.786 Y144.284
G1 X171.652 Y144.417
G1 X164.487 Y151.583 E.31454
G1 X164.353 Y151.716
G1 X163.82 Y151.716
G1 X163.953 Y151.583
G1 X171.119 Y144.417 E.31454
G1 X171.252 Y144.284
G1 X170.719 Y144.284
G1 X170.585 Y144.417
G1 X163.42 Y151.583 E.31454
G1 X163.287 Y151.716
G1 X162.753 Y151.716
G1 X162.887 Y151.583
G1 X170.052 Y144.417 E.31454
G1 X170.186 Y144.284
G1 X169.653 Y144.284
G1 X169.519 Y144.417
G1 X162.354 Y151.583 E.31454
G1 X162.22 Y151.716
G1 X161.687 Y151.716
G1 X161.82 Y151.583
G1 X168.986 Y144.417 E.31454
G1 X169.119 Y144.284
G1 X168.586 Y144.284
G1 X168.452 Y144.417
G1 X161.287 Y151.583 E.31454
G1 X161.153 Y151.716
G1 X160.891 Y151.445
G1 X161.025 Y151.311
G1 X167.919 Y144.417 E.30264
G1 X168.053 Y144.284
G1 X167.519 Y144.284
G1 X167.386 Y144.417
G1 X161.025 Y150.778 E.27923
G1 X160.891 Y150.912
G1 X160.891 Y150.379
G1 X161.025 Y150.245
G1 X166.853 Y144.417 E.25582
G1 X166.986 Y144.284
G1 X166.453 Y144.284
G1 X166.319 Y144.417
G1 X161.025 Y149.712 E.23241
G1 X160.891 Y149.845
G1 X160.891 Y149.312
G1 X161.025 Y149.178
G1 X165.786 Y144.417 E.209
G1 X165.92 Y144.284
G1 X165.386 Y144.284
G1 X165.253 Y144.417
G1 X161.025 Y148.645 E.18559
G1 X160.891 Y148.779
G1 X160.891 Y148.246
G1 X161.025 Y148.112
G1 X164.72 Y144.417 E.16218
G1 X164.853 Y144.284
G1 X164.32 Y144.284
G1 X164.186 Y144.417
G1 X161.025 Y147.579 E.13877
G1 X160.891 Y147.712
G1 X160.891 Y147.179
G1 X161.025 Y147.045
G1 X163.653 Y144.417 E.11536
G1 X163.787 Y144.284
G1 X163.253 Y144.284
G1 X163.12 Y144.417
G1 X161.025 Y146.512 E.09195
G1 X160.891 Y146.646
G1 X160.891 Y146.112
G1 X161.025 Y145.979
G1 X162.587 Y144.417 E.06855
G1 X162.72 Y144.284
G1 X162.187 Y144.284
G1 X162.053 Y144.417
G1 X161.025 Y145.446 E.04514
G1 X160.891 Y145.579
G1 X160.891 Y145.046
G1 X161.025 Y144.912
G1 X161.52 Y144.417 E.02173
; WIPE_START
M204 S8000
G1 X161.025 Y144.912 E-.26598
G1 X160.891 Y145.046 E-.07182
G1 X160.891 Y145.157 E-.0422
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
    

    

    
        M9711 M0 E0 U257 V159 Z12.4 S11 C10 O0 T3000
    

    
    
    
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
G1 Z12.4 F900 ; lower z a little
M1002 judge_flag timelapse_record_flag
M622 J1
    G150.3
    M400 ; wait all motion done
    M991 S0 P-1 ;end smooth timelapse at safe pos
    M400 S5 ;wait for last picture to be taken
M623  ;end of "timelapse_record_flag"

G90
G1 Z22 F900 ; lower z a little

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

    
        G1 Z106 F600
        G1 Z104
    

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

