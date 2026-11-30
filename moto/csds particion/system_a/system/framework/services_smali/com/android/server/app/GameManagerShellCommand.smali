.class public Lcom/android/server/app/GameManagerShellCommand;
.super Landroid/os/ShellCommand;
.source "GameManagerShellCommand.java"


# static fields
.field private static final BATTERY_MODE_NUM:Ljava/lang/String; = "3"

.field private static final BATTERY_MODE_STR:Ljava/lang/String; = "battery"

.field private static final CUSTOM_MODE_NUM:Ljava/lang/String; = "4"

.field private static final CUSTOM_MODE_STR:Ljava/lang/String; = "custom"

.field private static final PERFORMANCE_MODE_NUM:Ljava/lang/String; = "2"

.field private static final PERFORMANCE_MODE_STR:Ljava/lang/String; = "performance"

.field private static final STANDARD_MODE_NUM:Ljava/lang/String; = "1"

.field private static final STANDARD_MODE_STR:Ljava/lang/String; = "standard"

.field private static final UNSUPPORTED_MODE_NUM:Ljava/lang/String;

.field private static final UNSUPPORTED_MODE_STR:Ljava/lang/String; = "unsupported"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 47
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/app/GameManagerShellCommand;->UNSUPPORTED_MODE_NUM:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 51
    return-void
.end method

.method private static gameModeIntToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "gameMode"    # I

    .line 342
    packed-switch p0, :pswitch_data_18

    .line 354
    const-string v0, ""

    return-object v0

    .line 348
    :pswitch_6
    const-string v0, "custom"

    return-object v0

    .line 344
    :pswitch_9
    const-string v0, "battery"

    return-object v0

    .line 346
    :pswitch_c
    const-string/jumbo v0, "performance"

    return-object v0

    .line 350
    :pswitch_10
    const-string/jumbo v0, "standard"

    return-object v0

    .line 352
    :pswitch_14
    const-string/jumbo v0, "unsupported"

    return-object v0

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_14
        :pswitch_10
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private runListGameModeConfigs(Ljava/io/PrintWriter;)I
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceManager$ServiceNotFoundException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 114
    .local v0, "packageName":Ljava/lang/String;
    nop

    .line 115
    const-string/jumbo v1, "game"

    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    check-cast v1, Lcom/android/server/app/GameManagerService;

    .line 117
    .local v1, "gameManagerService":Lcom/android/server/app/GameManagerService;
    nop

    .line 118
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    .line 117
    invoke-virtual {v1, v0, v2}, Lcom/android/server/app/GameManagerService;->getInterventionList(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 120
    .local v2, "listStr":Ljava/lang/String;
    if-nez v2, :cond_2e

    .line 121
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No interventions found for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_45

    .line 123
    :cond_2e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " interventions: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 125
    :goto_45
    const/4 v3, 0x0

    return v3
.end method

.method private runListGameModes(Ljava/io/PrintWriter;)I
    .registers 13
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceManager$ServiceNotFoundException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 95
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 96
    .local v0, "packageName":Ljava/lang/String;
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v1

    .line 97
    .local v1, "userId":I
    nop

    .line 98
    const-string/jumbo v2, "game"

    invoke-static {v2}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    check-cast v2, Lcom/android/server/app/GameManagerService;

    .line 99
    .local v2, "gameManagerService":Lcom/android/server/app/GameManagerService;
    nop

    .line 100
    invoke-virtual {v2, v0, v1}, Lcom/android/server/app/GameManagerService;->getGameMode(Ljava/lang/String;I)I

    move-result v3

    .line 99
    invoke-static {v3}, Lcom/android/server/app/GameManagerShellCommand;->gameModeIntToString(I)Ljava/lang/String;

    move-result-object v3

    .line 101
    .local v3, "currentMode":Ljava/lang/String;
    new-instance v4, Ljava/util/StringJoiner;

    const-string v5, ","

    invoke-direct {v4, v5}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 102
    .local v4, "sj":Ljava/util/StringJoiner;
    invoke-virtual {v2, v0, v1}, Lcom/android/server/app/GameManagerService;->getAvailableGameModes(Ljava/lang/String;I)[I

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    move v8, v7

    :goto_29
    if-ge v8, v6, :cond_37

    aget v9, v5, v8

    .line 103
    .local v9, "mode":I
    invoke-static {v9}, Lcom/android/server/app/GameManagerShellCommand;->gameModeIntToString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 102
    .end local v9    # "mode":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_29

    .line 105
    :cond_37
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " current mode: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", available game modes: ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 107
    return v7
.end method

.method private runResetGameModeConfig(Ljava/io/PrintWriter;)I
    .registers 15
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceManager$ServiceNotFoundException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 283
    const/4 v0, 0x0

    .line 284
    .local v0, "option":Ljava/lang/String;
    const/4 v1, 0x0

    .line 285
    .local v1, "gameMode":Ljava/lang/String;
    const/4 v2, 0x0

    .line 286
    .local v2, "userIdStr":Ljava/lang/String;
    :goto_3
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    if-eqz v3, :cond_82

    .line 287
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_fe

    :cond_14
    goto :goto_28

    :sswitch_15
    const-string v3, "--user"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    move v4, v5

    goto :goto_29

    :sswitch_1f
    const-string v3, "--mode"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    goto :goto_29

    :goto_28
    move v4, v6

    :goto_29
    const-string v3, "Duplicate option \'"

    const-string v5, "\'"

    packed-switch v4, :pswitch_data_108

    .line 305
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid option \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 306
    return v6

    .line 297
    :pswitch_48
    if-nez v1, :cond_4f

    .line 298
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    goto :goto_6b

    .line 300
    :cond_4f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 301
    return v6

    .line 289
    :pswitch_65
    if-nez v2, :cond_6c

    .line 290
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 307
    :goto_6b
    goto :goto_3

    .line 292
    :cond_6c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 293
    return v6

    .line 310
    :cond_82
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 312
    .local v3, "packageName":Ljava/lang/String;
    nop

    .line 313
    const-string/jumbo v7, "game"

    invoke-static {v7}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v7

    check-cast v7, Lcom/android/server/app/GameManagerService;

    .line 315
    .local v7, "gameManagerService":Lcom/android/server/app/GameManagerService;
    if-eqz v2, :cond_97

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    goto :goto_9b

    .line 316
    :cond_97
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v8

    :goto_9b
    nop

    .line 318
    .local v8, "userId":I
    if-nez v1, :cond_a2

    .line 319
    invoke-virtual {v7, v3, v8, v6}, Lcom/android/server/app/GameManagerService;->resetGameModeConfigOverride(Ljava/lang/String;II)V

    .line 320
    return v5

    .line 323
    :cond_a2
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    move-result v10

    const/4 v11, 0x3

    const/4 v12, 0x2

    sparse-switch v10, :sswitch_data_110

    :cond_b3
    goto :goto_dc

    :sswitch_b4
    const-string v4, "3"

    invoke-virtual {v9, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b3

    move v4, v12

    goto :goto_dd

    :sswitch_be
    const-string v4, "2"

    invoke-virtual {v9, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b3

    move v4, v5

    goto :goto_dd

    :sswitch_c8
    const-string v4, "battery"

    invoke-virtual {v9, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b3

    move v4, v11

    goto :goto_dd

    :sswitch_d2
    const-string/jumbo v10, "performance"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b3

    goto :goto_dd

    :goto_dc
    move v4, v6

    :goto_dd
    packed-switch v4, :pswitch_data_122

    .line 335
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid game mode: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 336
    return v6

    .line 331
    :pswitch_f5
    invoke-virtual {v7, v3, v8, v11}, Lcom/android/server/app/GameManagerService;->resetGameModeConfigOverride(Ljava/lang/String;II)V

    .line 333
    goto :goto_fd

    .line 326
    :pswitch_f9
    invoke-virtual {v7, v3, v8, v12}, Lcom/android/server/app/GameManagerService;->resetGameModeConfigOverride(Ljava/lang/String;II)V

    .line 328
    nop

    .line 338
    :goto_fd
    return v5

    :sswitch_data_fe
    .sparse-switch
        0x4f776f43 -> :sswitch_1f
        0x4f7b216b -> :sswitch_15
    .end sparse-switch

    :pswitch_data_108
    .packed-switch 0x0
        :pswitch_65
        :pswitch_48
    .end packed-switch

    :sswitch_data_110
    .sparse-switch
        -0x583cefd0 -> :sswitch_d2
        -0x13be51f3 -> :sswitch_c8
        0x32 -> :sswitch_be
        0x33 -> :sswitch_b4
    .end sparse-switch

    :pswitch_data_122
    .packed-switch 0x0
        :pswitch_f9
        :pswitch_f9
        :pswitch_f5
        :pswitch_f5
    .end packed-switch
.end method

.method private runSetGameMode(Ljava/io/PrintWriter;)I
    .registers 19
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceManager$ServiceNotFoundException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 129
    move-object/from16 v0, p1

    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v1

    .line 130
    .local v1, "option":Ljava/lang/String;
    const/4 v2, 0x0

    .line 131
    .local v2, "userIdStr":Ljava/lang/String;
    if-eqz v1, :cond_15

    const-string v3, "--user"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 132
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 135
    :cond_15
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 136
    .local v3, "gameMode":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    .line 137
    .local v4, "packageName":Ljava/lang/String;
    nop

    .line 138
    const-string/jumbo v5, "game"

    invoke-static {v5}, Landroid/os/ServiceManager;->getServiceOrThrow(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v5

    .line 137
    invoke-static {v5}, Landroid/app/IGameManagerService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/IGameManagerService;

    move-result-object v5

    .line 139
    .local v5, "service":Landroid/app/IGameManagerService;
    const/4 v6, 0x0

    .line 140
    .local v6, "batteryModeSupported":Z
    const/4 v7, 0x0

    .line 141
    .local v7, "perfModeSupported":Z
    if-eqz v2, :cond_32

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    goto :goto_36

    .line 142
    :cond_32
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v8

    :goto_36
    nop

    .line 143
    .local v8, "userId":I
    invoke-interface {v5, v4, v8}, Landroid/app/IGameManagerService;->getAvailableGameModes(Ljava/lang/String;I)[I

    move-result-object v9

    .line 144
    .local v9, "modes":[I
    array-length v10, v9

    const/4 v12, 0x0

    :goto_3d
    const/4 v13, 0x3

    const/4 v14, 0x2

    if-ge v12, v10, :cond_4d

    aget v15, v9, v12

    .line 145
    .local v15, "mode":I
    if-ne v15, v14, :cond_47

    .line 146
    const/4 v7, 0x1

    goto :goto_4a

    .line 147
    :cond_47
    if-ne v15, v13, :cond_4a

    .line 148
    const/4 v6, 0x1

    .line 144
    .end local v15    # "mode":I
    :cond_4a
    :goto_4a
    add-int/lit8 v12, v12, 0x1

    goto :goto_3d

    .line 151
    :cond_4d
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    move-result v12

    const/4 v15, 0x4

    const/16 v16, -0x1

    sparse-switch v12, :sswitch_data_190

    :cond_5b
    goto :goto_ae

    :sswitch_5c
    const-string/jumbo v12, "standard"

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5b

    const/4 v10, 0x1

    goto :goto_b0

    :sswitch_67
    const-string v12, "4"

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5b

    const/4 v10, 0x6

    goto :goto_b0

    :sswitch_71
    const-string v12, "3"

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5b

    move v10, v15

    goto :goto_b0

    :sswitch_7b
    const-string v12, "2"

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5b

    move v10, v14

    goto :goto_b0

    :sswitch_85
    const-string v12, "1"

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5b

    const/4 v10, 0x0

    goto :goto_b0

    :sswitch_8f
    const-string v12, "battery"

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5b

    const/4 v10, 0x5

    goto :goto_b0

    :sswitch_99
    const-string v12, "custom"

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5b

    const/4 v10, 0x7

    goto :goto_b0

    :sswitch_a3
    const-string/jumbo v12, "performance"

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5b

    move v10, v13

    goto :goto_b0

    :goto_ae
    move/from16 v10, v16

    :goto_b0
    const-string v12, " not supported by "

    const-string v11, "Game mode: "

    const-string v14, "`"

    const-string v13, "` in game `"

    packed-switch v10, :pswitch_data_1b2

    .line 193
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Invalid game mode: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 194
    return v16

    .line 188
    :pswitch_d0
    invoke-interface {v5, v4, v15, v8}, Landroid/app/IGameManagerService;->setGameMode(Ljava/lang/String;II)V

    .line 189
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Set game mode to `CUSTOM` for user `"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 191
    goto/16 :goto_18e

    .line 175
    :pswitch_f2
    if-eqz v6, :cond_116

    .line 176
    const/4 v10, 0x3

    invoke-interface {v5, v4, v10, v8}, Landroid/app/IGameManagerService;->setGameMode(Ljava/lang/String;II)V

    .line 178
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Set game mode to `BATTERY` for user `"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_18e

    .line 181
    :cond_116
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 183
    return v16

    .line 162
    :pswitch_12f
    if-eqz v7, :cond_153

    .line 163
    const/4 v10, 0x2

    invoke-interface {v5, v4, v10, v8}, Landroid/app/IGameManagerService;->setGameMode(Ljava/lang/String;II)V

    .line 165
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Set game mode to `PERFORMANCE` for user `"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_18e

    .line 168
    :cond_153
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 170
    return v16

    .line 156
    :pswitch_16c
    const/4 v10, 0x1

    invoke-interface {v5, v4, v10, v8}, Landroid/app/IGameManagerService;->setGameMode(Ljava/lang/String;II)V

    .line 157
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Set game mode to `STANDARD` for user `"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 159
    nop

    .line 196
    :goto_18e
    const/4 v10, 0x0

    return v10

    :sswitch_data_190
    .sparse-switch
        -0x583cefd0 -> :sswitch_a3
        -0x5069748f -> :sswitch_99
        -0x13be51f3 -> :sswitch_8f
        0x31 -> :sswitch_85
        0x32 -> :sswitch_7b
        0x33 -> :sswitch_71
        0x34 -> :sswitch_67
        0x4e3d1ebd -> :sswitch_5c
    .end sparse-switch

    :pswitch_data_1b2
    .packed-switch 0x0
        :pswitch_16c
        :pswitch_16c
        :pswitch_12f
        :pswitch_12f
        :pswitch_f2
        :pswitch_f2
        :pswitch_d0
        :pswitch_d0
    .end packed-switch
.end method

.method private runSetGameModeConfig(Ljava/io/PrintWriter;)I
    .registers 18
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceManager$ServiceNotFoundException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 206
    move-object/from16 v1, p1

    const/4 v0, 0x0

    .line 207
    .local v0, "userIdStr":Ljava/lang/String;
    const/4 v2, 0x0

    .line 208
    .local v2, "fpsStr":Ljava/lang/String;
    const/4 v3, 0x0

    .line 209
    .local v3, "downscaleRatio":Ljava/lang/String;
    const/4 v4, 0x4

    move-object v9, v2

    move-object v10, v3

    move v11, v4

    move-object v2, v0

    .line 210
    .end local v0    # "userIdStr":Ljava/lang/String;
    .end local v3    # "downscaleRatio":Ljava/lang/String;
    .local v2, "userIdStr":Ljava/lang/String;
    .local v9, "fpsStr":Ljava/lang/String;
    .local v10, "downscaleRatio":Ljava/lang/String;
    .local v11, "gameMode":I
    :goto_a
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    .local v12, "option":Ljava/lang/String;
    const/4 v13, 0x0

    const/4 v3, -0x1

    if-eqz v0, :cond_110

    .line 211
    invoke-virtual {v12}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_16e

    :cond_1a
    goto :goto_42

    :sswitch_1b
    const-string v0, "--downscale"

    invoke-virtual {v12, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v13, 0x2

    goto :goto_43

    :sswitch_25
    const-string v0, "--user"

    invoke-virtual {v12, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v13, 0x1

    goto :goto_43

    :sswitch_2f
    const-string v0, "--mode"

    invoke-virtual {v12, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_43

    :sswitch_38
    const-string v0, "--fps"

    invoke-virtual {v12, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v13, 0x3

    goto :goto_43

    :goto_42
    move v13, v3

    :goto_43
    const-string v0, "Duplicate option \'"

    const-string v4, "\'"

    packed-switch v13, :pswitch_data_180

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid option \'"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 257
    return v3

    .line 242
    :pswitch_62
    if-nez v9, :cond_89

    .line 243
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    .line 245
    .end local v9    # "fpsStr":Ljava/lang/String;
    .local v5, "fpsStr":Ljava/lang/String;
    :try_start_68
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_6b
    .catch Ljava/lang/NumberFormatException; {:try_start_68 .. :try_end_6b} :catch_6e

    .line 249
    move-object v9, v5

    goto/16 :goto_10e

    .line 246
    :catch_6e
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 247
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid frame rate: \'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 248
    return v3

    .line 251
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    .end local v5    # "fpsStr":Ljava/lang/String;
    .restart local v9    # "fpsStr":Ljava/lang/String;
    :cond_89
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 252
    return v3

    .line 224
    :pswitch_9f
    if-nez v10, :cond_d1

    .line 225
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    .line 226
    .end local v10    # "downscaleRatio":Ljava/lang/String;
    .local v5, "downscaleRatio":Ljava/lang/String;
    const-string v0, "disable"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b1

    .line 227
    const-string v0, "-1"

    move-object v10, v0

    .end local v5    # "downscaleRatio":Ljava/lang/String;
    .local v0, "downscaleRatio":Ljava/lang/String;
    goto :goto_10e

    .line 230
    .end local v0    # "downscaleRatio":Ljava/lang/String;
    .restart local v5    # "downscaleRatio":Ljava/lang/String;
    :cond_b1
    :try_start_b1
    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    :try_end_b4
    .catch Ljava/lang/NumberFormatException; {:try_start_b1 .. :try_end_b4} :catch_b6

    .line 234
    move-object v10, v5

    goto :goto_10e

    .line 231
    :catch_b6
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 232
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid scaling ratio \'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 233
    return v3

    .line 237
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    .end local v5    # "downscaleRatio":Ljava/lang/String;
    .restart local v10    # "downscaleRatio":Ljava/lang/String;
    :cond_d1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 238
    return v3

    .line 216
    :pswitch_e7
    if-nez v2, :cond_ef

    .line 217
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .end local v2    # "userIdStr":Ljava/lang/String;
    .local v0, "userIdStr":Ljava/lang/String;
    goto :goto_10e

    .line 219
    .end local v0    # "userIdStr":Ljava/lang/String;
    .restart local v2    # "userIdStr":Ljava/lang/String;
    :cond_ef
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 220
    return v3

    .line 213
    :pswitch_105
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 214
    .end local v11    # "gameMode":I
    .local v0, "gameMode":I
    move v11, v0

    .line 258
    .end local v0    # "gameMode":I
    .restart local v11    # "gameMode":I
    :goto_10e
    goto/16 :goto_a

    .line 261
    :cond_110
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 263
    .local v0, "packageName":Ljava/lang/String;
    if-eqz v2, :cond_11b

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_11f

    .line 264
    :cond_11b
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v4

    :goto_11f
    move v14, v4

    .line 266
    .local v14, "userId":I
    nop

    .line 267
    const-string/jumbo v4, "game"

    invoke-static {v4}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v4

    move-object v15, v4

    check-cast v15, Lcom/android/server/app/GameManagerService;

    .line 268
    .local v15, "gameManagerService":Lcom/android/server/app/GameManagerService;
    if-nez v15, :cond_133

    .line 269
    const-string v4, "Failed to find GameManagerService on device"

    invoke-virtual {v1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 270
    return v3

    .line 272
    :cond_133
    move-object v3, v15

    move-object v4, v0

    move v5, v14

    move v6, v11

    move-object v7, v9

    move-object v8, v10

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/app/GameManagerService;->setGameModeConfigOverride(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    .line 274
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Set custom mode intervention config for user `"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "` in game `"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "` as: `downscaling-ratio: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ";fps-override: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "`"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 278
    return v13

    :sswitch_data_16e
    .sparse-switch
        0x2902349 -> :sswitch_38
        0x4f776f43 -> :sswitch_2f
        0x4f7b216b -> :sswitch_25
        0x6bb7c848 -> :sswitch_1b
    .end sparse-switch

    :pswitch_data_180
    .packed-switch 0x0
        :pswitch_105
        :pswitch_e7
        :pswitch_9f
        :pswitch_62
    .end packed-switch
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 7
    .param p1, "cmd"    # Ljava/lang/String;

    .line 55
    if-nez p1, :cond_7

    .line 56
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 58
    :cond_7
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 60
    .local v0, "pw":Ljava/io/PrintWriter;
    const/4 v1, -0x1

    :try_start_c
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_86

    :cond_13
    goto :goto_4d

    :sswitch_14
    const-string/jumbo v2, "reset"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 v2, 0x1

    goto :goto_4e

    .line 88
    :catch_1f
    move-exception v2

    goto :goto_6f

    .line 60
    :sswitch_21
    const-string/jumbo v2, "mode"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 v2, 0x2

    goto :goto_4e

    :sswitch_2c
    const-string/jumbo v2, "set"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 v2, 0x0

    goto :goto_4e

    :sswitch_37
    const-string/jumbo v2, "list-modes"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 v2, 0x3

    goto :goto_4e

    :sswitch_42
    const-string/jumbo v2, "list-configs"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 v2, 0x4

    goto :goto_4e

    :goto_4d
    move v2, v1

    :goto_4e
    packed-switch v2, :pswitch_data_9c

    .line 86
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 83
    :pswitch_56
    invoke-direct {p0, v0}, Lcom/android/server/app/GameManagerShellCommand;->runListGameModeConfigs(Ljava/io/PrintWriter;)I

    move-result v1

    return v1

    .line 80
    :pswitch_5b
    invoke-direct {p0, v0}, Lcom/android/server/app/GameManagerShellCommand;->runListGameModes(Ljava/io/PrintWriter;)I

    move-result v1

    return v1

    .line 77
    :pswitch_60
    invoke-direct {p0, v0}, Lcom/android/server/app/GameManagerShellCommand;->runSetGameMode(Ljava/io/PrintWriter;)I

    move-result v1

    return v1

    .line 65
    :pswitch_65
    invoke-direct {p0, v0}, Lcom/android/server/app/GameManagerShellCommand;->runResetGameModeConfig(Ljava/io/PrintWriter;)I

    move-result v1

    return v1

    .line 62
    :pswitch_6a
    invoke-direct {p0, v0}, Lcom/android/server/app/GameManagerShellCommand;->runSetGameModeConfig(Ljava/io/PrintWriter;)I

    move-result v1
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_6e} :catch_1f

    return v1

    .line 88
    :goto_6f
    nop

    .line 89
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 91
    .end local v2    # "e":Ljava/lang/Exception;
    return v1

    nop

    :sswitch_data_86
    .sparse-switch
        -0x47fb04be -> :sswitch_42
        -0x2b7aaebf -> :sswitch_37
        0x1bc62 -> :sswitch_2c
        0x3339a3 -> :sswitch_21
        0x6761d4f -> :sswitch_14
    .end sparse-switch

    :pswitch_data_9c
    .packed-switch 0x0
        :pswitch_6a
        :pswitch_65
        :pswitch_60
        :pswitch_5b
        :pswitch_56
    .end packed-switch
.end method

.method public onHelp()V
    .registers 5

    .line 359
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 360
    .local v0, "pw":Ljava/io/PrintWriter;
    const-string v1, "Game manager (game) commands:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 361
    const-string v1, "  help"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 362
    const-string v1, "      Print this help text."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 363
    const-string v1, "  downscale"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 364
    const-string v1, "      Deprecated. Please use `custom` command."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 365
    const-string v1, "  list-configs <PACKAGE_NAME>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 366
    const-string v1, "      Lists the current intervention configs of an app."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 367
    const-string v1, "  list-modes <PACKAGE_NAME>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 368
    const-string v1, "      Lists the current selected and available game modes of an app."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 369
    const-string v1, "  mode [--user <USER_ID>] [1|2|3|4|standard|performance|battery|custom] <PACKAGE_NAME>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 371
    const-string v1, "      Set app to run in the specified game mode, if supported."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 372
    const-string v1, "      --user <USER_ID>: apply for the given user,"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 373
    const-string v2, "                        the current user is used when unspecified."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 374
    const-string v3, "  set [intervention configs] <PACKAGE_NAME>"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 375
    const-string v3, "      Set app to run at custom mode using provided intervention configs"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 376
    const-string v3, "      Intervention configs consists of:"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 377
    const-string v3, "      --downscale [0.3|0.35|0.4|0.45|0.5|0.55|0.6|0.65"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 378
    const-string v3, "                  |0.7|0.75|0.8|0.85|0.9|disable]: Set app to run at the"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 379
    const-string v3, "                                                   specified scaling ratio."

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 380
    const-string v3, "      --fps: Integer value to set app to run at the specified fps,"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 381
    const-string v3, "             if supported. 0 to disable."

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 382
    const-string v3, "  reset [--mode [2|3|performance|battery] --user <USER_ID>] <PACKAGE_NAME>"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 383
    const-string v3, "      Resets the game mode of the app to device configuration."

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 384
    const-string v3, "      This should only be used to reset any override to non custom game mode"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 385
    const-string v3, "      applied using the deprecated `set` command"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 386
    const-string v3, "      --mode [2|3|performance|battery]: apply for the given mode,"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 387
    const-string v3, "                                        resets all modes when unspecified."

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 388
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 389
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 390
    return-void
.end method
