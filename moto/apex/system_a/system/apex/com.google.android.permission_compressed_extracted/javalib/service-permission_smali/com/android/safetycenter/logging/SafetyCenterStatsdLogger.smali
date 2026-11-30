.class public abstract Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;
.super Ljava/lang/Object;
.source "SafetyCenterStatsdLogger.java"


# direct methods
.method static createSafetyStateEvent(IJJ)Landroid/util/StatsEvent;
    .registers 11

    const/16 v0, 0x27ac

    .line 165
    invoke-static {p0}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toSafetyStateOverallSeverityLevel(I)I

    move-result v1

    move-wide v2, p1

    move-wide v4, p3

    .line 163
    invoke-static/range {v0 .. v5}, Lcom/android/permission/PermissionStatsLog;->buildStatsEvent(IIJJ)Landroid/util/StatsEvent;

    move-result-object p0

    return-object p0
.end method

.method private static idStringToLong(Ljava/lang/String;)J
    .registers 4

    .line 440
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_6
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_6} :catch_1b

    .line 445
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 446
    new-instance p0, Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {p0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v0

    return-wide v0

    :catch_1b
    move-exception v0

    .line 442
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Couldn\'t encode safety source id: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SafetyCenterStatsdLog"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static toInteractionReportedProfileType(I)I
    .registers 3

    const/4 v0, 0x1

    if-eqz p0, :cond_20

    const/4 v1, 0x2

    if-eq p0, v0, :cond_1f

    if-eq p0, v1, :cond_1d

    .line 429
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "interaction enum requested for unknown profile type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterStatsdLog"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1d
    const/4 p0, 0x3

    return p0

    :cond_1f
    return v1

    :cond_20
    return v0
.end method

.method private static toInteractionReportedSeverityLevel(I)I
    .registers 3

    const/16 v0, 0x64

    if-eq p0, v0, :cond_2b

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_29

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_27

    const/16 v0, 0x190

    if-eq p0, v0, :cond_25

    .line 496
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected SafetySourceData.SeverityLevel: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterStatsdLog"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_25
    const/4 p0, 0x4

    return p0

    :cond_27
    const/4 p0, 0x3

    return p0

    :cond_29
    const/4 p0, 0x2

    return p0

    :cond_2b
    const/4 p0, 0x1

    return p0
.end method

.method private static toSafetySourceStateCollectedCollectionType(Landroid/safetycenter/SafetyEvent;)I
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 505
    :cond_4
    invoke-virtual {p0}, Landroid/safetycenter/SafetyEvent;->getType()I

    move-result p0

    const/16 v0, 0xc8

    if-ne p0, v0, :cond_e

    const/4 p0, 0x2

    return p0

    :cond_e
    const/4 p0, 0x1

    return p0
.end method

.method private static toSafetySourceStateCollectedSeverityLevel(Ljava/lang/Integer;)I
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 470
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x64

    if-eq v1, v2, :cond_32

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_30

    const/16 v2, 0x12c

    if-eq v1, v2, :cond_2e

    const/16 v2, 0x190

    if-eq v1, v2, :cond_2c

    .line 480
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected SafetySourceData.SeverityLevel: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SafetyCenterStatsdLog"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_2c
    const/4 p0, 0x4

    return p0

    :cond_2e
    const/4 p0, 0x3

    return p0

    :cond_30
    const/4 p0, 0x2

    return p0

    :cond_32
    const/4 p0, 0x1

    return p0
.end method

.method private static toSafetyStateOverallSeverityLevel(I)I
    .registers 4

    const/16 v0, 0x3e8

    const/4 v1, 0x0

    if-eq p0, v0, :cond_2b

    const/16 v0, 0x44c

    if-eq p0, v0, :cond_29

    const/16 v0, 0x4b0

    if-eq p0, v0, :cond_27

    const/16 v0, 0x514

    if-eq p0, v0, :cond_25

    .line 461
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected SafetyCenterStatus.OverallSeverityLevel: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterStatsdLog"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_25
    const/4 p0, 0x4

    return p0

    :cond_27
    const/4 p0, 0x3

    return p0

    :cond_29
    const/4 p0, 0x2

    return p0

    :cond_2b
    return v1
.end method

.method private static toSourceRefreshEventType(I)I
    .registers 3

    if-eqz p0, :cond_1b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1a

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected SafetyCenterManager.RefreshRequestType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterStatsdLog"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1a
    return v0

    :cond_1b
    const/4 p0, 0x2

    return p0
.end method

.method private static toSourceStateCollectedProfileType(I)I
    .registers 3

    const/4 v0, 0x1

    if-eqz p0, :cond_20

    const/4 v1, 0x2

    if-eq p0, v0, :cond_1f

    if-eq p0, v1, :cond_1d

    .line 403
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "state collect arg requested for unknown profile type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterStatsdLog"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1d
    const/4 p0, 0x3

    return p0

    :cond_1f
    return v1

    :cond_20
    return v0
.end method

.method private static toSystemEventProfileType(I)I
    .registers 3

    const/4 v0, 0x1

    if-eqz p0, :cond_20

    const/4 v1, 0x2

    if-eq p0, v0, :cond_1f

    if-eq p0, v1, :cond_1d

    .line 416
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "system event arg requested for unknown profile type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterStatsdLog"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1d
    const/4 p0, 0x3

    return p0

    :cond_1f
    return v1

    :cond_20
    return v0
.end method

.method public static toSystemEventResult(Z)I
    .registers 1

    .line 0
    if-eqz p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x3

    return p0
.end method

.method private static toWholeRefreshEventType(I)I
    .registers 3

    if-eqz p0, :cond_1c

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1a

    .line 390
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected SafetyCenterManager.RefreshRequestType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterStatsdLog"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1a
    const/4 p0, 0x3

    return p0

    :cond_1c
    const/4 p0, 0x4

    return p0
.end method

.method public static writeInlineActionSystemEvent(Ljava/lang/String;ILjava/lang/String;Ljava/time/Duration;I)V
    .registers 19

    .line 270
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getAllowStatsdLogging()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 276
    :cond_7
    invoke-static {p0}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->idStringToLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 277
    invoke-static {p1}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toSystemEventProfileType(I)I

    move-result v5

    if-nez p2, :cond_15

    const-wide/16 p0, 0x0

    :goto_13
    move-wide v6, p0

    goto :goto_1a

    .line 278
    :cond_15
    invoke-static/range {p2 .. p2}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->idStringToLong(Ljava/lang/String;)J

    move-result-wide p0

    goto :goto_13

    .line 279
    :goto_1a
    invoke-virtual/range {p3 .. p3}, Ljava/time/Duration;->toMillis()J

    move-result-wide v8

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/16 v1, 0x1d8

    const/4 v2, 0x5

    move/from16 v10, p4

    .line 273
    invoke-static/range {v1 .. v13}, Lcom/android/permission/PermissionStatsLog;->write(IIJIJJIJZ)V

    return-void
.end method

.method public static writeNotificationActionClickedEvent(Ljava/lang/String;ILjava/lang/String;IZ)V
    .registers 5

    if-eqz p4, :cond_4

    const/4 p4, 0x4

    goto :goto_5

    :cond_4
    const/4 p4, 0x5

    .line 333
    :goto_5
    invoke-static {p4, p0, p1, p2, p3}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeNotificationInteractionReportedEvent(ILjava/lang/String;ILjava/lang/String;I)V

    return-void
.end method

.method public static writeNotificationDismissedEvent(Ljava/lang/String;ILjava/lang/String;I)V
    .registers 5

    const/16 v0, 0x10

    .line 311
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeNotificationInteractionReportedEvent(ILjava/lang/String;ILjava/lang/String;I)V

    return-void
.end method

.method private static writeNotificationInteractionReportedEvent(ILjava/lang/String;ILjava/lang/String;I)V
    .registers 22

    .line 343
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getAllowStatsdLogging()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 352
    :cond_7
    invoke-static/range {p4 .. p4}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toInteractionReportedSeverityLevel(I)I

    move-result v7

    .line 353
    invoke-static/range {p1 .. p1}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->idStringToLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 354
    invoke-static/range {p2 .. p2}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toInteractionReportedProfileType(I)I

    move-result v10

    .line 355
    invoke-static/range {p3 .. p3}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->idStringToLong(Ljava/lang/String;)J

    move-result-wide v11

    const-wide/16 v14, 0x0

    const/16 v16, 0x1

    const/16 v1, 0x1d9

    const-wide/16 v2, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v13, 0x0

    move/from16 v4, p0

    .line 346
    invoke-static/range {v1 .. v16}, Lcom/android/permission/PermissionStatsLog;->write(IJIIIIJIJIJI)V

    return-void
.end method

.method public static writeNotificationPostedEvent(Ljava/lang/String;ILjava/lang/String;I)V
    .registers 5

    const/16 v0, 0xf

    .line 294
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeNotificationInteractionReportedEvent(ILjava/lang/String;ILjava/lang/String;I)V

    return-void
.end method

.method public static writeSafetySourceStateCollected(Ljava/lang/String;ILjava/lang/Integer;JJJILandroid/safetycenter/SafetyEvent;Ljava/lang/Integer;ZLjava/lang/Long;)V
    .registers 34

    .line 183
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getAllowStatsdLogging()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    if-eqz p10, :cond_c

    const/4 v0, 0x2

    :goto_a
    move v13, v0

    goto :goto_e

    :cond_c
    const/4 v0, 0x1

    goto :goto_a

    .line 192
    :goto_e
    invoke-static/range {p0 .. p0}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->idStringToLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 193
    invoke-static/range {p1 .. p1}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toSourceStateCollectedProfileType(I)I

    move-result v4

    .line 194
    invoke-static/range {p2 .. p2}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toSafetySourceStateCollectedSeverityLevel(Ljava/lang/Integer;)I

    move-result v5

    .line 200
    invoke-static/range {p10 .. p10}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toSafetySourceStateCollectedCollectionType(Landroid/safetycenter/SafetyEvent;)I

    move-result v14

    const-wide/16 v0, 0x0

    if-eqz p11, :cond_29

    .line 201
    invoke-virtual/range {p11 .. p11}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-long v6, v6

    move-wide v15, v6

    goto :goto_2a

    :cond_29
    move-wide v15, v0

    :goto_2a
    if-eqz p13, :cond_30

    .line 204
    invoke-virtual/range {p13 .. p13}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    :cond_30
    move-wide/from16 v18, v0

    const/16 v1, 0x1d7

    move-wide/from16 v6, p3

    move-wide/from16 v8, p5

    move-wide/from16 v10, p7

    move/from16 v12, p9

    move/from16 v17, p12

    .line 190
    invoke-static/range {v1 .. v19}, Lcom/android/permission/PermissionStatsLog;->write(IJIIJJJIIIJZJ)V

    return-void
.end method

.method public static writeSourceRefreshSystemEvent(ILjava/lang/String;ILjava/time/Duration;IJZ)V
    .registers 22

    .line 220
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getAllowStatsdLogging()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 225
    :cond_7
    invoke-static {p0}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toSourceRefreshEventType(I)I

    move-result v2

    .line 226
    invoke-static {p1}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->idStringToLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 227
    invoke-static/range {p2 .. p2}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toSystemEventProfileType(I)I

    move-result v5

    const-wide/16 v6, 0x0

    .line 229
    invoke-virtual/range {p3 .. p3}, Ljava/time/Duration;->toMillis()J

    move-result-wide v8

    const/16 v1, 0x1d8

    move/from16 v10, p4

    move-wide/from16 v11, p5

    move/from16 v13, p7

    .line 223
    invoke-static/range {v1 .. v13}, Lcom/android/permission/PermissionStatsLog;->write(IIJIJJIJZ)V

    return-void
.end method

.method public static writeWholeRefreshSystemEvent(ILjava/time/Duration;IJZ)V
    .registers 20

    .line 245
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getAllowStatsdLogging()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 250
    :cond_7
    invoke-static {p0}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toWholeRefreshEventType(I)I

    move-result v2

    const-wide/16 v6, 0x0

    .line 254
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v8

    const/16 v1, 0x1d8

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move/from16 v10, p2

    move-wide/from16 v11, p3

    move/from16 v13, p5

    .line 248
    invoke-static/range {v1 .. v13}, Lcom/android/permission/PermissionStatsLog;->write(IIJIJJIJZ)V

    return-void
.end method
