.class public final Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$Api36Impl;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$AppFunctionCompat;


# instance fields
.field public mAppFunctionManager:Landroid/app/appfunctions/AppFunctionManager;


# virtual methods
.method public final isValidAppFunctionAgent(Ljava/lang/String;)Z
    .registers 12

    .line 1
    sget-boolean v0, Lcom/android/server/appsearch/permission/flags/FeatureFlagsImpl;->isCached:Z

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-nez v0, :cond_1fc

    .line 5
    .line 6
    const-string v0, "FeatureFlagsImplExport"

    .line 7
    .line 8
    :try_start_7
    const-string v2, "android.permission.flags"

    .line 9
    .line 10
    invoke-static {v2}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    const-string v3, "access_local_network_permission_enabled"

    .line 15
    .line 16
    const/4 v4, 0x0

    .line 17
    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 18
    .line 19
    .line 20
    const-string v3, "use_loopback_interface_permission_enabled"

    .line 21
    .line 22
    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 23
    .line 24
    .line 25
    const-string v3, "granular_health_permissions_phase_two_enabled"

    .line 26
    .line 27
    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 28
    .line 29
    .line 30
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 31
    .line 32
    const/16 v5, 0x24

    .line 33
    .line 34
    if-lt v3, v5, :cond_24

    .line 35
    .line 36
    goto :goto_29

    .line 37
    :cond_24
    const-string v6, "replace_body_sensor_permission_enabled"

    .line 38
    .line 39
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 40
    .line 41
    .line 42
    :goto_29
    const-string v6, "skin_temp_oxygen_saturation_health_services_pregrant_enabled"

    .line 43
    .line 44
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 45
    .line 46
    .line 47
    const-string v6, "content_restriction_role_enabled"

    .line 48
    .line 49
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 50
    .line 51
    .line 52
    const-string v6, "device_policy_management_role_split_create_managed_profile_enabled"

    .line 53
    .line 54
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 55
    .line 56
    .line 57
    if-lt v3, v5, :cond_3b

    .line 58
    .line 59
    goto :goto_40

    .line 60
    :cond_3b
    const-string v6, "health_connect_backup_restore_permission_enabled"

    .line 61
    .line 62
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 63
    .line 64
    .line 65
    :goto_40
    const-string v6, "health_connect_provide_device_data_permission_enabled"

    .line 66
    .line 67
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 68
    .line 69
    .line 70
    const-string v6, "manage_default_notes_role_package_enabled"

    .line 71
    .line 72
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 73
    .line 74
    .line 75
    if-lt v3, v5, :cond_4d

    .line 76
    .line 77
    goto :goto_52

    .line 78
    :cond_4d
    const-string v6, "allow_host_permission_dialogs_on_virtual_devices"

    .line 79
    .line 80
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 81
    .line 82
    .line 83
    :goto_52
    const-string v6, "allowlist_service_enabled"

    .line 84
    .line 85
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 86
    .line 87
    .line 88
    const-string v6, "app_function_access_api_enabled"

    .line 89
    .line 90
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 91
    .line 92
    .line 93
    move-result v6

    .line 94
    sput-boolean v6, Lcom/android/server/appsearch/permission/flags/FeatureFlagsImpl;->appFunctionAccessApiEnabled:Z

    .line 95
    .line 96
    const-string v6, "app_function_access_ui_enabled"

    .line 97
    .line 98
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 99
    .line 100
    .line 101
    const-string v6, "assist_settings_privacy_improvements_enabled"

    .line 102
    .line 103
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 104
    .line 105
    .line 106
    if-lt v3, v5, :cond_6c

    .line 107
    .line 108
    goto :goto_71

    .line 109
    :cond_6c
    const-string v6, "check_op_overload_api_enabled"

    .line 110
    .line 111
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 112
    .line 113
    .line 114
    :goto_71
    const/16 v6, 0x23

    .line 115
    .line 116
    if-lt v3, v6, :cond_76

    .line 117
    .line 118
    goto :goto_7b

    .line 119
    :cond_76
    const-string v7, "device_aware_permission_apis_enabled"

    .line 120
    .line 121
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 122
    .line 123
    .line 124
    :goto_7b
    if-lt v3, v6, :cond_7e

    .line 125
    .line 126
    goto :goto_83

    .line 127
    :cond_7e
    const-string v7, "device_aware_permissions_enabled"

    .line 128
    .line 129
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 130
    .line 131
    .line 132
    :goto_83
    const-string v7, "device_id_in_op_proxy_info_enabled"

    .line 133
    .line 134
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 135
    .line 136
    .line 137
    const-string v7, "enable_aiai_proxied_text_classifiers"

    .line 138
    .line 139
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 140
    .line 141
    .line 142
    const-string v7, "enable_all_sqlite_appops_accesses"

    .line 143
    .line 144
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 145
    .line 146
    .line 147
    if-lt v3, v5, :cond_95

    .line 148
    .line 149
    goto :goto_9a

    .line 150
    :cond_95
    const-string v7, "enable_otp_in_text_classifiers"

    .line 151
    .line 152
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 153
    .line 154
    .line 155
    :goto_9a
    const-string v7, "enable_sqlite_appops_accesses"

    .line 156
    .line 157
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 158
    .line 159
    .line 160
    if-lt v3, v5, :cond_a2

    .line 161
    .line 162
    goto :goto_a7

    .line 163
    :cond_a2
    const-string v7, "enhanced_confirmation_in_call_apis_enabled"

    .line 164
    .line 165
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 166
    .line 167
    .line 168
    :goto_a7
    if-lt v3, v6, :cond_aa

    .line 169
    .line 170
    goto :goto_af

    .line 171
    :cond_aa
    const-string v7, "enhanced_confirmation_mode_apis_enabled"

    .line 172
    .line 173
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 174
    .line 175
    .line 176
    :goto_af
    const v7, 0x36ee81

    .line 177
    .line 178
    .line 179
    const v8, 0x186a0

    .line 180
    .line 181
    .line 182
    if-lt v3, v5, :cond_c7

    .line 183
    .line 184
    if-ge v3, v5, :cond_bc

    .line 185
    .line 186
    mul-int v9, v3, v8

    .line 187
    .line 188
    goto :goto_be

    .line 189
    :cond_bc
    sget v9, Landroid/os/Build$VERSION;->SDK_INT_FULL:I

    .line 190
    .line 191
    :goto_be
    if-lt v9, v7, :cond_c7

    .line 192
    .line 193
    goto :goto_cc

    .line 194
    :catch_c1
    move-exception v2

    .line 195
    goto/16 :goto_1eb

    .line 196
    .line 197
    :catch_c4
    move-exception v2

    .line 198
    goto/16 :goto_1f3

    .line 199
    .line 200
    :cond_c7
    const-string v9, "fine_power_monitor_permission"

    .line 201
    .line 202
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 203
    .line 204
    .line 205
    :goto_cc
    if-lt v3, v6, :cond_cf

    .line 206
    .line 207
    goto :goto_d4

    .line 208
    :cond_cf
    const-string v9, "get_emergency_role_holder_api_enabled"

    .line 209
    .line 210
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 211
    .line 212
    .line 213
    :goto_d4
    const-string v9, "grant_read_blocked_numbers_to_system_ui_intelligence"

    .line 214
    .line 215
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 216
    .line 217
    .line 218
    const-string v9, "location_button_enabled"

    .line 219
    .line 220
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 221
    .line 222
    .line 223
    if-lt v3, v5, :cond_e1

    .line 224
    .line 225
    goto :goto_e6

    .line 226
    :cond_e1
    const-string v9, "location_bypass_privacy_dashboard_enabled"

    .line 227
    .line 228
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 229
    .line 230
    .line 231
    :goto_e6
    const-string v9, "location_permission_new_radio_buttons_enabled"

    .line 232
    .line 233
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 234
    .line 235
    .line 236
    const-string v9, "new_default_app_confirmation_dialog_enabled"

    .line 237
    .line 238
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 239
    .line 240
    .line 241
    if-lt v3, v5, :cond_f3

    .line 242
    .line 243
    goto :goto_f8

    .line 244
    :cond_f3
    const-string v9, "note_op_batching_enabled"

    .line 245
    .line 246
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 247
    .line 248
    .line 249
    :goto_f8
    if-lt v3, v6, :cond_fb

    .line 250
    .line 251
    goto :goto_100

    .line 252
    :cond_fb
    const-string v9, "op_enable_mobile_data_by_user"

    .line 253
    .line 254
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 255
    .line 256
    .line 257
    :goto_100
    const-string v9, "permission_request_short_circuit_enabled"

    .line 258
    .line 259
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 260
    .line 261
    .line 262
    const-string v9, "permission_tree_apis_deprecated"

    .line 263
    .line 264
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 265
    .line 266
    .line 267
    const-string v9, "ppd_manifest_enabled"

    .line 268
    .line 269
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 270
    .line 271
    .line 272
    const-string v9, "ppd_purpose_enabled"

    .line 273
    .line 274
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 275
    .line 276
    .line 277
    const-string v9, "rate_limit_batched_note_op_async_callbacks_enabled"

    .line 278
    .line 279
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 280
    .line 281
    .line 282
    const-string v9, "read_media_documents_permission_enabled"

    .line 283
    .line 284
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 285
    .line 286
    .line 287
    const-string v9, "restrict_assist_structure_screen_content_enabled"

    .line 288
    .line 289
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 290
    .line 291
    .line 292
    if-lt v3, v6, :cond_126

    .line 293
    .line 294
    goto :goto_12b

    .line 295
    :cond_126
    const-string v9, "retail_demo_role_enabled"

    .line 296
    .line 297
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 298
    .line 299
    .line 300
    :goto_12b
    if-lt v3, v6, :cond_12e

    .line 301
    .line 302
    goto :goto_133

    .line 303
    :cond_12e
    const-string v9, "sensitive_notification_app_protection"

    .line 304
    .line 305
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 306
    .line 307
    .line 308
    :goto_133
    const-string v9, "set_next_attribution_source"

    .line 309
    .line 310
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 311
    .line 312
    .line 313
    if-lt v3, v6, :cond_13b

    .line 314
    .line 315
    goto :goto_140

    .line 316
    :cond_13b
    const-string v9, "should_register_attribution_source"

    .line 317
    .line 318
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 319
    .line 320
    .line 321
    :goto_140
    const-string v9, "should_show_permission_rationale_in_context_enabled"

    .line 322
    .line 323
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 324
    .line 325
    .line 326
    if-lt v3, v5, :cond_148

    .line 327
    .line 328
    goto :goto_14d

    .line 329
    :cond_148
    const-string v9, "sync_on_op_noted_api"

    .line 330
    .line 331
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 332
    .line 333
    .line 334
    :goto_14d
    if-lt v3, v6, :cond_150

    .line 335
    .line 336
    goto :goto_155

    .line 337
    :cond_150
    const-string v9, "system_server_role_controller_enabled"

    .line 338
    .line 339
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 340
    .line 341
    .line 342
    :goto_155
    if-lt v3, v5, :cond_158

    .line 343
    .line 344
    goto :goto_15d

    .line 345
    :cond_158
    const-string v9, "system_vendor_intelligence_role_enabled"

    .line 346
    .line 347
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 348
    .line 349
    .line 350
    :goto_15d
    if-lt v3, v5, :cond_160

    .line 351
    .line 352
    goto :goto_165

    .line 353
    :cond_160
    const-string v9, "text_classifier_choice_api_enabled"

    .line 354
    .line 355
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 356
    .line 357
    .line 358
    :goto_165
    if-lt v3, v5, :cond_168

    .line 359
    .line 360
    goto :goto_16d

    .line 361
    :cond_168
    const-string v9, "unknown_call_package_install_blocking_enabled"

    .line 362
    .line 363
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 364
    .line 365
    .line 366
    :goto_16d
    if-lt v3, v5, :cond_170

    .line 367
    .line 368
    goto :goto_175

    .line 369
    :cond_170
    const-string v9, "unknown_call_setting_blocked_logging_enabled"

    .line 370
    .line 371
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 372
    .line 373
    .line 374
    :goto_175
    if-lt v3, v5, :cond_178

    .line 375
    .line 376
    goto :goto_17d

    .line 377
    :cond_178
    const-string v9, "updatable_text_classifier_for_otp_detection_enabled"

    .line 378
    .line 379
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 380
    .line 381
    .line 382
    :goto_17d
    const-string v9, "voice_activation_permission_apis"

    .line 383
    .line 384
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 385
    .line 386
    .line 387
    if-lt v3, v5, :cond_185

    .line 388
    .line 389
    goto :goto_18a

    .line 390
    :cond_185
    const-string v9, "use_profile_labels_for_default_app_section_titles"

    .line 391
    .line 392
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 393
    .line 394
    .line 395
    :goto_18a
    const-string v9, "open_safety_center_apis"

    .line 396
    .line 397
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 398
    .line 399
    .line 400
    if-lt v3, v5, :cond_19b

    .line 401
    .line 402
    if-ge v3, v5, :cond_196

    .line 403
    .line 404
    mul-int v9, v3, v8

    .line 405
    .line 406
    goto :goto_198

    .line 407
    :cond_196
    sget v9, Landroid/os/Build$VERSION;->SDK_INT_FULL:I

    .line 408
    .line 409
    :goto_198
    if-lt v9, v7, :cond_19b

    .line 410
    .line 411
    goto :goto_1a0

    .line 412
    :cond_19b
    const-string v9, "enable_system_supervision_role_behavior"

    .line 413
    .line 414
    invoke-virtual {v2, v9, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 415
    .line 416
    .line 417
    :goto_1a0
    if-lt v3, v5, :cond_1ab

    .line 418
    .line 419
    if-ge v3, v5, :cond_1a6

    .line 420
    .line 421
    mul-int/2addr v8, v3

    .line 422
    goto :goto_1a8

    .line 423
    :cond_1a6
    sget v8, Landroid/os/Build$VERSION;->SDK_INT_FULL:I

    .line 424
    .line 425
    :goto_1a8
    if-lt v8, v7, :cond_1ab

    .line 426
    .line 427
    goto :goto_1b0

    .line 428
    :cond_1ab
    const-string v7, "supervision_role_enabled"

    .line 429
    .line 430
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 431
    .line 432
    .line 433
    :goto_1b0
    if-lt v3, v5, :cond_1b3

    .line 434
    .line 435
    goto :goto_1b8

    .line 436
    :cond_1b3
    const-string v7, "supervision_role_permission_update_enabled"

    .line 437
    .line 438
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 439
    .line 440
    .line 441
    :goto_1b8
    const-string v7, "interact_cellbroadcast_permission_enabled"

    .line 442
    .line 443
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 444
    .line 445
    .line 446
    if-lt v3, v5, :cond_1c0

    .line 447
    .line 448
    goto :goto_1c5

    .line 449
    :cond_1c0
    const-string v7, "ranging_permission_enabled"

    .line 450
    .line 451
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 452
    .line 453
    .line 454
    :goto_1c5
    if-lt v3, v6, :cond_1c8

    .line 455
    .line 456
    goto :goto_1cd

    .line 457
    :cond_1c8
    const-string v7, "factory_reset_prep_permission_apis"

    .line 458
    .line 459
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 460
    .line 461
    .line 462
    :goto_1cd
    if-lt v3, v5, :cond_1d0

    .line 463
    .line 464
    goto :goto_1d5

    .line 465
    :cond_1d0
    const-string v7, "wallet_role_cross_user_enabled"

    .line 466
    .line 467
    invoke-virtual {v2, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 468
    .line 469
    .line 470
    :goto_1d5
    if-lt v3, v6, :cond_1d8

    .line 471
    .line 472
    goto :goto_1dd

    .line 473
    :cond_1d8
    const-string v6, "wallet_role_enabled"

    .line 474
    .line 475
    invoke-virtual {v2, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 476
    .line 477
    .line 478
    :goto_1dd
    if-lt v3, v5, :cond_1e0

    .line 479
    .line 480
    goto :goto_1e5

    .line 481
    :cond_1e0
    const-string v3, "wallet_role_icon_property_enabled"

    .line 482
    .line 483
    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 484
    .line 485
    .line 486
    :goto_1e5
    const-string v3, "active_watch_face_role_enabled"

    .line 487
    .line 488
    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z
    :try_end_1ea
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_1ea} :catch_c4
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_1ea} :catch_c1

    .line 489
    .line 490
    .line 491
    goto :goto_1fa

    .line 492
    :goto_1eb
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 493
    .line 494
    .line 495
    move-result-object v2

    .line 496
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    .line 498
    .line 499
    goto :goto_1fa

    .line 500
    :goto_1f3
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 501
    .line 502
    .line 503
    move-result-object v2

    .line 504
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    .line 506
    .line 507
    :goto_1fa
    sput-boolean v1, Lcom/android/server/appsearch/permission/flags/FeatureFlagsImpl;->isCached:Z

    .line 508
    .line 509
    :cond_1fc
    sget-boolean v0, Lcom/android/server/appsearch/permission/flags/FeatureFlagsImpl;->appFunctionAccessApiEnabled:Z

    .line 510
    .line 511
    if-nez v0, :cond_201

    .line 512
    .line 513
    return v1

    .line 514
    :cond_201
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 515
    .line 516
    .line 517
    iget-object p0, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$Api36Impl;->mAppFunctionManager:Landroid/app/appfunctions/AppFunctionManager;

    .line 518
    .line 519
    invoke-virtual {p0}, Landroid/app/appfunctions/AppFunctionManager;->getValidAgents()Ljava/util/List;

    .line 520
    .line 521
    .line 522
    move-result-object p0

    .line 523
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 524
    .line 525
    .line 526
    move-result p0

    .line 527
    return p0
.end method
