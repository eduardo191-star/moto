.class public Lcom/android/server/RescueParty;
.super Ljava/lang/Object;
.source "RescueParty.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/RescueParty$RescuePartyObserver;,
        Lcom/android/server/RescueParty$RescuePartyMonitorCallback;,
        Lcom/android/server/RescueParty$RescueLevels;
    }
.end annotation


# static fields
.field static final DEFAULT_FACTORY_RESET_THROTTLE_DURATION_MIN:J = 0x5a0L
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final DEFAULT_OBSERVING_DURATION_MS:J
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final DEFAULT_RESCUE_NON_REBOOT_LEVEL_LIMIT:I = 0x2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final DEVICE_CONFIG_RESET_MODE:I = 0x4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final LEVEL_FACTORY_RESET:I = 0x5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final LEVEL_NONE:I = 0x0
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final LEVEL_RESET_SETTINGS_TRUSTED_DEFAULTS:I = 0x3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final LEVEL_RESET_SETTINGS_UNTRUSTED_CHANGES:I = 0x2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final LEVEL_RESET_SETTINGS_UNTRUSTED_DEFAULTS:I = 0x1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final LEVEL_WARM_REBOOT:I = 0x4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final NAME:Ljava/lang/String; = "rescue-party-observer"

.field static final NAMESPACE_CONFIGURATION:Ljava/lang/String; = "configuration"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final NAMESPACE_TO_PACKAGE_MAPPING_FLAG:Ljava/lang/String; = "namespace_to_package_mapping"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final PERSISTENT_MASK:I = 0x9

.field private static final PROP_DEVICE_CONFIG_DISABLE_FLAG:Ljava/lang/String; = "persist.device_config.configuration.disable_rescue_party"

.field private static final PROP_DISABLE_FACTORY_RESET_FLAG:Ljava/lang/String; = "persist.device_config.configuration.disable_rescue_party_factory_reset"

.field private static final PROP_DISABLE_RESCUE:Ljava/lang/String; = "persist.sys.disable_rescue"

.field static final PROP_ENABLE_RESCUE:Ljava/lang/String; = "persist.sys.enable_rescue"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final PROP_THROTTLE_DURATION_MIN_FLAG:Ljava/lang/String; = "persist.device_config.configuration.rescue_party_throttle_duration_min"

.field private static final PROP_VIRTUAL_DEVICE:Ljava/lang/String; = "ro.hardware.virtual_device"

.field static final RESCUE_LEVEL_ALL_DEVICE_CONFIG_RESET:I = 0x2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final RESCUE_LEVEL_FACTORY_RESET:I = 0x7
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final RESCUE_LEVEL_NONE:I = 0x0
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final RESCUE_LEVEL_RESET_SETTINGS_TRUSTED_DEFAULTS:I = 0x6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final RESCUE_LEVEL_RESET_SETTINGS_UNTRUSTED_CHANGES:I = 0x5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final RESCUE_LEVEL_RESET_SETTINGS_UNTRUSTED_DEFAULTS:I = 0x4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final RESCUE_LEVEL_SCOPED_DEVICE_CONFIG_RESET:I = 0x1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final RESCUE_LEVEL_WARM_REBOOT:I = 0x3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final RESCUE_NON_REBOOT_LEVEL_LIMIT:Ljava/lang/String; = "persist.sys.rescue_non_reboot_level_limit"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final TAG:Ljava/lang/String; = "RescueParty"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$rhBaUtrzPdhGJrxdZknogUNclWk(Landroid/content/Context;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/RescueParty;->lambda$executeWarmReboot$0(Landroid/content/Context;ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smexecuteRescueLevel(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/RescueParty;->executeRescueLevel(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetRescueLevel(IZ)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/RescueParty;->getRescueLevel(IZ)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetRescueLevel(IZLandroid/content/pm/VersionedPackage;)I
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/RescueParty;->getRescueLevel(IZLandroid/content/pm/VersionedPackage;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smisDisabled()Z
    .registers 1

    .line 0
    invoke-static {}, Lcom/android/server/RescueParty;->isDisabled()Z

    move-result v0

    return v0
.end method

.method static bridge synthetic -$$Nest$smlogRescueBlackBox()V
    .registers 0

    .line 0
    invoke-static {}, Lcom/android/server/RescueParty;->logRescueBlackBox()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smlogRescueException(ILjava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/RescueParty;->logRescueException(ILjava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smmapRescueLevelToUserImpact(I)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/RescueParty;->mapRescueLevelToUserImpact(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smstartObservingPackages(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/RescueParty;->startObservingPackages(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 133
    sget-object v0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x2

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/RescueParty;->DEFAULT_OBSERVING_DURATION_MS:J

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static executeFactoryReset(Landroid/content/Context;ILjava/lang/String;)V
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "level"    # I
    .param p2, "failedPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 634
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/android/server/RescueParty;->setFactoryResetProperty(Z)V

    .line 635
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 636
    .local v0, "now":J
    invoke-static {v0, v1}, Lcom/android/server/RescueParty;->setLastFactoryResetTimeMs(J)V

    .line 637
    new-instance v2, Lcom/android/server/RescueParty$1;

    invoke-direct {v2, p0, p1, p2}, Lcom/android/server/RescueParty$1;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 648
    .local v2, "runnable":Ljava/lang/Runnable;
    new-instance v3, Ljava/lang/Thread;

    invoke-direct {v3, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 649
    .local v3, "thread":Ljava/lang/Thread;
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 650
    return-void
.end method

.method private static executeRescueLevel(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "failedPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "level"    # I

    .line 472
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Attempting rescue level "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/RescueParty;->levelToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RescueParty"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    :try_start_1a
    invoke-static {p0, p2, p1}, Lcom/android/server/RescueParty;->executeRescueLevelInternal(Landroid/content/Context;ILjava/lang/String;)V

    .line 475
    invoke-static {p2}, Lcom/android/server/EventLogTags;->writeRescueSuccess(I)V

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Finished rescue level "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/RescueParty;->levelToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 477
    .local v0, "successMsg":Ljava/lang/String;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_53

    .line 478
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    goto :goto_53

    .line 481
    .end local v0    # "successMsg":Ljava/lang/String;
    :catchall_51
    move-exception v0

    goto :goto_58

    .line 480
    .restart local v0    # "successMsg":Ljava/lang/String;
    :cond_53
    :goto_53
    const/4 v1, 0x3

    invoke-static {v1, v0}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V
    :try_end_57
    .catchall {:try_start_1a .. :try_end_57} :catchall_51

    .line 483
    .end local v0    # "successMsg":Ljava/lang/String;
    goto :goto_5c

    .line 481
    :goto_58
    nop

    .line 482
    .local v0, "t":Ljava/lang/Throwable;
    invoke-static {p2, p1, v0}, Lcom/android/server/RescueParty;->logRescueException(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 484
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_5c
    return-void
.end method

.method private static executeRescueLevelInternal(Landroid/content/Context;ILjava/lang/String;)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "level"    # I
    .param p2, "failedPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 488
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/crashrecovery/flags/Flags;->recoverabilityDetection()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 489
    invoke-static {p0, p1, p2}, Lcom/android/server/RescueParty;->executeRescueLevelInternalNew(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_d

    .line 491
    :cond_a
    invoke-static {p0, p1, p2}, Lcom/android/server/RescueParty;->executeRescueLevelInternalOld(Landroid/content/Context;ILjava/lang/String;)V

    .line 493
    :goto_d
    return-void
.end method

.method private static executeRescueLevelInternalNew(Landroid/content/Context;ILjava/lang/String;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "level"    # I
    .param p2, "failedPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 572
    nop

    .line 573
    invoke-static {p1}, Lcom/android/server/RescueParty;->levelToString(I)Ljava/lang/String;

    move-result-object v0

    .line 572
    const/16 v1, 0x7a

    invoke-static {v1, p1, v0}, Lcom/android/server/crashrecovery/proto/CrashRecoveryStatsLog;->write(IILjava/lang/String;)V

    .line 574
    packed-switch p1, :pswitch_data_42

    goto :goto_41

    .line 604
    :pswitch_e
    invoke-static {}, Lcom/android/server/RescueParty;->isRebootPropertySet()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 605
    return-void

    .line 607
    :cond_15
    invoke-static {p0, p1, p2}, Lcom/android/server/RescueParty;->executeFactoryReset(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_41

    .line 597
    :pswitch_19
    const/4 v0, 0x4

    invoke-static {p0, v0, p1}, Lcom/android/server/RescueParty;->resetAllSettingsIfNecessary(Landroid/content/Context;II)V

    .line 598
    goto :goto_41

    .line 594
    :pswitch_1e
    const/4 v0, 0x3

    invoke-static {p0, v0, p1}, Lcom/android/server/RescueParty;->resetAllSettingsIfNecessary(Landroid/content/Context;II)V

    .line 595
    goto :goto_41

    .line 591
    :pswitch_23
    const/4 v0, 0x2

    invoke-static {p0, v0, p1}, Lcom/android/server/RescueParty;->resetAllSettingsIfNecessary(Landroid/content/Context;II)V

    .line 592
    goto :goto_41

    .line 588
    :pswitch_28
    invoke-static {p0, p1, p2}, Lcom/android/server/RescueParty;->executeWarmReboot(Landroid/content/Context;ILjava/lang/String;)V

    .line 589
    goto :goto_41

    .line 583
    :pswitch_2c
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/crashrecovery/flags/Flags;->allowRescuePartyFlagResets()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 584
    const/4 v0, 0x0

    invoke-static {p0, v0, p2}, Lcom/android/server/RescueParty;->resetDeviceConfig(Landroid/content/Context;ZLjava/lang/String;)V

    goto :goto_41

    .line 577
    :pswitch_37
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/crashrecovery/flags/Flags;->allowRescuePartyFlagResets()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 578
    const/4 v0, 0x1

    invoke-static {p0, v0, p2}, Lcom/android/server/RescueParty;->resetDeviceConfig(Landroid/content/Context;ZLjava/lang/String;)V

    .line 610
    :cond_41
    :goto_41
    return-void

    :pswitch_data_42
    .packed-switch 0x1
        :pswitch_37
        :pswitch_2c
        :pswitch_28
        :pswitch_23
        :pswitch_1e
        :pswitch_19
        :pswitch_e
    .end packed-switch
.end method

.method private static executeRescueLevelInternalOld(Landroid/content/Context;ILjava/lang/String;)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "level"    # I
    .param p2, "failedPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 501
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/crashrecovery/flags/Flags;->allowRescuePartyFlagResets()Z

    move-result v0

    const/4 v1, 0x3

    if-nez v0, :cond_a

    if-gt p1, v1, :cond_a

    .line 502
    return-void

    .line 505
    :cond_a
    nop

    .line 506
    invoke-static {p1}, Lcom/android/server/RescueParty;->levelToString(I)Ljava/lang/String;

    move-result-object v0

    .line 505
    const/16 v2, 0x7a

    invoke-static {v2, p1, v0}, Lcom/android/server/crashrecovery/proto/CrashRecoveryStatsLog;->write(IILjava/lang/String;)V

    .line 509
    const/4 v0, 0x0

    .line 510
    .local v0, "res":Ljava/lang/Exception;
    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_58

    goto :goto_53

    .line 558
    :pswitch_1a
    invoke-static {}, Lcom/android/server/RescueParty;->isRebootPropertySet()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 559
    return-void

    .line 561
    :cond_21
    invoke-static {p0, p1, p2}, Lcom/android/server/RescueParty;->executeFactoryReset(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_53

    .line 551
    :pswitch_25
    invoke-static {p0, p1, p2}, Lcom/android/server/RescueParty;->executeWarmReboot(Landroid/content/Context;ILjava/lang/String;)V

    .line 552
    goto :goto_53

    .line 539
    :pswitch_29
    const/4 v1, 0x4

    :try_start_2a
    invoke-static {p0, v1, p1}, Lcom/android/server/RescueParty;->resetAllSettingsIfNecessary(Landroid/content/Context;II)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2d} :catch_2e

    .line 543
    goto :goto_30

    .line 541
    :catch_2e
    move-exception v1

    .line 542
    .local v1, "e":Ljava/lang/Exception;
    move-object v0, v1

    .line 545
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_30
    const/4 v1, 0x0

    :try_start_31
    invoke-static {p0, v1, p2}, Lcom/android/server/RescueParty;->resetDeviceConfig(Landroid/content/Context;ZLjava/lang/String;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_34} :catch_35

    .line 548
    goto :goto_53

    .line 546
    :catch_35
    move-exception v1

    .line 547
    .restart local v1    # "e":Ljava/lang/Exception;
    move-object v0, v1

    .line 549
    .end local v1    # "e":Ljava/lang/Exception;
    goto :goto_53

    .line 526
    :pswitch_38
    :try_start_38
    invoke-static {p0, v1, p1}, Lcom/android/server/RescueParty;->resetAllSettingsIfNecessary(Landroid/content/Context;II)V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_3b} :catch_3c

    .line 530
    goto :goto_3e

    .line 528
    :catch_3c
    move-exception v1

    .line 529
    .restart local v1    # "e":Ljava/lang/Exception;
    move-object v0, v1

    .line 532
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_3e
    :try_start_3e
    invoke-static {p0, v2, p2}, Lcom/android/server/RescueParty;->resetDeviceConfig(Landroid/content/Context;ZLjava/lang/String;)V
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_41} :catch_42

    .line 535
    goto :goto_53

    .line 533
    :catch_42
    move-exception v1

    .line 534
    .restart local v1    # "e":Ljava/lang/Exception;
    move-object v0, v1

    .line 536
    .end local v1    # "e":Ljava/lang/Exception;
    goto :goto_53

    .line 513
    :pswitch_45
    const/4 v1, 0x2

    :try_start_46
    invoke-static {p0, v1, p1}, Lcom/android/server/RescueParty;->resetAllSettingsIfNecessary(Landroid/content/Context;II)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_49} :catch_4a

    .line 517
    goto :goto_4c

    .line 515
    :catch_4a
    move-exception v1

    .line 516
    .restart local v1    # "e":Ljava/lang/Exception;
    move-object v0, v1

    .line 519
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_4c
    :try_start_4c
    invoke-static {p0, v2, p2}, Lcom/android/server/RescueParty;->resetDeviceConfig(Landroid/content/Context;ZLjava/lang/String;)V
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_4f} :catch_50

    .line 522
    goto :goto_53

    .line 520
    :catch_50
    move-exception v1

    .line 521
    .restart local v1    # "e":Ljava/lang/Exception;
    move-object v0, v1

    .line 523
    .end local v1    # "e":Ljava/lang/Exception;
    nop

    .line 565
    :goto_53
    if-nez v0, :cond_56

    .line 568
    return-void

    .line 566
    :cond_56
    throw v0

    nop

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_45
        :pswitch_38
        :pswitch_29
        :pswitch_25
        :pswitch_1a
    .end packed-switch
.end method

.method private static executeWarmReboot(Landroid/content/Context;ILjava/lang/String;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "level"    # I
    .param p2, "failedPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 616
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/android/server/RescueParty;->setRebootProperty(Z)V

    .line 617
    new-instance v0, Lcom/android/server/RescueParty$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/RescueParty$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 628
    .local v0, "runnable":Ljava/lang/Runnable;
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 629
    .local v1, "thread":Ljava/lang/Thread;
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 630
    return-void
.end method

.method private static getAllUserIds()[I
    .registers 8

    .line 1011
    sget-object v0, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    .line 1012
    .local v0, "systemUserId":I
    filled-new-array {v0}, [I

    move-result-object v1

    .line 1014
    .local v1, "userIds":[I
    :try_start_a
    invoke-static {}, Landroid/os/Environment;->getDataSystemDeDirectory()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Landroid/os/FileUtils;->listFilesOrEmpty(Ljava/io/File;)[Ljava/io/File;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_14
    if-ge v4, v3, :cond_30

    aget-object v5, v2, v4
    :try_end_18
    .catchall {:try_start_a .. :try_end_18} :catchall_28

    .line 1016
    .local v5, "file":Ljava/io/File;
    :try_start_18
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 1017
    .local v6, "userId":I
    if-eq v6, v0, :cond_2c

    .line 1018
    invoke-static {v1, v6}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v7
    :try_end_26
    .catch Ljava/lang/NumberFormatException; {:try_start_18 .. :try_end_26} :catch_2a
    .catchall {:try_start_18 .. :try_end_26} :catchall_28

    move-object v1, v7

    goto :goto_2c

    .line 1023
    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "userId":I
    :catchall_28
    move-exception v2

    goto :goto_31

    .line 1020
    .restart local v5    # "file":Ljava/io/File;
    :catch_2a
    move-exception v6

    goto :goto_2d

    .line 1021
    :cond_2c
    :goto_2c
    nop

    .line 1014
    .end local v5    # "file":Ljava/io/File;
    :goto_2d
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 1025
    :cond_30
    goto :goto_39

    .line 1023
    :goto_31
    nop

    .line 1024
    .local v2, "t":Ljava/lang/Throwable;
    const-string v3, "RescueParty"

    const-string v4, "Trouble discovering users"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1026
    .end local v2    # "t":Ljava/lang/Throwable;
    :goto_39
    return-object v1
.end method

.method private static getCompleteMessage(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 3
    .param p0, "t"    # Ljava/lang/Throwable;

    .line 654
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 655
    .local v0, "builder":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 656
    :goto_c
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    move-object p0, v1

    if-eqz v1, :cond_20

    .line 657
    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_c

    .line 659
    :cond_20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method static getElapsedRealtime()J
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 336
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method protected static getLastFactoryResetTimeMs()J
    .registers 3

    .line 219
    invoke-static {}, Landroid/sysprop/CrashRecoveryProperties;->lastFactoryResetTimeMs()Ljava/util/Optional;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method private static getMaxRescueLevel(Z)I
    .registers 4
    .param p0, "mayPerformReboot"    # Z

    .line 389
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/crashrecovery/flags/Flags;->recoverabilityDetection()Z

    move-result v0

    const/4 v1, 0x0

    const-string/jumbo v2, "persist.device_config.configuration.disable_rescue_party_factory_reset"

    if-eqz v0, :cond_20

    .line 390
    nop

    nop

    if-eqz p0, :cond_17

    .line 391
    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    .line 395
    :cond_15
    const/4 v0, 0x7

    return v0

    .line 392
    :cond_17
    :goto_17
    const-string/jumbo v0, "persist.sys.rescue_non_reboot_level_limit"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    .line 397
    :cond_20
    nop

    nop

    if-eqz p0, :cond_2d

    .line 398
    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_2d

    .line 401
    :cond_2b
    const/4 v0, 0x5

    return v0

    .line 399
    :cond_2d
    :goto_2d
    const/4 v0, 0x3

    return v0
.end method

.method protected static getMaxRescueLevelAttempted()I
    .registers 2

    .line 223
    invoke-static {}, Landroid/sysprop/CrashRecoveryProperties;->maxRescueLevelAttempted()Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method private static getPresetNamespacesForPackages(Ljava/util/List;)Ljava/util/Set;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 306
    .local p0, "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 308
    .local v0, "resultSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :try_start_5
    const-string v1, "configuration"

    const-string/jumbo v2, "namespace_to_package_mapping"

    const-string v3, ""

    invoke-static {v1, v2, v3}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 310
    .local v1, "flagVal":Ljava/lang/String;
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 311
    .local v2, "mappingEntries":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_17
    array-length v4, v2

    if-ge v3, v4, :cond_5f

    .line 312
    aget-object v4, v2, v3

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 313
    goto :goto_43

    .line 315
    :cond_23
    aget-object v4, v2, v3

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 316
    .local v4, "splittedEntry":[Ljava/lang/String;
    array-length v5, v4

    const/4 v6, 0x2

    if-ne v5, v6, :cond_46

    .line 319
    const/4 v5, 0x0

    aget-object v5, v4, v5

    .line 320
    .local v5, "namespace":Ljava/lang/String;
    const/4 v6, 0x1

    aget-object v6, v4, v6

    .line 322
    .local v6, "packageName":Ljava/lang/String;
    invoke-interface {p0, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_43

    .line 323
    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_43

    .line 330
    .end local v1    # "flagVal":Ljava/lang/String;
    .end local v2    # "mappingEntries":[Ljava/lang/String;
    .end local v3    # "i":I
    .end local v4    # "splittedEntry":[Ljava/lang/String;
    .end local v5    # "namespace":Ljava/lang/String;
    .end local v6    # "packageName":Ljava/lang/String;
    :catchall_3f
    move-exception v1

    goto :goto_6d

    .line 326
    :catch_41
    move-exception v1

    goto :goto_61

    .line 311
    .restart local v1    # "flagVal":Ljava/lang/String;
    .restart local v2    # "mappingEntries":[Ljava/lang/String;
    .restart local v3    # "i":I
    :cond_43
    :goto_43
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 317
    .restart local v4    # "splittedEntry":[Ljava/lang/String;
    :cond_46
    new-instance v5, Ljava/lang/RuntimeException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid mapping entry: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v2, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v0    # "resultSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p0    # "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    throw v5
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5f} :catch_41
    .catchall {:try_start_5 .. :try_end_5f} :catchall_3f

    .line 311
    .end local v4    # "splittedEntry":[Ljava/lang/String;
    .restart local v0    # "resultSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p0    # "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_5f
    nop

    .line 330
    .end local v1    # "flagVal":Ljava/lang/String;
    .end local v2    # "mappingEntries":[Ljava/lang/String;
    .end local v3    # "i":I
    return-object v0

    .line 326
    :goto_61
    nop

    .line 327
    .local v1, "e":Ljava/lang/Exception;
    :try_start_62
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 328
    const-string v2, "RescueParty"

    const-string v3, "Failed to read preset package to namespaces mapping."

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6c
    .catchall {:try_start_62 .. :try_end_6c} :catchall_3f

    .line 330
    nop

    .end local v1    # "e":Ljava/lang/Exception;
    :goto_6d
    return-object v0
.end method

.method private static getRescueLevel(IZ)I
    .registers 4
    .param p0, "mitigationCount"    # I
    .param p1, "mayPerformReboot"    # Z

    .line 414
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    .line 415
    return v0

    .line 416
    :cond_4
    const/4 v0, 0x2

    if-ne p0, v0, :cond_8

    .line 417
    return v0

    .line 418
    :cond_8
    const/4 v0, 0x3

    if-ne p0, v0, :cond_c

    .line 419
    return v0

    .line 420
    :cond_c
    const/4 v0, 0x4

    if-ne p0, v0, :cond_18

    .line 421
    invoke-static {p1}, Lcom/android/server/RescueParty;->getMaxRescueLevel(Z)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    .line 422
    :cond_18
    const/4 v0, 0x5

    if-lt p0, v0, :cond_24

    .line 423
    invoke-static {p1}, Lcom/android/server/RescueParty;->getMaxRescueLevel(Z)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    .line 425
    :cond_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Expected positive mitigation count, was "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RescueParty"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    const/4 v0, 0x0

    return v0
.end method

.method private static getRescueLevel(IZLandroid/content/pm/VersionedPackage;)I
    .registers 5
    .param p0, "mitigationCount"    # I
    .param p1, "mayPerformReboot"    # Z
    .param p2, "failedPackage"    # Landroid/content/pm/VersionedPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 445
    if-nez p2, :cond_6

    if-lez p0, :cond_6

    .line 446
    add-int/lit8 p0, p0, 0x1

    .line 448
    :cond_6
    const/4 v0, 0x1

    if-ne p0, v0, :cond_a

    .line 449
    return v0

    .line 450
    :cond_a
    const/4 v0, 0x2

    if-ne p0, v0, :cond_e

    .line 451
    return v0

    .line 452
    :cond_e
    const/4 v0, 0x3

    if-ne p0, v0, :cond_1a

    .line 453
    invoke-static {p1}, Lcom/android/server/RescueParty;->getMaxRescueLevel(Z)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    .line 454
    :cond_1a
    const/4 v0, 0x4

    if-ne p0, v0, :cond_26

    .line 455
    invoke-static {p1}, Lcom/android/server/RescueParty;->getMaxRescueLevel(Z)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    .line 457
    :cond_26
    const/4 v0, 0x5

    if-ne p0, v0, :cond_32

    .line 458
    invoke-static {p1}, Lcom/android/server/RescueParty;->getMaxRescueLevel(Z)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    .line 460
    :cond_32
    const/4 v0, 0x6

    if-ne p0, v0, :cond_3e

    .line 461
    invoke-static {p1}, Lcom/android/server/RescueParty;->getMaxRescueLevel(Z)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    .line 463
    :cond_3e
    const/4 v0, 0x7

    if-lt p0, v0, :cond_4a

    .line 464
    invoke-static {p1}, Lcom/android/server/RescueParty;->getMaxRescueLevel(Z)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    .line 466
    :cond_4a
    const/4 v0, 0x0

    return v0
.end method

.method private static handleNativeRescuePartyResets()V
    .registers 4

    .line 375
    invoke-static {}, Lcom/android/server/am/SettingsToPropertiesMapper;->isNativeFlagsResetPerformed()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 376
    invoke-static {}, Lcom/android/server/am/SettingsToPropertiesMapper;->getResetNativeCategories()[Ljava/lang/String;

    move-result-object v0

    .line 377
    .local v0, "resetNativeCategories":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b
    array-length v2, v0

    if-ge v1, v2, :cond_22

    .line 379
    const-string v2, "configuration"

    aget-object v3, v0, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 380
    goto :goto_1f

    .line 382
    :cond_19
    const/4 v2, 0x4

    aget-object v3, v0, v1

    invoke-static {v2, v3}, Landroid/provider/DeviceConfig;->resetToDefaults(ILjava/lang/String;)V

    .line 377
    :goto_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 386
    .end local v0    # "resetNativeCategories":[Ljava/lang/String;
    .end local v1    # "i":I
    :cond_22
    return-void
.end method

.method private static isDisabled()Z
    .registers 5

    .line 167
    const-string/jumbo v0, "persist.sys.enable_rescue"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 168
    return v1

    .line 173
    :cond_b
    const-string/jumbo v0, "persist.device_config.configuration.disable_rescue_party"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x1

    const-string v3, "RescueParty"

    if-eqz v0, :cond_1d

    .line 174
    const-string v0, "Disabled because of DeviceConfig flag"

    invoke-static {v3, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    return v2

    .line 179
    :cond_1d
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v4, "eng"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 180
    const-string v0, "Disabled because of eng build"

    invoke-static {v3, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    return v2

    .line 187
    :cond_2d
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string/jumbo v4, "userdebug"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-static {}, Lcom/android/server/RescueParty;->isUsbActive()Z

    move-result v0

    if-eqz v0, :cond_44

    .line 188
    const-string v0, "Disabled because of active USB connection"

    invoke-static {v3, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    return v2

    .line 193
    :cond_44
    const-string/jumbo v0, "persist.sys.disable_rescue"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 194
    const-string v0, "Disabled because of manual property"

    invoke-static {v3, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    return v2

    .line 198
    :cond_53
    return v1
.end method

.method static isFactoryResetPropertySet()Z
    .registers 2

    .line 211
    invoke-static {}, Landroid/sysprop/CrashRecoveryProperties;->attemptingFactoryReset()Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method static isRebootPropertySet()Z
    .registers 2

    .line 215
    invoke-static {}, Landroid/sysprop/CrashRecoveryProperties;->attemptingReboot()Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static isRecoveryTriggeredReboot()Z
    .registers 1

    .line 207
    invoke-static {}, Lcom/android/server/RescueParty;->isFactoryResetPropertySet()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Lcom/android/server/RescueParty;->isRebootPropertySet()Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method private static isUsbActive()Z
    .registers 5

    .line 1034
    const-string/jumbo v0, "ro.hardware.virtual_device"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v2, "RescueParty"

    if-eqz v0, :cond_13

    .line 1035
    const-string v0, "Assuming virtual device is connected over USB"

    invoke-static {v2, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1036
    const/4 v0, 0x1

    return v0

    .line 1039
    :cond_13
    :try_start_13
    new-instance v0, Ljava/io/File;

    const-string v3, "/sys/class/android_usb/android0/state"

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v3, ""

    .line 1040
    const/16 v4, 0x80

    invoke-static {v0, v4, v3}, Landroid/os/FileUtils;->readTextFile(Ljava/io/File;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1041
    .local v0, "state":Ljava/lang/String;
    const-string v3, "CONFIGURED"

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_2c
    .catchall {:try_start_13 .. :try_end_2c} :catchall_2d

    return v1

    .line 1042
    .end local v0    # "state":Ljava/lang/String;
    :catchall_2d
    move-exception v0

    .line 1043
    .local v0, "t":Ljava/lang/Throwable;
    const-string v3, "Failed to determine if device was on USB"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1044
    return v1
.end method

.method private static synthetic lambda$executeWarmReboot$0(Landroid/content/Context;ILjava/lang/String;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "level"    # I
    .param p2, "failedPackage"    # Ljava/lang/String;

    .line 618
    invoke-static {}, Lcom/android/server/RescueParty;->logRescueBlackBox()V

    .line 620
    :try_start_3
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 621
    .local v0, "pm":Landroid/os/PowerManager;
    if-eqz v0, :cond_15

    .line 622
    const-string v1, "RescueParty"

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_13

    goto :goto_15

    .line 624
    .end local v0    # "pm":Landroid/os/PowerManager;
    :catchall_13
    move-exception v0

    goto :goto_16

    .line 626
    :cond_15
    :goto_15
    goto :goto_1a

    .line 624
    :goto_16
    nop

    .line 625
    .local v0, "t":Ljava/lang/Throwable;
    invoke-static {p1, p2, v0}, Lcom/android/server/RescueParty;->logRescueException(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 627
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_1a
    return-void
.end method

.method private static levelToString(I)Ljava/lang/String;
    .registers 8
    .param p0, "level"    # I

    .line 1049
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/crashrecovery/flags/Flags;->recoverabilityDetection()Z

    move-result v0

    const-string v1, "NONE"

    const-string v2, "WARM_REBOOT"

    const-string v3, "RESET_SETTINGS_UNTRUSTED_DEFAULTS"

    const-string v4, "RESET_SETTINGS_UNTRUSTED_CHANGES"

    const-string v5, "RESET_SETTINGS_TRUSTED_DEFAULTS"

    const-string v6, "FACTORY_RESET"

    if-eqz v0, :cond_26

    .line 1050
    packed-switch p0, :pswitch_data_34

    .line 1068
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1066
    :pswitch_1a
    return-object v6

    .line 1064
    :pswitch_1b
    return-object v5

    .line 1062
    :pswitch_1c
    return-object v4

    .line 1060
    :pswitch_1d
    return-object v3

    .line 1058
    :pswitch_1e
    return-object v2

    .line 1056
    :pswitch_1f
    const-string v0, "ALL_DEVICE_CONFIG_RESET"

    return-object v0

    .line 1054
    :pswitch_22
    const-string v0, "SCOPED_DEVICE_CONFIG_RESET"

    return-object v0

    .line 1052
    :pswitch_25
    return-object v1

    .line 1071
    :cond_26
    packed-switch p0, :pswitch_data_48

    .line 1085
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1083
    :pswitch_2e
    return-object v6

    .line 1081
    :pswitch_2f
    return-object v2

    .line 1079
    :pswitch_30
    return-object v5

    .line 1077
    :pswitch_31
    return-object v4

    .line 1075
    :pswitch_32
    return-object v3

    .line 1073
    :pswitch_33
    return-object v1

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
    .end packed-switch

    :pswitch_data_48
    .packed-switch 0x0
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
    .end packed-switch
.end method

.method private static logRescueBlackBox()V
    .registers 5

    .line 664
    const-string/jumbo v0, "logRescueBlackBox"

    const-string v1, "RescueParty"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    const-string/jumbo v0, "rescuelog"

    invoke-static {v0}, Landroid/os/SystemService;->start(Ljava/lang/String;)V

    .line 666
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_f
    const/4 v3, 0x5

    if-ge v2, v3, :cond_29

    .line 668
    const-wide/16 v3, 0x7d0

    :try_start_14
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_17
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_17} :catch_18

    .line 671
    goto :goto_1f

    .line 669
    :catch_18
    move-exception v3

    .line 670
    .local v3, "e":Ljava/lang/InterruptedException;
    const-string/jumbo v4, "logRescueBlackBox sleep exception"

    invoke-static {v1, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    .end local v3    # "e":Ljava/lang/InterruptedException;
    :goto_1f
    invoke-static {v0}, Landroid/os/SystemService;->isStopped(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 673
    goto :goto_29

    .line 666
    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 676
    .end local v2    # "i":I
    :cond_29
    :goto_29
    const-string/jumbo v0, "logRescueBlackBox done"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    return-void
.end method

.method private static logRescueException(ILjava/lang/String;Ljava/lang/Throwable;)V
    .registers 7
    .param p0, "level"    # I
    .param p1, "failedPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "t"    # Ljava/lang/Throwable;

    .line 682
    invoke-static {p2}, Lcom/android/server/RescueParty;->getCompleteMessage(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 683
    .local v0, "msg":Ljava/lang/String;
    invoke-static {p0, v0}, Lcom/android/server/EventLogTags;->writeRescueFailure(ILjava/lang/String;)V

    .line 684
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed rescue level "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/android/server/RescueParty;->levelToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 685
    .local v1, "failureMsg":Ljava/lang/String;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_36

    .line 686
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " for package "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 688
    :cond_36
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-static {v3, v2}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    .line 689
    return-void
.end method

.method private static mapRescueLevelToUserImpact(I)I
    .registers 6
    .param p0, "rescueLevel"    # I

    .line 692
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/crashrecovery/flags/Flags;->recoverabilityDetection()Z

    move-result v0

    const/16 v1, 0xa

    const/16 v2, 0x32

    const/16 v3, 0x64

    const/4 v4, 0x0

    if-eqz v0, :cond_20

    .line 693
    packed-switch p0, :pswitch_data_28

    .line 709
    return v4

    .line 707
    :pswitch_11
    return v3

    .line 705
    :pswitch_12
    const/16 v0, 0x50

    return v0

    .line 703
    :pswitch_15
    const/16 v0, 0x4b

    return v0

    .line 701
    :pswitch_18
    const/16 v0, 0x47

    return v0

    .line 699
    :pswitch_1b
    return v2

    .line 697
    :pswitch_1c
    const/16 v0, 0x28

    return v0

    .line 695
    :pswitch_1f
    return v1

    .line 712
    :cond_20
    packed-switch p0, :pswitch_data_3a

    .line 722
    return v4

    .line 720
    :pswitch_24
    return v3

    .line 718
    :pswitch_25
    return v2

    .line 715
    :pswitch_26
    return v1

    nop

    :pswitch_data_28
    .packed-switch 0x1
        :pswitch_1f
        :pswitch_1c
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_3a
    .packed-switch 0x1
        :pswitch_26
        :pswitch_26
        :pswitch_25
        :pswitch_25
        :pswitch_24
    .end packed-switch
.end method

.method public static onSettingsProviderPublished(Landroid/content/Context;)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .line 246
    invoke-static {}, Lcom/android/server/RescueParty;->handleNativeRescuePartyResets()V

    .line 247
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 248
    .local v0, "contentResolver":Landroid/content/ContentResolver;
    nop

    .line 250
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lcom/android/server/RescueParty$RescuePartyMonitorCallback;

    invoke-direct {v2, p0}, Lcom/android/server/RescueParty$RescuePartyMonitorCallback;-><init>(Landroid/content/Context;)V

    .line 248
    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->setMonitorCallback(Landroid/content/ContentResolver;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$MonitorCallback;)V

    .line 252
    return-void
.end method

.method private static performScopedReset(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "failedPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 789
    invoke-static {p0}, Lcom/android/server/RescueParty$RescuePartyObserver;->getInstance(Landroid/content/Context;)Lcom/android/server/RescueParty$RescuePartyObserver;

    move-result-object v0

    .line 790
    .local v0, "rescuePartyObserver":Lcom/android/server/RescueParty$RescuePartyObserver;
    invoke-static {v0, p1}, Lcom/android/server/RescueParty$RescuePartyObserver;->-$$Nest$mgetAffectedNamespaceSet(Lcom/android/server/RescueParty$RescuePartyObserver;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 794
    .local v1, "affectedNamespaces":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz v1, :cond_4e

    .line 795
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Performing scoped reset for package: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", affected namespaces: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 798
    invoke-interface {v1}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 795
    const-string v3, "RescueParty"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 800
    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_34
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 801
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 803
    .local v3, "namespace":Ljava/lang/String;
    const-string v4, "configuration"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_49

    .line 804
    goto :goto_34

    .line 806
    :cond_49
    const/4 v4, 0x4

    invoke-static {v4, v3}, Landroid/provider/DeviceConfig;->resetToDefaults(ILjava/lang/String;)V

    .line 807
    .end local v3    # "namespace":Ljava/lang/String;
    goto :goto_34

    .line 809
    .end local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_4e
    return-void
.end method

.method public static registerHealthObserver(Landroid/content/Context;)V
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 161
    invoke-static {p0}, Lcom/android/server/PackageWatchdog;->getInstance(Landroid/content/Context;)Lcom/android/server/PackageWatchdog;

    move-result-object v0

    .line 162
    invoke-static {p0}, Lcom/android/server/RescueParty$RescuePartyObserver;->getInstance(Landroid/content/Context;)Lcom/android/server/RescueParty$RescuePartyObserver;

    move-result-object v1

    .line 161
    invoke-virtual {v0, v1}, Lcom/android/server/PackageWatchdog;->registerHealthObserver(Lcom/android/server/PackageWatchdog$PackageHealthObserver;)V

    .line 163
    return-void
.end method

.method private static resetAllAffectedNamespaces(Landroid/content/Context;)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;

    .line 771
    invoke-static {p0}, Lcom/android/server/RescueParty$RescuePartyObserver;->getInstance(Landroid/content/Context;)Lcom/android/server/RescueParty$RescuePartyObserver;

    move-result-object v0

    .line 772
    .local v0, "rescuePartyObserver":Lcom/android/server/RescueParty$RescuePartyObserver;
    invoke-static {v0}, Lcom/android/server/RescueParty$RescuePartyObserver;->-$$Nest$mgetAllAffectedNamespaceSet(Lcom/android/server/RescueParty$RescuePartyObserver;)Ljava/util/Set;

    move-result-object v1

    .line 774
    .local v1, "allAffectedNamespaces":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Performing reset for all affected namespaces: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 776
    invoke-interface {v1}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 774
    const-string v3, "RescueParty"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 778
    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_2a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_44

    .line 779
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 781
    .local v3, "namespace":Ljava/lang/String;
    const-string v4, "configuration"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3f

    .line 782
    goto :goto_2a

    .line 784
    :cond_3f
    const/4 v4, 0x4

    invoke-static {v4, v3}, Landroid/provider/DeviceConfig;->resetToDefaults(ILjava/lang/String;)V

    .line 785
    .end local v3    # "namespace":Ljava/lang/String;
    goto :goto_2a

    .line 786
    :cond_44
    return-void
.end method

.method private static resetAllSettingsIfNecessary(Landroid/content/Context;II)V
    .registers 14
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "mode"    # I
    .param p2, "level"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 730
    invoke-static {}, Lcom/android/server/RescueParty;->getMaxRescueLevelAttempted()I

    move-result v0

    if-lt v0, p2, :cond_7

    .line 731
    return-void

    .line 733
    :cond_7
    invoke-static {p2}, Lcom/android/server/RescueParty;->setMaxRescueLevelAttempted(I)V

    .line 736
    const/4 v0, 0x0

    .line 737
    .local v0, "res":Ljava/lang/Exception;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 739
    .local v1, "resolver":Landroid/content/ContentResolver;
    const/4 v2, 0x0

    :try_start_10
    sget-object v3, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    .line 740
    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    .line 739
    invoke-static {v1, v2, p1, v3}, Landroid/provider/Settings$Global;->resetToDefaultsAsUser(Landroid/content/ContentResolver;Ljava/lang/String;II)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_19} :catch_1a

    .line 743
    goto :goto_23

    .line 741
    :catch_1a
    move-exception v3

    .line 742
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/RuntimeException;

    const-string v5, "Failed to reset global settings"

    invoke-direct {v4, v5, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v4

    .line 744
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_23
    invoke-static {}, Lcom/android/server/RescueParty;->getAllUserIds()[I

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_29
    if-ge v5, v4, :cond_4c

    aget v6, v3, v5

    .line 746
    .local v6, "userId":I
    :try_start_2d
    invoke-static {v1, v2, p1, v6}, Landroid/provider/Settings$Secure;->resetToDefaultsAsUser(Landroid/content/ContentResolver;Ljava/lang/String;II)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_30} :catch_31

    .line 749
    goto :goto_49

    .line 747
    :catch_31
    move-exception v7

    .line 748
    .local v7, "e":Ljava/lang/Exception;
    new-instance v8, Ljava/lang/RuntimeException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Failed to reset secure settings for "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9, v7}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v8

    .line 744
    .end local v6    # "userId":I
    .end local v7    # "e":Ljava/lang/Exception;
    :goto_49
    add-int/lit8 v5, v5, 0x1

    goto :goto_29

    .line 751
    :cond_4c
    if-nez v0, :cond_4f

    .line 754
    return-void

    .line 752
    :cond_4f
    throw v0
.end method

.method private static resetDeviceConfig(Landroid/content/Context;ZLjava/lang/String;)V
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "isScoped"    # Z
    .param p2, "failedPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 758
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 760
    .local v0, "resolver":Landroid/content/ContentResolver;
    if-eqz p1, :cond_8

    if-nez p2, :cond_9

    :cond_8
    goto :goto_f

    .line 763
    :cond_9
    :try_start_9
    invoke-static {p0, p2}, Lcom/android/server/RescueParty;->performScopedReset(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_12

    .line 765
    :catch_d
    move-exception v1

    goto :goto_14

    .line 761
    :goto_f
    invoke-static {p0}, Lcom/android/server/RescueParty;->resetAllAffectedNamespaces(Landroid/content/Context;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_12} :catch_d

    .line 767
    :goto_12
    nop

    .line 768
    return-void

    .line 765
    :goto_14
    nop

    .line 766
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Failed to reset config settings"

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public static resetDeviceConfigForPackages(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 261
    .local p0, "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez p0, :cond_3

    .line 262
    return-void

    .line 264
    :cond_3
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 265
    .local v0, "namespacesToReset":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 266
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    invoke-static {}, Lcom/android/server/RescueParty$RescuePartyObserver;->getInstanceIfCreated()Lcom/android/server/RescueParty$RescuePartyObserver;

    move-result-object v2

    .line 268
    .local v2, "rescuePartyObserver":Lcom/android/server/RescueParty$RescuePartyObserver;
    nop

    nop

    if-eqz v2, :cond_2b

    .line 269
    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 270
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 271
    .local v3, "packageName":Ljava/lang/String;
    nop

    .line 272
    invoke-static {v2, v3}, Lcom/android/server/RescueParty$RescuePartyObserver;->-$$Nest$mgetAffectedNamespaceSet(Lcom/android/server/RescueParty$RescuePartyObserver;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v4

    .line 273
    .local v4, "runtimeAffectedNamespaces":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz v4, :cond_2a

    .line 274
    invoke-interface {v0, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 276
    .end local v3    # "packageName":Ljava/lang/String;
    .end local v4    # "runtimeAffectedNamespaces":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_2a
    goto :goto_14

    .line 279
    :cond_2b
    invoke-static {p0}, Lcom/android/server/RescueParty;->getPresetNamespacesForPackages(Ljava/util/List;)Ljava/util/Set;

    move-result-object v3

    .line 281
    .local v3, "presetAffectedNamespaces":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz v3, :cond_34

    .line 282
    invoke-interface {v0, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 287
    :cond_34
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 288
    .local v4, "namespaceIt":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_38
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8e

    .line 289
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 290
    .local v5, "namespaceToReset":Ljava/lang/String;
    new-instance v6, Landroid/provider/DeviceConfig$Properties$Builder;

    invoke-direct {v6, v5}, Landroid/provider/DeviceConfig$Properties$Builder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/provider/DeviceConfig$Properties$Builder;->build()Landroid/provider/DeviceConfig$Properties;

    move-result-object v6

    .line 292
    .local v6, "properties":Landroid/provider/DeviceConfig$Properties;
    :try_start_4d
    invoke-static {v6}, Landroid/provider/DeviceConfig;->setProperties(Landroid/provider/DeviceConfig$Properties;)Z

    move-result v7

    if-nez v7, :cond_70

    .line 293
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Failed to clear properties under "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ". Running `device_config get_sync_disabled_for_tests` will confirm if config-bulk-update is enabled."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x6

    invoke-static {v8, v7}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V
    :try_end_6d
    .catch Landroid/provider/DeviceConfig$BadConfigException; {:try_start_4d .. :try_end_6d} :catch_6e

    goto :goto_70

    .line 298
    :catch_6e
    move-exception v7

    goto :goto_71

    .line 301
    :cond_70
    :goto_70
    goto :goto_8d

    .line 298
    :goto_71
    nop

    .line 299
    .local v7, "exception":Landroid/provider/DeviceConfig$BadConfigException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "namespace "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " is already banned, skip reset."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x5

    invoke-static {v9, v8}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    .line 302
    .end local v5    # "namespaceToReset":Ljava/lang/String;
    .end local v6    # "properties":Landroid/provider/DeviceConfig$Properties;
    .end local v7    # "exception":Landroid/provider/DeviceConfig$BadConfigException;
    :goto_8d
    goto :goto_38

    .line 303
    :cond_8e
    return-void
.end method

.method protected static setFactoryResetProperty(Z)V
    .registers 2
    .param p0, "value"    # Z

    .line 227
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/sysprop/CrashRecoveryProperties;->attemptingFactoryReset(Ljava/lang/Boolean;)V

    .line 228
    return-void
.end method

.method protected static setLastFactoryResetTimeMs(J)V
    .registers 3
    .param p0, "value"    # J

    .line 234
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Landroid/sysprop/CrashRecoveryProperties;->lastFactoryResetTimeMs(Ljava/lang/Long;)V

    .line 235
    return-void
.end method

.method protected static setMaxRescueLevelAttempted(I)V
    .registers 2
    .param p0, "level"    # I

    .line 238
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/sysprop/CrashRecoveryProperties;->maxRescueLevelAttempted(Ljava/lang/Integer;)V

    .line 239
    return-void
.end method

.method protected static setRebootProperty(Z)V
    .registers 2
    .param p0, "value"    # Z

    .line 230
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/sysprop/CrashRecoveryProperties;->attemptingReboot(Ljava/lang/Boolean;)V

    .line 231
    return-void
.end method

.method private static startObservingPackages(Landroid/content/Context;Ljava/lang/String;)V
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "updatedNamespace"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 359
    invoke-static {p0}, Lcom/android/server/RescueParty$RescuePartyObserver;->getInstance(Landroid/content/Context;)Lcom/android/server/RescueParty$RescuePartyObserver;

    move-result-object v0

    .line 360
    .local v0, "rescuePartyObserver":Lcom/android/server/RescueParty$RescuePartyObserver;
    invoke-static {v0, p1}, Lcom/android/server/RescueParty$RescuePartyObserver;->-$$Nest$mgetCallingPackagesSet(Lcom/android/server/RescueParty$RescuePartyObserver;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 361
    .local v1, "callingPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez v1, :cond_b

    .line 362
    return-void

    .line 364
    :cond_b
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 365
    .local v2, "callingPackageList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 366
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Starting to observe: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", updated namespace: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "RescueParty"

    invoke-static {v4, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    invoke-static {p0}, Lcom/android/server/PackageWatchdog;->getInstance(Landroid/content/Context;)Lcom/android/server/PackageWatchdog;

    move-result-object v3

    sget-wide v4, Lcom/android/server/RescueParty;->DEFAULT_OBSERVING_DURATION_MS:J

    invoke-virtual {v3, v0, v2, v4, v5}, Lcom/android/server/PackageWatchdog;->startObservingHealth(Lcom/android/server/PackageWatchdog$PackageHealthObserver;Ljava/util/List;J)V

    .line 372
    return-void
.end method
