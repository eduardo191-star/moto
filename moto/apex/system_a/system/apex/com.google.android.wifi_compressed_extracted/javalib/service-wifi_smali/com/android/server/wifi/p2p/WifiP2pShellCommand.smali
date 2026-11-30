.class public Lcom/android/server/wifi/p2p/WifiP2pShellCommand;
.super Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;
.source "WifiP2pShellCommand.java"


# static fields
.field private static sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;


# direct methods
.method public static synthetic $r8$lambda$dDMkY_eISJj2Ce_Vq-INFV21nIw(Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;Ljava/lang/Integer;)V
    .registers 4

    .line 254
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_16

    const/4 v0, 0x2

    if-eq p2, v0, :cond_10

    .line 262
    const-string p2, "UNKNOWN"

    invoke-virtual {p0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1b

    .line 256
    :cond_10
    const-string p2, "STARTED"

    invoke-virtual {p0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1b

    .line 259
    :cond_16
    const-string p2, "STOPPED"

    invoke-virtual {p0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 265
    :goto_1b
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwifiP2pDeviceStatusToStr(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->wifiP2pDeviceStatusToStr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 55
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mContext:Landroid/content/Context;

    .line 57
    const-class v0, Landroid/net/wifi/p2p/WifiP2pManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/p2p/WifiP2pManager;

    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    return-void
.end method

.method private buildWifiP2pConfig(Ljava/io/PrintWriter;)Landroid/net/wifi/p2p/WifiP2pConfig;
    .registers 8

    .line 467
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 470
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    :goto_a
    if-eqz v1, :cond_6f

    .line 472
    const-string v4, "-i"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_32

    .line 474
    :try_start_15
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_1d
    .catch Ljava/lang/NumberFormatException; {:try_start_15 .. :try_end_1d} :catch_2c

    if-ltz v1, :cond_26

    const/16 v2, 0xf

    if-le v1, v2, :cond_24

    goto :goto_26

    :cond_24
    move v2, v1

    goto :goto_6a

    .line 482
    :cond_26
    :goto_26
    const-string p0, "Invalid argument for group owner intent - must be from 0 to 15"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-object v5

    .line 476
    :catch_2c
    const-string p0, "Invalid argument for group owner intent - must be an integer"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-object v5

    .line 488
    :cond_32
    const-string v4, "-m"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_61

    .line 489
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    if-nez v1, :cond_46

    .line 490
    const-string p0, "Invalid argument for group client IP provisioning mode - IP provisioning mode is supported only on SdkLevel T or later"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-object v5

    .line 495
    :cond_46
    :try_start_46
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_4e
    .catch Ljava/lang/NumberFormatException; {:try_start_46 .. :try_end_4e} :catch_5b

    if-eqz v1, :cond_59

    const/4 v3, 0x1

    if-eq v1, v3, :cond_59

    .line 504
    const-string p0, "Invalid argument for group client IP provisioning mode - must be 0 or 1"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-object v5

    :cond_59
    move v3, v1

    goto :goto_6a

    .line 497
    :catch_5b
    const-string p0, "Invalid argument for group client IP provisioning mode - must be an integer"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-object v5

    .line 511
    :cond_61
    const-string v4, "Ignoring unknown option "

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 513
    :goto_6a
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    goto :goto_a

    .line 515
    :cond_6f
    new-instance p0, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    invoke-direct {p0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;-><init>()V

    .line 516
    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setDeviceAddress(Landroid/net/MacAddress;)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    .line 517
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-eqz p1, :cond_84

    .line 518
    invoke-virtual {p0, v3}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setGroupClientIpProvisioningMode(I)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    .line 520
    :cond_84
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->build()Landroid/net/wifi/p2p/WifiP2pConfig;

    move-result-object p0

    .line 521
    iput v2, p0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    return-object p0
.end method

.method private checkRootPermission()V
    .registers 3

    .line 568
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    if-nez p0, :cond_7

    return-void

    .line 573
    :cond_7
    const-string v0, "Uid "

    const-string v1, " does not have access to wifip2p commands"

    invoke-static {v0, p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method private commandDoesNotRequireP2pAlreadyInitialized(Ljava/lang/String;Ljava/io/PrintWriter;)Z
    .registers 5

    .line 433
    const-string v0, "init"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 434
    :cond_a
    const-string v0, "deinit"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    return v1

    .line 435
    :cond_13
    const-string v0, "help"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c

    return v1

    .line 437
    :cond_1c
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    const/4 p1, 0x0

    if-nez p0, :cond_27

    .line 438
    const-string p0, "P2p service is not available."

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 442
    :cond_27
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    if-nez p0, :cond_31

    .line 443
    const-string p0, "P2p client is not initialized,  execute init first."

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    :cond_31
    return v1
.end method

.method private getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 556
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p0

    .line 557
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p0, 0x1

    return p0

    .line 559
    :cond_c
    invoke-virtual {p2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x0

    return p0

    .line 562
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' or \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' as next arg but got \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private handleCommand(Ljava/lang/String;Ljava/io/PrintWriter;)I
    .registers 13

    .line 61
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 62
    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$1;

    invoke-direct {v2, p0, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$1;-><init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/util/concurrent/CountDownLatch;Ljava/io/PrintWriter;)V

    .line 74
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    sparse-switch v3, :sswitch_data_44a

    :goto_17
    move v1, v4

    goto/16 :goto_1cb

    :sswitch_1a
    const-string v1, "accept-connection"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    goto :goto_17

    :cond_23
    const/16 v1, 0x20

    goto/16 :goto_1cb

    :sswitch_27
    const-string v1, "set-miracast-mode"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    goto :goto_17

    :cond_30
    const/16 v1, 0x1f

    goto/16 :goto_1cb

    :sswitch_34
    const-string v1, "get-network-info"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3d

    goto :goto_17

    :cond_3d
    const/16 v1, 0x1e

    goto/16 :goto_1cb

    :sswitch_41
    const-string v1, "start-peer-discovery-on-specific-frequency"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    goto :goto_17

    :cond_4a
    const/16 v1, 0x1d

    goto/16 :goto_1cb

    :sswitch_4e
    const-string v1, "connect-with-config"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_57

    goto :goto_17

    :cond_57
    const/16 v1, 0x1c

    goto/16 :goto_1cb

    :sswitch_5b
    const-string v1, "get-device-info"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    goto :goto_17

    :cond_64
    const/16 v1, 0x1b

    goto/16 :goto_1cb

    :sswitch_68
    const-string v1, "set-channels"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_71

    goto :goto_17

    :cond_71
    const/16 v1, 0x1a

    goto/16 :goto_1cb

    :sswitch_75
    const-string v1, "connect"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7e

    goto :goto_17

    :cond_7e
    const/16 v1, 0x19

    goto/16 :goto_1cb

    :sswitch_82
    const-string v1, "create-group"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8b

    goto :goto_17

    :cond_8b
    const/16 v1, 0x18

    goto/16 :goto_1cb

    :sswitch_8f
    const-string v1, "factory-reset"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_99

    goto/16 :goto_17

    :cond_99
    const/16 v1, 0x17

    goto/16 :goto_1cb

    :sswitch_9d
    const-string v1, "stop-peer-discovery"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a7

    goto/16 :goto_17

    :cond_a7
    const/16 v1, 0x16

    goto/16 :goto_1cb

    :sswitch_ab
    const-string v1, "cancel-connect"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b5

    goto/16 :goto_17

    :cond_b5
    const/16 v1, 0x15

    goto/16 :goto_1cb

    :sswitch_b9
    const-string v1, "init"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c3

    goto/16 :goto_17

    :cond_c3
    const/16 v1, 0x14

    goto/16 :goto_1cb

    :sswitch_c7
    const-string v1, "start-peer-discovery-on-social-channels"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d1

    goto/16 :goto_17

    :cond_d1
    const/16 v1, 0x13

    goto/16 :goto_1cb

    :sswitch_d5
    const-string v1, "reject-connection"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_df

    goto/16 :goto_17

    :cond_df
    const/16 v1, 0x12

    goto/16 :goto_1cb

    :sswitch_e3
    const-string v1, "get-state"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ed

    goto/16 :goto_17

    :cond_ed
    const/16 v1, 0x11

    goto/16 :goto_1cb

    :sswitch_f1
    const-string v1, "get-group-info"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_fb

    goto/16 :goto_17

    :cond_fb
    const/16 v1, 0x10

    goto/16 :goto_1cb

    :sswitch_ff
    const-string v1, "stop-service-discovery"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_109

    goto/16 :goto_17

    :cond_109
    const/16 v1, 0xf

    goto/16 :goto_1cb

    :sswitch_10d
    const-string v1, "remove-client"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_117

    goto/16 :goto_17

    :cond_117
    const/16 v1, 0xe

    goto/16 :goto_1cb

    :sswitch_11b
    const-string v1, "list-peers"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_125

    goto/16 :goto_17

    :cond_125
    const/16 v1, 0xd

    goto/16 :goto_1cb

    :sswitch_129
    const-string v1, "start-peer-discovery"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_133

    goto/16 :goto_17

    :cond_133
    const/16 v1, 0xc

    goto/16 :goto_1cb

    :sswitch_137
    const-string v1, "delete-saved-group"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_141

    goto/16 :goto_17

    :cond_141
    const/16 v1, 0xb

    goto/16 :goto_1cb

    :sswitch_145
    const-string v1, "start-service-discovery"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14f

    goto/16 :goto_17

    :cond_14f
    const/16 v1, 0xa

    goto/16 :goto_1cb

    :sswitch_153
    const-string v1, "get-listen-state"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15d

    goto/16 :goto_17

    :cond_15d
    const/16 v1, 0x9

    goto/16 :goto_1cb

    :sswitch_161
    const-string v1, "list-saved-groups"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16b

    goto/16 :goto_17

    :cond_16b
    const/16 v1, 0x8

    goto :goto_1cb

    :sswitch_16e
    const-string v1, "deinit"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_178

    goto/16 :goto_17

    :cond_178
    const/4 v1, 0x7

    goto :goto_1cb

    :sswitch_17a
    const-string v1, "stop-listening"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_184

    goto/16 :goto_17

    :cond_184
    const/4 v1, 0x6

    goto :goto_1cb

    :sswitch_186
    const-string v1, "get-connection-info"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_190

    goto/16 :goto_17

    :cond_190
    const/4 v1, 0x5

    goto :goto_1cb

    :sswitch_192
    const-string v1, "start-listening"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19c

    goto/16 :goto_17

    :cond_19c
    const/4 v1, 0x4

    goto :goto_1cb

    :sswitch_19e
    const-string v1, "get-discovery-state"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a8

    goto/16 :goto_17

    :cond_1a8
    const/4 v1, 0x3

    goto :goto_1cb

    :sswitch_1aa
    const-string v1, "create-group-with-config"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b4

    goto/16 :goto_17

    :cond_1b4
    const/4 v1, 0x2

    goto :goto_1cb

    :sswitch_1b6
    const-string v3, "remove-group"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1cb

    goto/16 :goto_17

    :sswitch_1c0
    const-string v1, "set-device-name"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ca

    goto/16 :goto_17

    :cond_1ca
    move v1, v5

    .line 408
    :cond_1cb
    :goto_1cb
    const-string v3, "This feature is only supported on SdkLevel T or later."

    const/4 v6, 0x0

    const-wide/16 v7, 0x3e8

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    packed-switch v1, :pswitch_data_4d0

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 380
    :pswitch_1da
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->getP2pStateMachineMessenger()Landroid/os/Messenger;

    move-result-object p0

    const p1, 0x23002

    .line 381
    invoke-static {v6, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    return v5

    .line 352
    :pswitch_1eb
    :try_start_1eb
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_1f3
    .catch Ljava/lang/NumberFormatException; {:try_start_1eb .. :try_end_1f3} :catch_201

    if-gez p1, :cond_1fb

    .line 359
    const-string p0, "Invalid argument to \'set-miracast-mode\' - must be 0 or a positive integer."

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 363
    :cond_1fb
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->setMiracastMode(I)V

    return v5

    .line 354
    :catch_201
    const-string p0, "Invalid argument to \'set-miracast-mode\' - must be an integer"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 271
    :pswitch_207
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object v1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$7;

    invoke-direct {v2, p0, p2, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$7;-><init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestNetworkInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$NetworkInfoListener;)V

    .line 279
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 101
    :pswitch_217
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-nez p1, :cond_221

    .line 102
    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 107
    :cond_221
    :try_start_221
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_229
    .catch Ljava/lang/NumberFormatException; {:try_start_221 .. :try_end_229} :catch_23c

    if-gtz p1, :cond_231

    .line 115
    const-string p0, "Invalid argument to \'start-peer-discovery-on-specific-frequency\' - must be a positive integer."

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 119
    :cond_231
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p2, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverPeersOnSpecificFrequency(Landroid/net/wifi/p2p/WifiP2pManager$Channel;ILandroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 121
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 109
    :catch_23c
    const-string p0, "Invalid argument to \'start-peer-discovery-on-specific-frequency\' - must be an integer"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 398
    :pswitch_242
    invoke-direct {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->prepareWifiP2pConfig(Ljava/io/PrintWriter;)Landroid/net/wifi/p2p/WifiP2pConfig;

    move-result-object p1

    if-nez p1, :cond_24e

    .line 400
    const-string p0, "Invalid argument to \'connect-with-config\'"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 403
    :cond_24e
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p2, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->connect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 404
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 282
    :pswitch_259
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object v1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$8;

    invoke-direct {v2, p0, p2, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$8;-><init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestDeviceInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DeviceInfoListener;)V

    .line 290
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 324
    :pswitch_269
    :try_start_269
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 325
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_279
    .catch Ljava/lang/NumberFormatException; {:try_start_269 .. :try_end_279} :catch_28f

    if-ltz p1, :cond_289

    if-gez v1, :cond_27e

    goto :goto_289

    .line 337
    :cond_27e
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p2, p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->setWifiP2pChannels(Landroid/net/wifi/p2p/WifiP2pManager$Channel;IILandroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 339
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 333
    :cond_289
    :goto_289
    const-string p0, "Invalid argument to \'set-channels\' - must be 0 or a positive integer."

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 327
    :catch_28f
    const-string p0, "Invalid argument to \'set-channels\' - must be an integer"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 370
    :pswitch_295
    invoke-direct {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->buildWifiP2pConfig(Ljava/io/PrintWriter;)Landroid/net/wifi/p2p/WifiP2pConfig;

    move-result-object p1

    if-nez p1, :cond_2a1

    .line 372
    const-string p0, "Invalid argument to \'connect\'"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 375
    :cond_2a1
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p2, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->connect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    const-wide/16 p0, 0xbb8

    .line 376
    invoke-virtual {v0, p0, p1, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 175
    :pswitch_2ae
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->createGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 176
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 366
    :pswitch_2b9
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->factoryReset(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 367
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 124
    :pswitch_2c4
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->stopPeerDiscovery(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 125
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 171
    :pswitch_2cf
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->cancelConnect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 172
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 76
    :pswitch_2da
    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    if-eqz p1, :cond_2e1

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->close()V

    .line 77
    :cond_2e1
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mContext:Landroid/content/Context;

    .line 78
    invoke-virtual {p0}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 77
    invoke-virtual {p1, p0, v0, v6}, Landroid/net/wifi/p2p/WifiP2pManager;->initialize(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p0

    sput-object p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    if-nez p0, :cond_2f7

    .line 80
    const-string p0, "Cannot initialize p2p channel."

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    :cond_2f7
    return v5

    .line 93
    :pswitch_2f8
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-nez p1, :cond_302

    .line 94
    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 97
    :cond_302
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverPeersOnSocialChannels(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 98
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 384
    :pswitch_30d
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->getP2pStateMachineMessenger()Landroid/os/Messenger;

    move-result-object p0

    const p1, 0x23003

    .line 385
    invoke-static {v6, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    return v5

    .line 210
    :pswitch_31e
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object v1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$5;

    invoke-direct {v2, p0, p2, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$5;-><init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestP2pState(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$P2pStateListener;)V

    .line 228
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 199
    :pswitch_32e
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object v1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$4;

    invoke-direct {v2, p0, p2, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$4;-><init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestGroupInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;)V

    .line 207
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 132
    :pswitch_33e
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->stopPeerDiscovery(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 133
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 154
    :pswitch_349
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-nez p1, :cond_353

    .line 155
    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 160
    :cond_353
    :try_start_353
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p1
    :try_end_35b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_353 .. :try_end_35b} :catch_366

    .line 167
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p2, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->removeClient(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/MacAddress;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 168
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 162
    :catch_366
    const-string p0, "Invalid argument to \'remove-client\' - must be a valid mac address"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 136
    :pswitch_36c
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object v1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$2;

    invoke-direct {v2, p0, p2, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$2;-><init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;)V

    .line 151
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 89
    :pswitch_37c
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 90
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 306
    :pswitch_387
    :try_start_387
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_38f
    .catch Ljava/lang/NumberFormatException; {:try_start_387 .. :try_end_38f} :catch_3a2

    if-gez p1, :cond_397

    .line 314
    const-string p0, "Invalid argument to \'delete-saved-group\' - must be 0 or a positive integer."

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 318
    :cond_397
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p2, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->deletePersistentGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;ILandroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 319
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 308
    :catch_3a2
    const-string p0, "Invalid argument to \'delete-saved-group\' - must be an integer"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 128
    :pswitch_3a8
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 129
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 252
    :pswitch_3b3
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v1, Landroid/net/wifi/SynchronousExecutor;

    invoke-direct {v1}, Landroid/net/wifi/SynchronousExecutor;-><init>()V

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$$ExternalSyntheticLambda0;-><init>(Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->getListenState(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 267
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 293
    :pswitch_3c8
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object v1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$9;

    invoke-direct {v2, p0, p2, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$9;-><init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestPersistentGroupInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$PersistentGroupInfoListener;)V

    .line 301
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 85
    :pswitch_3d8
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    if-eqz p0, :cond_3df

    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->close()V

    .line 86
    :cond_3df
    sput-object v6, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    return v5

    .line 346
    :pswitch_3e2
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->stopListening(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 347
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 188
    :pswitch_3ed
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object v1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$3;

    invoke-direct {v2, p0, p2, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$3;-><init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestConnectionInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;)V

    .line 196
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 342
    :pswitch_3fd
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->startListening(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 343
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 231
    :pswitch_408
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object v1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$6;

    invoke-direct {v2, p0, p2, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$6;-><init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestDiscoveryState(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;)V

    .line 249
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 388
    :pswitch_418
    invoke-direct {p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->prepareWifiP2pConfig(Ljava/io/PrintWriter;)Landroid/net/wifi/p2p/WifiP2pConfig;

    move-result-object p1

    if-nez p1, :cond_424

    .line 390
    const-string p0, "Invalid argument to \'create-group-with-config\'"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v4

    .line 393
    :cond_424
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p2, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->createGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 394
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 179
    :pswitch_42f
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p1, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->removeGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 180
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    .line 183
    :pswitch_43a
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    .line 184
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->mWifiP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    sget-object p2, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->sWifiP2pChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p0, p2, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->setDeviceName(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 185
    invoke-virtual {v0, v7, v8, v9}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v5

    nop

    :sswitch_data_44a
    .sparse-switch
        -0x770fb149 -> :sswitch_1c0
        -0x746d700a -> :sswitch_1b6
        -0x6f6832b6 -> :sswitch_1aa
        -0x649b8243 -> :sswitch_19e
        -0x5d490af0 -> :sswitch_192
        -0x566e3a3a -> :sswitch_186
        -0x53a5cf50 -> :sswitch_17a
        -0x4f9ab6ef -> :sswitch_16e
        -0x416f5b57 -> :sswitch_161
        -0x3e5f19de -> :sswitch_153
        -0x3c1a0013 -> :sswitch_145
        -0x37ed5969 -> :sswitch_137
        -0x2d2ba030 -> :sswitch_129
        -0x2b54ee9e -> :sswitch_11b
        -0x206b76cc -> :sswitch_10d
        -0x151c6473 -> :sswitch_ff
        -0x13b42ded -> :sswitch_f1
        -0x10f8f0a6 -> :sswitch_e3
        -0xd51b234 -> :sswitch_d5
        -0x72058a1 -> :sswitch_c7
        0x316510 -> :sswitch_b9
        0x4527097 -> :sswitch_ab
        0x16056830 -> :sswitch_9d
        0x1840f2cc -> :sswitch_8f
        0x19fafe6e -> :sswitch_82
        0x38b478ea -> :sswitch_75
        0x49bab8db -> :sswitch_68
        0x52a53dce -> :sswitch_5b
        0x5a616dc6 -> :sswitch_4e
        0x61c82af2 -> :sswitch_41
        0x76da0a04 -> :sswitch_34
        0x786af8db -> :sswitch_27
        0x7bea40c3 -> :sswitch_1a
    .end sparse-switch

    :pswitch_data_4d0
    .packed-switch 0x0
        :pswitch_43a
        :pswitch_42f
        :pswitch_418
        :pswitch_408
        :pswitch_3fd
        :pswitch_3ed
        :pswitch_3e2
        :pswitch_3d8
        :pswitch_3c8
        :pswitch_3b3
        :pswitch_3a8
        :pswitch_387
        :pswitch_37c
        :pswitch_36c
        :pswitch_349
        :pswitch_33e
        :pswitch_32e
        :pswitch_31e
        :pswitch_30d
        :pswitch_2f8
        :pswitch_2da
        :pswitch_2cf
        :pswitch_2c4
        :pswitch_2b9
        :pswitch_2ae
        :pswitch_295
        :pswitch_269
        :pswitch_259
        :pswitch_242
        :pswitch_217
        :pswitch_207
        :pswitch_1eb
        :pswitch_1da
    .end packed-switch
.end method

.method private prepareWifiP2pConfig(Ljava/io/PrintWriter;)Landroid/net/wifi/p2p/WifiP2pConfig;
    .registers 6

    .line 526
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 527
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 530
    :try_start_9
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_11
    .catch Ljava/lang/NumberFormatException; {:try_start_9 .. :try_end_11} :catch_41

    if-gez v3, :cond_19

    .line 537
    const-string p0, "Invalid argument to for wifi p2p config opeartingBandOrFreq - must be 0 or a positive integer."

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-object v2

    .line 541
    :cond_19
    const-string p1, "true"

    const-string v2, "false"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    .line 542
    new-instance p1, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;-><init>()V

    .line 543
    invoke-virtual {p1, v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setNetworkName(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    move-result-object p1

    .line 544
    invoke-virtual {p1, v1}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setPassphrase(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    move-result-object p1

    const/16 v0, 0x3e8

    if-ge v3, v0, :cond_36

    .line 546
    invoke-virtual {p1, v3}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setGroupOperatingBand(I)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    goto :goto_39

    .line 548
    :cond_36
    invoke-virtual {p1, v3}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setGroupOperatingFrequency(I)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    .line 550
    :goto_39
    invoke-virtual {p1, p0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->enablePersistentMode(Z)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    .line 551
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->build()Landroid/net/wifi/p2p/WifiP2pConfig;

    move-result-object p0

    return-object p0

    .line 532
    :catch_41
    const-string p0, "Invalid argument to for wifi p2p config opeartingBandOrFreq - must be an integer"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-object v2
.end method

.method private wifiP2pDeviceStatusToStr(I)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_1d

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1a

    const/4 p0, 0x2

    if-eq p1, p0, :cond_17

    const/4 p0, 0x3

    if-eq p1, p0, :cond_14

    const/4 p0, 0x4

    if-eq p1, p0, :cond_11

    .line 463
    const-string p0, "UNKNOWN"

    return-object p0

    .line 461
    :cond_11
    const-string p0, "UNAVAILABLE"

    return-object p0

    .line 459
    :cond_14
    const-string p0, "AVAILABLE"

    return-object p0

    .line 457
    :cond_17
    const-string p0, "FAILED"

    return-object p0

    .line 455
    :cond_1a
    const-string p0, "INVITED"

    return-object p0

    .line 453
    :cond_1d
    const-string p0, "CONNECTED"

    return-object p0
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 5

    .line 414
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 415
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->checkRootPermission()V

    if-eqz p1, :cond_11

    .line 418
    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 419
    :cond_11
    const-string p1, "help"

    .line 421
    :cond_13
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->commandDoesNotRequireP2pAlreadyInitialized(Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_1b

    return v2

    .line 424
    :cond_1b
    :try_start_1b
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->handleCommand(Ljava/lang/String;Ljava/io/PrintWriter;)I

    move-result p0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1f} :catch_20

    return p0

    :catch_20
    move-exception p0

    .line 426
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Exception: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v2
.end method

.method public onHelp()V
    .registers 7

    .line 578
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 580
    const-string v0, "Wi-Fi P2P (wifip2p) commands:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 581
    const-string v0, "  help"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 582
    const-string v0, "    Print this help text."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 583
    const-string v0, "  init"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 584
    const-string v0, "    Init p2p client, this must be called before executing p2p commands."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 585
    const-string v0, "  deinit"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 586
    const-string v0, "    De-init p2p client, this must be called at the end, or wifi service will keep the p2p client and block SoftAp or NAN."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 588
    const-string v0, "  start-peer-discovery"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 589
    const-string v0, "    Start p2p peer discovery."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 590
    const-string v0, "  start-peer-discovery-on-social-channels"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 591
    const-string v0, "    Start p2p peer discovery on social channels."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 592
    const-string v0, "  start-peer-discovery-on-specific-frequency <frequency>"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 593
    const-string v0, "    Start p2p peer discovery on specific frequency."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 594
    const-string v0, "  stop-peer-discovery"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 595
    const-string v0, "    Stop p2p peer discovery."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 596
    const-string v0, "  start-service-discovery"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 597
    const-string v0, "    Start p2p service discovery."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 598
    const-string v0, "  stop-service-discovery"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 599
    const-string v0, "    Stop p2p service discovery."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 600
    const-string v0, "  start-listening"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 601
    const-string v0, "    Start p2p listening."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 602
    const-string v0, "  stop-listening"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 603
    const-string v0, "    Stop p2p listening."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 604
    const-string v0, "  list-peers"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 605
    const-string v0, "    List scanned peers."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 606
    const-string v0, "  set-device-name <name>"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 607
    const-string v0, "    Set the p2p device name."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 608
    const-string v0, "  get-connection-info"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 609
    const-string v0, "    Get current connection information."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 610
    const-string v0, "  get-group-info"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 611
    const-string v0, "    Get current group information."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 612
    const-string v0, "  get-network-info"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 613
    const-string v0, "    Get current P2P network information."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 614
    const-string v0, "  get-device-info"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 615
    const-string v0, "    Get the device information"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 616
    const-string v0, "  get-state"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 617
    const-string v0, "    Get P2P state."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 618
    const-string v0, "  get-discovery-state"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 619
    const-string v0, "    Indicate whether p2p discovery is running or not."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 620
    const-string v0, "  get-listen-state"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 621
    const-string v0, "    Indicate whether p2p listen is running or not."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 622
    const-string v0, "  list-saved-groups"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 623
    const-string v0, "    List saved groups."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 624
    const-string v0, "  delete-saved-group <networkId>"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 625
    const-string v0, "    Delete a saved group."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 626
    const-string v0, "  set-channels <listening channel> <operating channel>"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 627
    const-string v0, "    Set listening channel and operating channel."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 628
    const-string v0, "  set-miracast-mode (0|1|2)"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 629
    const-string v0, "    Set Miracast mode. 0 is DISABLED, 1 is SOURCE, and 2 is SINK."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 630
    const-string v0, "  factory-reset"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 631
    const-string v0, "    Do P2P factory reset."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 632
    const-string v0, "  accept-connection"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 633
    const-string v0, "    Accept an incoming connection request."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 634
    const-string v0, "  reject-connection"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 635
    const-string v0, "    Reject an incoming connection request."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 636
    const-string v0, "  connect <device address> [-i <groupOwnerIntent>] [-m <groupClientIpProvisioningMode>]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 638
    const-string v0, "    <device address> - the peer\'s MAC address."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 639
    const-string v0, "    <groupOwnerIntent> - Set group owner intent value. The value range is 0 to 15"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 642
    const-string v0, "    <groupClientIpProvisioningMode> - Set group client IP provisioning mode (supported on SdkLevel T or later)"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 644
    const-string v0, "        - Use \'0\' to select IPv4 DHCP which is system default behavior"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 646
    const-string v0, "        - Use \'1\' to select IPv6 link-local."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 649
    const-string v0, "    Connect to a device with provided params."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 650
    const-string v0, "  connect-with-config <network name> <passphrase> <bandOrFreq> <persistent>"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 652
    const-string v0, "    <bandOrFreq> - select the preferred band or frequency."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 653
    const-string v1, "        - Use \'2\' to select 2.4GHz band as the preferred band"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 654
    const-string v2, "        - Use \'5\' to select 5GHz band as the preferred band"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 655
    const-string v3, "        - Use a frequency in MHz to indicate the preferred frequency."

    invoke-virtual {p0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 656
    const-string v4, "    <persistent> true for a persistent group; otherwise false."

    invoke-virtual {p0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 657
    const-string v5, "    Connect to a device with a configuration."

    invoke-virtual {p0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 658
    const-string v5, "  remove-client <peerAddress>"

    invoke-virtual {p0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 659
    const-string v5, "    <peerAddress> the MAC address of the p2p client."

    invoke-virtual {p0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 660
    const-string v5, "    Remove the p2p client."

    invoke-virtual {p0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 661
    const-string v5, "  cancel-connect"

    invoke-virtual {p0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 662
    const-string v5, "    Cancel an onging connection request."

    invoke-virtual {p0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 663
    const-string v5, "  create-group"

    invoke-virtual {p0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 664
    const-string v5, "    Create a persistent autonomous group."

    invoke-virtual {p0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 665
    const-string v5, "  create-group-with-config <network name> <passphrase> <bandOrFreq> <persistent>"

    invoke-virtual {p0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 667
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 668
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 669
    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 670
    invoke-virtual {p0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 671
    invoke-virtual {p0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 672
    const-string v0, "    Create an autonomous group with a configuration."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 673
    const-string v0, "  remove-group"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 674
    const-string v0, "    Remove current formed group."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 675
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method
