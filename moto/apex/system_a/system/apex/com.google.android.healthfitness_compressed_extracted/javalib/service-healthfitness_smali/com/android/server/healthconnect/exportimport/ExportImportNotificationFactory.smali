.class public final Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/notifications/HealthConnectNotificationFactory;


# static fields
.field static final APP_ICON_DRAWABLE_NAME:Ljava/lang/String; = "health_connect_logo"

.field public static final FALLBACK_INTENT:Landroid/content/Intent;


# instance fields
.field public mAppIcon:Ljava/util/Optional;

.field public mContext:Landroid/content/Context;

.field public mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    const-string v1, "android.health.connect.action.HEALTH_HOME_SETTINGS"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->FALLBACK_INTENT:Landroid/content/Intent;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final createNotification(I)Landroid/app/Notification;
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 2
    .line 3
    const-string v1, "android.health.connect.action.START_IMPORT_FLOW"

    .line 4
    .line 5
    const-string v2, "import_notification_error_generic_error_title"

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    const/4 v4, 0x0

    .line 9
    const-string v5, "ExportImportNotificationFactory"

    .line 10
    .line 11
    packed-switch p1, :pswitch_data_23e

    .line 12
    .line 13
    .line 14
    const-string p0, "Invalid notification type "

    .line 15
    .line 16
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    return-object p0

    .line 21
    :pswitch_14
    const-string p1, "Creating \'more space needed error\' export notification"

    .line 22
    .line 23
    invoke-static {v5, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    const-string p1, "export_notification_error_more_space_needed_title"

    .line 27
    .line 28
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotificationOnlyTitle(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0

    .line 41
    :pswitch_28
    const-string p1, "Creating \'generic error\' export notification"

    .line 42
    .line 43
    invoke-static {v5, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    .line 45
    .line 46
    new-instance p1, Landroid/content/Intent;

    .line 47
    .line 48
    const-string v1, "android.health.connect.action.START_EXPORT_SETUP"

    .line 49
    .line 50
    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mContext:Landroid/content/Context;

    .line 54
    .line 55
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-virtual {v1, p1, v4}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    if-nez v1, :cond_42

    .line 64
    .line 65
    sget-object p1, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->FALLBACK_INTENT:Landroid/content/Intent;

    .line 66
    .line 67
    :cond_42
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    sget-object v1, Ljava/time/format/FormatStyle;->LONG:Ljava/time/format/FormatStyle;

    .line 72
    .line 73
    invoke-static {v1}, Ljava/time/format/DateTimeFormatter;->ofLocalizedDate(Ljava/time/format/FormatStyle;)Ljava/time/format/DateTimeFormatter;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    invoke-static {v2}, Ljava/time/LocalDate;->now(Ljava/time/ZoneId;)Ljava/time/LocalDate;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    invoke-virtual {v1, v2}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    const-string v2, "export_notification_error_generic_error_title"

    .line 90
    .line 91
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v2

    .line 95
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    iget-object v5, v0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPkgName:Ljava/lang/String;

    .line 100
    .line 101
    if-nez v5, :cond_69

    .line 102
    .line 103
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->initialisePackageNames()V

    .line 104
    .line 105
    .line 106
    :cond_69
    iget-object v5, v0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPkgName:Ljava/lang/String;

    .line 107
    .line 108
    iget-object v6, v0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourceLoadPackageName:Ljava/lang/String;

    .line 109
    .line 110
    if-nez v6, :cond_72

    .line 111
    .line 112
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->initialisePackageNames()V

    .line 113
    .line 114
    .line 115
    :cond_72
    iget-object v6, v0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourceLoadPackageName:Ljava/lang/String;

    .line 116
    .line 117
    const-string v7, "HealthConnectResContext"

    .line 118
    .line 119
    if-nez v5, :cond_7a

    .line 120
    .line 121
    :goto_78
    move v5, v4

    .line 122
    goto :goto_8e

    .line 123
    :cond_7a
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getResources()Landroid/content/res/Resources;

    .line 124
    .line 125
    .line 126
    move-result-object v5

    .line 127
    if-nez v5, :cond_86

    .line 128
    .line 129
    const-string v5, "Health Connect resource is null"

    .line 130
    .line 131
    invoke-static {v7, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    .line 133
    .line 134
    goto :goto_78

    .line 135
    :cond_86
    const-string v8, "string"

    .line 136
    .line 137
    const-string v9, "export_notification_error_generic_error_body_text"

    .line 138
    .line 139
    invoke-virtual {v5, v9, v8, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    .line 141
    .line 142
    move-result v5

    .line 143
    :goto_8e
    if-nez v5, :cond_92

    .line 144
    .line 145
    const/4 v1, 0x0

    .line 146
    goto :goto_96

    .line 147
    :cond_92
    invoke-virtual {v0, v5, v1}, Landroid/content/ContextWrapper;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v1

    .line 151
    :goto_96
    if-eqz v1, :cond_c2

    .line 152
    .line 153
    new-instance v5, Landroid/app/Notification$Action$Builder;

    .line 154
    .line 155
    invoke-virtual {p0}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getAppIcon()Ljava/util/Optional;

    .line 156
    .line 157
    .line 158
    move-result-object v6

    .line 159
    invoke-virtual {v6}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v6

    .line 163
    check-cast v6, Landroid/graphics/drawable/Icon;

    .line 164
    .line 165
    const-string v7, "export_notification_set_up_intent_button"

    .line 166
    .line 167
    invoke-virtual {v0, v7}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    invoke-direct {v5, v6, v0, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {v5}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 175
    .line 176
    .line 177
    move-result-object p1

    .line 178
    invoke-virtual {p0, v2, v1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotificationTitleAndBodyText(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 179
    .line 180
    .line 181
    move-result-object p0

    .line 182
    new-array v0, v3, [Landroid/app/Notification$Action;

    .line 183
    .line 184
    aput-object p1, v0, v4

    .line 185
    .line 186
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setActions([Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 191
    .line 192
    .line 193
    move-result-object p0

    .line 194
    return-object p0

    .line 195
    :cond_c2
    const-string p0, "Cannot find string with name export_notification_error_generic_error_body_text"

    .line 196
    .line 197
    invoke-static {v7, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    .line 199
    .line 200
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    const/4 p0, 0x0

    .line 204
    return-object p0

    .line 205
    :pswitch_cc
    const-string p1, "Creating \'version mismatch error\' notification"

    .line 206
    .line 207
    invoke-static {v5, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    .line 209
    .line 210
    new-instance p1, Landroid/content/Intent;

    .line 211
    .line 212
    const-string v1, "android.settings.SYSTEM_UPDATE_SETTINGS"

    .line 213
    .line 214
    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 215
    .line 216
    .line 217
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mContext:Landroid/content/Context;

    .line 218
    .line 219
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 220
    .line 221
    .line 222
    move-result-object v1

    .line 223
    invoke-virtual {v1, p1, v4}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    .line 224
    .line 225
    .line 226
    move-result-object v1

    .line 227
    if-nez v1, :cond_e6

    .line 228
    .line 229
    sget-object p1, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->FALLBACK_INTENT:Landroid/content/Intent;

    .line 230
    .line 231
    :cond_e6
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;

    .line 232
    .line 233
    .line 234
    move-result-object p1

    .line 235
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v1

    .line 239
    const-string v2, "import_notification_error_version_mismatch_body_text"

    .line 240
    .line 241
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v2

    .line 245
    new-instance v5, Landroid/app/Notification$Action$Builder;

    .line 246
    .line 247
    invoke-virtual {p0}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getAppIcon()Ljava/util/Optional;

    .line 248
    .line 249
    .line 250
    move-result-object v6

    .line 251
    invoke-virtual {v6}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 252
    .line 253
    .line 254
    move-result-object v6

    .line 255
    check-cast v6, Landroid/graphics/drawable/Icon;

    .line 256
    .line 257
    const-string v7, "import_notification_update_now_intent_button"

    .line 258
    .line 259
    invoke-virtual {v0, v7}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    move-result-object v0

    .line 263
    invoke-direct {v5, v6, v0, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 264
    .line 265
    .line 266
    invoke-virtual {v5}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 267
    .line 268
    .line 269
    move-result-object p1

    .line 270
    invoke-virtual {p0, v1, v2}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotificationTitleAndBodyText(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 271
    .line 272
    .line 273
    move-result-object p0

    .line 274
    new-array v0, v3, [Landroid/app/Notification$Action;

    .line 275
    .line 276
    aput-object p1, v0, v4

    .line 277
    .line 278
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setActions([Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 279
    .line 280
    .line 281
    move-result-object p0

    .line 282
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 283
    .line 284
    .line 285
    move-result-object p0

    .line 286
    return-object p0

    .line 287
    :pswitch_11e
    const-string p1, "Creating \'more space needed error\' notification"

    .line 288
    .line 289
    invoke-static {v5, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    .line 291
    .line 292
    const-string p1, "import_notification_error_more_space_needed_title"

    .line 293
    .line 294
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 295
    .line 296
    .line 297
    move-result-object p1

    .line 298
    const-string v1, "import_notification_error_more_space_needed_body_text"

    .line 299
    .line 300
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 301
    .line 302
    .line 303
    move-result-object v0

    .line 304
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotificationTitleAndBodyText(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 305
    .line 306
    .line 307
    move-result-object p0

    .line 308
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 309
    .line 310
    .line 311
    move-result-object p0

    .line 312
    return-object p0

    .line 313
    :pswitch_138
    const-string p1, "Creating \'invalid file error\' notification"

    .line 314
    .line 315
    invoke-static {v5, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    .line 317
    .line 318
    new-instance p1, Landroid/content/Intent;

    .line 319
    .line 320
    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 321
    .line 322
    .line 323
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mContext:Landroid/content/Context;

    .line 324
    .line 325
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 326
    .line 327
    .line 328
    move-result-object v1

    .line 329
    invoke-virtual {v1, p1, v4}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    .line 330
    .line 331
    .line 332
    move-result-object v1

    .line 333
    if-nez v1, :cond_150

    .line 334
    .line 335
    sget-object p1, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->FALLBACK_INTENT:Landroid/content/Intent;

    .line 336
    .line 337
    :cond_150
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;

    .line 338
    .line 339
    .line 340
    move-result-object p1

    .line 341
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 342
    .line 343
    .line 344
    move-result-object v1

    .line 345
    const-string v2, "import_notification_error_invalid_file_body_text"

    .line 346
    .line 347
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 348
    .line 349
    .line 350
    move-result-object v2

    .line 351
    new-instance v5, Landroid/app/Notification$Action$Builder;

    .line 352
    .line 353
    invoke-virtual {p0}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getAppIcon()Ljava/util/Optional;

    .line 354
    .line 355
    .line 356
    move-result-object v6

    .line 357
    invoke-virtual {v6}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 358
    .line 359
    .line 360
    move-result-object v6

    .line 361
    check-cast v6, Landroid/graphics/drawable/Icon;

    .line 362
    .line 363
    const-string v7, "import_notification_choose_file_intent_button"

    .line 364
    .line 365
    invoke-virtual {v0, v7}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 366
    .line 367
    .line 368
    move-result-object v0

    .line 369
    invoke-direct {v5, v6, v0, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 370
    .line 371
    .line 372
    invoke-virtual {v5}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 373
    .line 374
    .line 375
    move-result-object p1

    .line 376
    invoke-virtual {p0, v1, v2}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotificationTitleAndBodyText(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 377
    .line 378
    .line 379
    move-result-object p0

    .line 380
    new-array v0, v3, [Landroid/app/Notification$Action;

    .line 381
    .line 382
    aput-object p1, v0, v4

    .line 383
    .line 384
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setActions([Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 385
    .line 386
    .line 387
    move-result-object p0

    .line 388
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 389
    .line 390
    .line 391
    move-result-object p0

    .line 392
    return-object p0

    .line 393
    :pswitch_188
    const-string p1, "Creating \'generic error\' notification"

    .line 394
    .line 395
    invoke-static {v5, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    .line 397
    .line 398
    new-instance p1, Landroid/content/Intent;

    .line 399
    .line 400
    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 401
    .line 402
    .line 403
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mContext:Landroid/content/Context;

    .line 404
    .line 405
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 406
    .line 407
    .line 408
    move-result-object v1

    .line 409
    invoke-virtual {v1, p1, v4}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    .line 410
    .line 411
    .line 412
    move-result-object v1

    .line 413
    if-nez v1, :cond_1a0

    .line 414
    .line 415
    sget-object p1, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->FALLBACK_INTENT:Landroid/content/Intent;

    .line 416
    .line 417
    :cond_1a0
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;

    .line 418
    .line 419
    .line 420
    move-result-object p1

    .line 421
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 422
    .line 423
    .line 424
    move-result-object v1

    .line 425
    const-string v2, "import_notification_error_generic_error_body_text"

    .line 426
    .line 427
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v2

    .line 431
    new-instance v5, Landroid/app/Notification$Action$Builder;

    .line 432
    .line 433
    invoke-virtual {p0}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getAppIcon()Ljava/util/Optional;

    .line 434
    .line 435
    .line 436
    move-result-object v6

    .line 437
    invoke-virtual {v6}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 438
    .line 439
    .line 440
    move-result-object v6

    .line 441
    check-cast v6, Landroid/graphics/drawable/Icon;

    .line 442
    .line 443
    const-string v7, "import_notification_try_again_intent_button"

    .line 444
    .line 445
    invoke-virtual {v0, v7}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 446
    .line 447
    .line 448
    move-result-object v0

    .line 449
    invoke-direct {v5, v6, v0, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 450
    .line 451
    .line 452
    invoke-virtual {v5}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 453
    .line 454
    .line 455
    move-result-object p1

    .line 456
    invoke-virtual {p0, v1, v2}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotificationTitleAndBodyText(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 457
    .line 458
    .line 459
    move-result-object p0

    .line 460
    new-array v0, v3, [Landroid/app/Notification$Action;

    .line 461
    .line 462
    aput-object p1, v0, v4

    .line 463
    .line 464
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setActions([Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 465
    .line 466
    .line 467
    move-result-object p0

    .line 468
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 469
    .line 470
    .line 471
    move-result-object p0

    .line 472
    return-object p0

    .line 473
    :pswitch_1d8
    const-string p1, "Creating \'import complete\' notification"

    .line 474
    .line 475
    invoke-static {v5, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    .line 477
    .line 478
    new-instance p1, Landroid/content/Intent;

    .line 479
    .line 480
    const-string v1, "android.health.connect.action.MANAGE_HEALTH_DATA"

    .line 481
    .line 482
    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 483
    .line 484
    .line 485
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mContext:Landroid/content/Context;

    .line 486
    .line 487
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 488
    .line 489
    .line 490
    move-result-object v1

    .line 491
    invoke-virtual {v1, p1, v4}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    .line 492
    .line 493
    .line 494
    move-result-object v1

    .line 495
    if-nez v1, :cond_1f2

    .line 496
    .line 497
    sget-object p1, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->FALLBACK_INTENT:Landroid/content/Intent;

    .line 498
    .line 499
    :cond_1f2
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;

    .line 500
    .line 501
    .line 502
    move-result-object p1

    .line 503
    const-string v1, "import_notification_import_complete_title"

    .line 504
    .line 505
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 506
    .line 507
    .line 508
    move-result-object v1

    .line 509
    new-instance v2, Landroid/app/Notification$Action$Builder;

    .line 510
    .line 511
    invoke-virtual {p0}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getAppIcon()Ljava/util/Optional;

    .line 512
    .line 513
    .line 514
    move-result-object v5

    .line 515
    invoke-virtual {v5}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 516
    .line 517
    .line 518
    move-result-object v5

    .line 519
    check-cast v5, Landroid/graphics/drawable/Icon;

    .line 520
    .line 521
    const-string v6, "import_notification_open_intent_button"

    .line 522
    .line 523
    invoke-virtual {v0, v6}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 524
    .line 525
    .line 526
    move-result-object v0

    .line 527
    invoke-direct {v2, v5, v0, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 528
    .line 529
    .line 530
    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 531
    .line 532
    .line 533
    move-result-object p1

    .line 534
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotificationOnlyTitle(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 535
    .line 536
    .line 537
    move-result-object p0

    .line 538
    new-array v0, v3, [Landroid/app/Notification$Action;

    .line 539
    .line 540
    aput-object p1, v0, v4

    .line 541
    .line 542
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setActions([Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 543
    .line 544
    .line 545
    move-result-object p0

    .line 546
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 547
    .line 548
    .line 549
    move-result-object p0

    .line 550
    return-object p0

    .line 551
    :pswitch_226
    const-string p1, "Creating \'import in progress\' notification"

    .line 552
    .line 553
    invoke-static {v5, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    .line 555
    .line 556
    const-string p1, "import_notification_import_in_progress_title"

    .line 557
    .line 558
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 559
    .line 560
    .line 561
    move-result-object p1

    .line 562
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotificationOnlyTitle(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 563
    .line 564
    .line 565
    move-result-object p0

    .line 566
    invoke-virtual {p0, v4, v4, v3}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 567
    .line 568
    .line 569
    move-result-object p0

    .line 570
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 571
    .line 572
    .line 573
    move-result-object p0

    .line 574
    return-object p0

    .line 575
    :pswitch_data_23e
    .packed-switch 0x0
        :pswitch_226
        :pswitch_1d8
        :pswitch_188
        :pswitch_138
        :pswitch_11e
        :pswitch_cc
        :pswitch_28
        :pswitch_14
    .end packed-switch
.end method

.method public final createNotificationOnlyTitle(Ljava/lang/String;)Landroid/app/Notification$Builder;
    .registers 5

    .line 1
    new-instance v0, Landroid/app/Notification$Builder;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mContext:Landroid/content/Context;

    .line 4
    .line 5
    const-string v2, "healthconnect-channel"

    .line 6
    .line 7
    invoke-direct {v0, v1, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    const/4 v0, 0x1

    .line 15
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-virtual {p0}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getAppIcon()Ljava/util/Optional;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_29

    .line 28
    .line 29
    invoke-virtual {p0}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->getAppIcon()Ljava/util/Optional;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    check-cast p0, Landroid/graphics/drawable/Icon;

    .line 38
    .line 39
    invoke-virtual {p1, p0}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    .line 40
    .line 41
    .line 42
    :cond_29
    return-object p1
.end method

.method public final createNotificationTitleAndBodyText(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification$Builder;
    .registers 3

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotificationOnlyTitle(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance p1, Landroid/app/Notification$BigTextStyle;

    .line 6
    .line 7
    invoke-direct {p1}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 15
    .line 16
    .line 17
    return-object p0
.end method

.method public final getAppIcon()Ljava/util/Optional;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mAppIcon:Ljava/util/Optional;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_1b

    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getIconByDrawableName()Landroid/graphics/drawable/Icon;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    if-nez v0, :cond_15

    .line 16
    .line 17
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    goto :goto_19

    .line 22
    :cond_15
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    :goto_19
    iput-object v0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mAppIcon:Ljava/util/Optional;

    .line 27
    .line 28
    :cond_1b
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mAppIcon:Ljava/util/Optional;

    .line 29
    .line 30
    return-object p0
.end method

.method public final getNotificationStringResources()[Ljava/lang/String;
    .registers 20

    .line 1
    const-string v17, "export_notification_set_up_intent_button"

    .line 2
    .line 3
    const-string v18, "export_notification_free_up_space_intent_button"

    .line 4
    .line 5
    const-string v1, "import_notification_import_in_progress_title"

    .line 6
    .line 7
    const-string v2, "import_notification_import_complete_title"

    .line 8
    .line 9
    const-string v3, "import_notification_error_generic_error_title"

    .line 10
    .line 11
    const-string v4, "import_notification_error_generic_error_body_text"

    .line 12
    .line 13
    const-string v5, "import_notification_error_invalid_file_body_text"

    .line 14
    .line 15
    const-string v6, "import_notification_error_more_space_needed_title"

    .line 16
    .line 17
    const-string v7, "import_notification_error_more_space_needed_body_text"

    .line 18
    .line 19
    const-string v8, "import_notification_error_version_mismatch_body_text"

    .line 20
    .line 21
    const-string v9, "import_notification_open_intent_button"

    .line 22
    .line 23
    const-string v10, "import_notification_choose_file_intent_button"

    .line 24
    .line 25
    const-string v11, "import_notification_try_again_intent_button"

    .line 26
    .line 27
    const-string v12, "import_notification_update_now_intent_button"

    .line 28
    .line 29
    const-string v13, "export_notification_error_generic_error_title"

    .line 30
    .line 31
    const-string v14, "export_notification_error_more_space_needed_title"

    .line 32
    .line 33
    const-string v15, "export_notification_error_generic_error_body_text"

    .line 34
    .line 35
    const-string v16, "export_notification_error_more_space_needed_body_text"

    .line 36
    .line 37
    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    return-object v0
.end method

.method public final getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    const/4 v2, 0x0

    .line 8
    const/high16 v3, 0x4000000

    .line 9
    .line 10
    :try_start_9
    invoke-static {p0, v2, p1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 11
    .line 12
    .line 13
    move-result-object p0
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_11

    .line 14
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 15
    .line 16
    .line 17
    return-object p0

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 20
    .line 21
    .line 22
    throw p0
.end method
