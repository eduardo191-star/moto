.class Lcom/android/server/display/DisplayManagerShellCommand;
.super Landroid/os/ShellCommand;
.source "DisplayManagerShellCommand.java"


# static fields
.field private static final NOTIFICATION_TYPES:Ljava/lang/String; = "on-hotplug-error, on-link-training-failure, on-cable-dp-incapable"

.field private static final TAG:Ljava/lang/String; = "DisplayManagerShellCommand"


# instance fields
.field private final mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

.field private final mService:Lcom/android/server/display/DisplayManagerService;


# direct methods
.method public static synthetic $r8$lambda$-37GxgNP6jzlvD6iZNMa89gzUxQ(Ljava/util/List;Landroid/view/Display;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/display/DisplayManagerShellCommand;->lambda$getDisplays$0(Ljava/util/List;Landroid/view/Display;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$34gjrjKSt888m5B1uB5H-6iA5SA(I)[Landroid/view/Display;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->lambda$getDisplays$1(I)[Landroid/view/Display;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/display/DisplayManagerService;Lcom/android/server/display/feature/DisplayManagerFlags;)V
    .registers 3
    .param p1, "service"    # Lcom/android/server/display/DisplayManagerService;
    .param p2, "flags"    # Lcom/android/server/display/feature/DisplayManagerFlags;

    .line 49
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    .line 51
    iput-object p2, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    .line 52
    return-void
.end method

.method private cancelNotifications()I
    .registers 2

    .line 308
    iget-object v0, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayManagerService;->getDisplayNotificationManager()Lcom/android/server/display/notifications/DisplayNotificationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/display/notifications/DisplayNotificationManager;->cancelNotifications()V

    .line 309
    const/4 v0, 0x0

    return v0
.end method

.method private clearUserPreferredDisplayMode()I
    .registers 6

    .line 422
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 423
    .local v0, "displayIdText":Ljava/lang/String;
    const/4 v1, -0x1

    .line 424
    .local v1, "displayId":I
    if-eqz v0, :cond_19

    .line 426
    :try_start_7
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_b} :catch_d

    move v1, v2

    .line 430
    goto :goto_19

    .line 427
    :catch_d
    move-exception v2

    .line 428
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    const-string v4, "Error: invalid format of display ID"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 429
    const/4 v3, 0x1

    return v3

    .line 432
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :cond_19
    :goto_19
    iget-object v2, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lcom/android/server/display/DisplayManagerService;->setUserPreferredDisplayModeInternal(ILandroid/view/Display$Mode;)V

    .line 433
    const/4 v2, 0x0

    return v2
.end method

.method private getActiveDisplayModeAtStart()I
    .registers 9

    .line 459
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 460
    .local v0, "displayIdText":Ljava/lang/String;
    const/4 v1, 0x1

    if-nez v0, :cond_11

    .line 461
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const-string v3, "Error: no displayId specified"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 462
    return v1

    .line 466
    :cond_11
    :try_start_11
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_15
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_15} :catch_5c

    .line 470
    .local v1, "displayId":I
    nop

    .line 472
    iget-object v2, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v2, v1}, Lcom/android/server/display/DisplayManagerService;->getActiveDisplayModeAtStart(I)Landroid/view/Display$Mode;

    move-result-object v2

    .line 473
    .local v2, "mode":Landroid/view/Display$Mode;
    const/4 v3, 0x0

    if-nez v2, :cond_29

    .line 474
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v4

    const-string v5, "Boot display mode: null"

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 475
    return v3

    .line 477
    :cond_29
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Boot display mode: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 478
    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 477
    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 479
    return v3

    .line 467
    .end local v1    # "displayId":I
    .end local v2    # "mode":Landroid/view/Display$Mode;
    :catch_5c
    move-exception v2

    .line 468
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    const-string v4, "Error: invalid displayId"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 469
    return v1
.end method

.method private getDisplays()I
    .registers 13

    .line 191
    const-string v0, ""

    .local v0, "opt":Ljava/lang/String;
    const/4 v1, 0x0

    .line 192
    .local v1, "category":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    .line 194
    .local v2, "out":Ljava/io/PrintWriter;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 195
    .local v3, "displayTypeList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/4 v4, 0x0

    .local v4, "showIdsOnly":Z
    const/4 v5, 0x0

    .line 196
    .local v5, "filterByType":Z
    :goto_e
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v6

    move-object v0, v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v6, :cond_a9

    .line 197
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v6

    const/4 v9, -0x1

    sparse-switch v6, :sswitch_data_108

    :cond_1f
    goto :goto_65

    :sswitch_20
    const-string v6, "--type"

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f

    const/4 v7, 0x3

    goto :goto_66

    :sswitch_2a
    const-string v6, "--ids-only"

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f

    move v7, v8

    goto :goto_66

    :sswitch_34
    const-string v6, "--category"

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f

    const/4 v7, 0x5

    goto :goto_66

    :sswitch_3e
    const-string v6, "-t"

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f

    const/4 v7, 0x2

    goto :goto_66

    :sswitch_48
    const-string v6, "-i"

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f

    goto :goto_66

    :sswitch_51
    const-string v6, "-c"

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f

    const/4 v7, 0x4

    goto :goto_66

    :sswitch_5b
    const-string v6, ""

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f

    const/4 v7, 0x6

    goto :goto_66

    :goto_65
    move v7, v9

    :goto_66
    packed-switch v7, :pswitch_data_126

    .line 224
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Error: unknown option \'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 225
    return v8

    .line 222
    :pswitch_83
    goto :goto_a7

    .line 214
    :pswitch_84
    if-eqz v1, :cond_8c

    .line 215
    const-string v6, "Error: the category has been specified more than one time. Please select only one category."

    invoke-virtual {v2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 217
    return v8

    .line 219
    :cond_8c
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 220
    goto :goto_a7

    .line 204
    :pswitch_91
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v6

    .line 205
    .local v6, "requestedType":Ljava/lang/String;
    invoke-direct {p0, v6, v2}, Lcom/android/server/display/DisplayManagerShellCommand;->getType(Ljava/lang/String;Ljava/io/PrintWriter;)I

    move-result v7

    .line 206
    .local v7, "displayType":I
    if-ne v7, v9, :cond_9c

    .line 207
    return v8

    .line 209
    :cond_9c
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    const/4 v5, 0x1

    .line 211
    goto :goto_a7

    .line 200
    .end local v6    # "requestedType":Ljava/lang/String;
    .end local v7    # "displayType":I
    :pswitch_a5
    const/4 v4, 0x1

    .line 201
    nop

    .line 226
    :goto_a7
    goto/16 :goto_e

    .line 229
    :cond_a9
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v6

    .line 230
    .local v6, "lastCategoryArgument":Ljava/lang/String;
    if-eqz v6, :cond_b8

    .line 231
    if-eqz v1, :cond_b7

    .line 232
    const-string v7, "Error: the category has been specified both with the -c option and the positional argument. Please select only one category."

    invoke-virtual {v2, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 234
    return v8

    .line 236
    :cond_b7
    move-object v1, v6

    .line 239
    :cond_b8
    iget-object v8, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v8}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v8

    const-class v9, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/display/DisplayManager;

    .line 240
    .local v8, "dm":Landroid/hardware/display/DisplayManager;
    invoke-virtual {v8, v1}, Landroid/hardware/display/DisplayManager;->getDisplays(Ljava/lang/String;)[Landroid/view/Display;

    move-result-object v9

    .line 242
    .local v9, "displays":[Landroid/view/Display;
    if-eqz v5, :cond_e5

    .line 243
    invoke-static {v9}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v10

    new-instance v11, Lcom/android/server/display/DisplayManagerShellCommand$$ExternalSyntheticLambda0;

    invoke-direct {v11, v3}, Lcom/android/server/display/DisplayManagerShellCommand$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;)V

    invoke-interface {v10, v11}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v10

    new-instance v11, Lcom/android/server/display/DisplayManagerShellCommand$$ExternalSyntheticLambda1;

    invoke-direct {v11}, Lcom/android/server/display/DisplayManagerShellCommand$$ExternalSyntheticLambda1;-><init>()V

    .line 244
    invoke-interface {v10, v11}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v10

    move-object v9, v10

    check-cast v9, [Landroid/view/Display;

    .line 247
    :cond_e5
    if-nez v4, :cond_ec

    .line 248
    const-string v10, "Displays:"

    invoke-virtual {v2, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 250
    :cond_ec
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_ed
    array-length v11, v9

    if-ge v10, v11, :cond_105

    .line 251
    if-eqz v4, :cond_fd

    aget-object v11, v9, v10

    invoke-virtual {v11}, Landroid/view/Display;->getDisplayId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    goto :goto_ff

    :cond_fd
    aget-object v11, v9, v10

    :goto_ff
    invoke-virtual {v2, v11}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 250
    add-int/lit8 v10, v10, 0x1

    goto :goto_ed

    :cond_105
    nop

    .line 253
    .end local v10    # "i":I
    return v7

    nop

    :sswitch_data_108
    .sparse-switch
        0x0 -> :sswitch_5b
        0x5d6 -> :sswitch_51
        0x5dc -> :sswitch_48
        0x5e7 -> :sswitch_3e
        0x3f3229e -> :sswitch_34
        0xd268341 -> :sswitch_2a
        0x4f7ac4da -> :sswitch_20
    .end sparse-switch

    :pswitch_data_126
    .packed-switch 0x0
        :pswitch_a5
        :pswitch_a5
        :pswitch_91
        :pswitch_91
        :pswitch_84
        :pswitch_84
        :pswitch_83
    .end packed-switch
.end method

.method private getMatchContentFrameRateUserPreference()I
    .registers 6

    .line 511
    iget-object v0, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 512
    .local v0, "context":Landroid/content/Context;
    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    .line 513
    .local v1, "dm":Landroid/hardware/display/DisplayManager;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Match content frame rate type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 514
    invoke-virtual {v1}, Landroid/hardware/display/DisplayManager;->getMatchContentFrameRateUserPreference()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 513
    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 515
    const/4 v2, 0x0

    return v2
.end method

.method private getType(Ljava/lang/String;Ljava/io/PrintWriter;)I
    .registers 11
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "out"    # Ljava/io/PrintWriter;

    .line 257
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 258
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x5

    const/4 v6, 0x1

    const/4 v7, -0x1

    sparse-switch v0, :sswitch_data_76

    :cond_14
    goto :goto_51

    :sswitch_15
    const-string v0, "INTERNAL"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    move v0, v6

    goto :goto_52

    :sswitch_1f
    const-string v0, "VIRTUAL"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    move v0, v5

    goto :goto_52

    :sswitch_29
    const-string v0, "UNKNOWN"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    move v0, v4

    goto :goto_52

    :sswitch_33
    const-string v0, "WIFI"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    move v0, v3

    goto :goto_52

    :sswitch_3d
    const-string v0, "OVERLAY"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    move v0, v2

    goto :goto_52

    :sswitch_47
    const-string v0, "EXTERNAL"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    move v0, v1

    goto :goto_52

    :goto_51
    move v0, v7

    :goto_52
    packed-switch v0, :pswitch_data_90

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error: argument for display type should be one of \'UNKNOWN\', \'INTERNAL\', \'EXTERNAL\', \'WIFI\', \'OVERLAY\', \'VIRTUAL\', but got \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' instead."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 275
    return v7

    .line 270
    :pswitch_6f
    return v5

    .line 268
    :pswitch_70
    return v2

    .line 266
    :pswitch_71
    return v3

    .line 264
    :pswitch_72
    return v1

    .line 262
    :pswitch_73
    return v6

    .line 260
    :pswitch_74
    return v4

    nop

    :sswitch_data_76
    .sparse-switch
        -0x3de0ac35 -> :sswitch_47
        -0x16402fd0 -> :sswitch_3d
        0x28a715 -> :sswitch_33
        0x19d1382a -> :sswitch_29
        0x4694aaeb -> :sswitch_1f
        0x50a5b6bd -> :sswitch_15
    .end sparse-switch

    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_74
        :pswitch_73
        :pswitch_72
        :pswitch_71
        :pswitch_70
        :pswitch_6f
    .end packed-switch
.end method

.method private getUserDisabledHdrTypes()I
    .registers 7

    .line 542
    iget-object v0, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 543
    .local v0, "context":Landroid/content/Context;
    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    .line 544
    .local v1, "dm":Landroid/hardware/display/DisplayManager;
    invoke-virtual {v1}, Landroid/hardware/display/DisplayManager;->getUserDisabledHdrTypes()[I

    move-result-object v2

    .line 545
    .local v2, "userDisabledHdrTypes":[I
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "User disabled HDR types: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 545
    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 547
    const/4 v3, 0x0

    return v3
.end method

.method private getUserPreferredDisplayMode()I
    .registers 9

    .line 437
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 438
    .local v0, "displayIdText":Ljava/lang/String;
    const/4 v1, -0x1

    .line 439
    .local v1, "displayId":I
    if-eqz v0, :cond_19

    .line 441
    :try_start_7
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_b} :catch_d

    move v1, v2

    .line 445
    goto :goto_19

    .line 442
    :catch_d
    move-exception v2

    .line 443
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    const-string v4, "Error: invalid format of display ID"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 444
    const/4 v3, 0x1

    return v3

    .line 447
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :cond_19
    :goto_19
    iget-object v2, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v2, v1}, Lcom/android/server/display/DisplayManagerService;->getUserPreferredDisplayModeInternal(I)Landroid/view/Display$Mode;

    move-result-object v2

    .line 448
    .local v2, "mode":Landroid/view/Display$Mode;
    const/4 v3, 0x0

    if-nez v2, :cond_2c

    .line 449
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v4

    const-string v5, "User preferred display mode: null"

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 450
    return v3

    .line 453
    :cond_2c
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "User preferred display mode: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 453
    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 455
    return v3
.end method

.method private static synthetic lambda$getDisplays$0(Ljava/util/List;Landroid/view/Display;)Z
    .registers 3
    .param p0, "displayTypeList"    # Ljava/util/List;
    .param p1, "d"    # Landroid/view/Display;

    .line 243
    invoke-virtual {p1}, Landroid/view/Display;->getType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static synthetic lambda$getDisplays$1(I)[Landroid/view/Display;
    .registers 2
    .param p0, "x$0"    # I

    .line 244
    new-array v0, p0, [Landroid/view/Display;

    return-object v0
.end method

.method private requestDisplayPower(Z)I
    .registers 8
    .param p1, "enable"    # Z

    .line 601
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 602
    .local v0, "displayIdText":Ljava/lang/String;
    const/4 v1, 0x1

    if-nez v0, :cond_11

    .line 603
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const-string v3, "Error: no displayId specified"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 604
    return v1

    .line 608
    :cond_11
    :try_start_11
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_15
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_15} :catch_1d

    .line 612
    .local v1, "displayId":I
    nop

    .line 613
    iget-object v2, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v2, v1, p1}, Lcom/android/server/display/DisplayManagerService;->requestDisplayPower(IZ)Z

    .line 614
    const/4 v2, 0x0

    return v2

    .line 609
    .end local v1    # "displayId":I
    :catch_1d
    move-exception v2

    .line 610
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: invalid displayId: \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 611
    return v1
.end method

.method private resetBrightnessConfiguration()I
    .registers 2

    .line 335
    iget-object v0, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayManagerService;->resetBrightnessConfigurations()V

    .line 336
    const/4 v0, 0x0

    return v0
.end method

.method private setAmbientColorTemperatureOverride()I
    .registers 6

    .line 355
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 356
    .local v0, "cctText":Ljava/lang/String;
    const/4 v1, 0x1

    if-nez v0, :cond_11

    .line 357
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const-string v3, "Error: no cct specified"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 358
    return v1

    .line 362
    :cond_11
    :try_start_11
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1
    :try_end_15
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_15} :catch_1d

    .line 366
    .local v1, "cct":F
    nop

    .line 367
    iget-object v2, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v2, v1}, Lcom/android/server/display/DisplayManagerService;->setAmbientColorTemperatureOverride(F)V

    .line 368
    const/4 v2, 0x0

    return v2

    .line 363
    .end local v1    # "cct":F
    :catch_1d
    move-exception v2

    .line 364
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    const-string v4, "Error: cct should be a number"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 365
    return v1
.end method

.method private setAutoBrightnessLoggingEnabled(Z)I
    .registers 3
    .param p1, "enabled"    # Z

    .line 340
    iget-object v0, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v0, p1}, Lcom/android/server/display/DisplayManagerService;->setAutoBrightnessLoggingEnabled(Z)V

    .line 341
    const/4 v0, 0x0

    return v0
.end method

.method private setBrightness()I
    .registers 6

    .line 313
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 314
    .local v0, "brightnessText":Ljava/lang/String;
    const/4 v1, 0x1

    if-nez v0, :cond_11

    .line 315
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const-string v3, "Error: no brightness specified"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 316
    return v1

    .line 318
    :cond_11
    const/high16 v2, -0x40800000    # -1.0f

    .line 320
    .local v2, "brightness":F
    :try_start_13
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3
    :try_end_17
    .catch Ljava/lang/NumberFormatException; {:try_start_13 .. :try_end_17} :catch_19

    move v2, v3

    .line 322
    goto :goto_1a

    .line 321
    :catch_19
    move-exception v3

    .line 323
    :goto_1a
    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-ltz v3, :cond_25

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_26

    :cond_25
    goto :goto_39

    .line 328
    :cond_26
    iget-object v1, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 329
    .local v1, "context":Landroid/content/Context;
    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/display/DisplayManager;

    .line 330
    .local v3, "dm":Landroid/hardware/display/DisplayManager;
    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Landroid/hardware/display/DisplayManager;->setBrightness(IF)V

    .line 331
    return v4

    .line 324
    .end local v1    # "context":Landroid/content/Context;
    .end local v3    # "dm":Landroid/hardware/display/DisplayManager;
    :goto_39
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    const-string v4, "Error: brightness should be a number between 0 and 1"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 325
    return v1
.end method

.method private setDisplayEnabled(Z)I
    .registers 8
    .param p1, "enable"    # Z

    .line 579
    iget-object v0, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v0}, Lcom/android/server/display/feature/DisplayManagerFlags;->isConnectedDisplayManagementEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_13

    .line 580
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 581
    const-string v2, "Error: external display management is not available on this device."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 582
    return v1

    .line 584
    :cond_13
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 585
    .local v0, "displayIdText":Ljava/lang/String;
    if-nez v0, :cond_23

    .line 586
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const-string v3, "Error: no displayId specified"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 587
    return v1

    .line 591
    :cond_23
    :try_start_23
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_27
    .catch Ljava/lang/NumberFormatException; {:try_start_23 .. :try_end_27} :catch_2f

    .line 595
    .local v1, "displayId":I
    nop

    .line 596
    iget-object v2, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v2, v1, p1}, Lcom/android/server/display/DisplayManagerService;->enableConnectedDisplay(IZ)V

    .line 597
    const/4 v2, 0x0

    return v2

    .line 592
    .end local v1    # "displayId":I
    :catch_2f
    move-exception v2

    .line 593
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: invalid displayId: \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 594
    return v1
.end method

.method private setDisplayModeDirectorLoggingEnabled(Z)I
    .registers 3
    .param p1, "enabled"    # Z

    .line 350
    iget-object v0, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v0, p1}, Lcom/android/server/display/DisplayManagerService;->setDisplayModeDirectorLoggingEnabled(Z)V

    .line 351
    const/4 v0, 0x0

    return v0
.end method

.method private setDisplayWhiteBalanceLoggingEnabled(Z)I
    .registers 3
    .param p1, "enabled"    # Z

    .line 345
    iget-object v0, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v0, p1}, Lcom/android/server/display/DisplayManagerService;->setDisplayWhiteBalanceLoggingEnabled(Z)V

    .line 346
    const/4 v0, 0x0

    return v0
.end method

.method private setDockedAndIdle()I
    .registers 4

    .line 569
    iget-object v0, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/display/DisplayManagerService;->setDockedAndIdleEnabled(ZI)V

    .line 570
    return v2
.end method

.method private setMatchContentFrameRateUserPreference()I
    .registers 7

    .line 483
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 484
    .local v0, "matchContentFrameRatePrefText":Ljava/lang/String;
    const/4 v1, 0x1

    if-nez v0, :cond_11

    .line 485
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const-string v3, "Error: no matchContentFrameRatePref specified"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 486
    return v1

    .line 491
    :cond_11
    :try_start_11
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_15
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_15} :catch_3a

    .line 495
    .local v2, "matchContentFrameRatePreference":I
    nop

    .line 496
    if-gez v2, :cond_22

    .line 497
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    const-string v4, "Error: invalid value of matchContentFrameRatePreference"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 498
    return v1

    .line 501
    :cond_22
    iget-object v1, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 502
    .local v1, "context":Landroid/content/Context;
    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/display/DisplayManager;

    .line 504
    .local v3, "dm":Landroid/hardware/display/DisplayManager;
    nop

    .line 505
    invoke-direct {p0, v2}, Lcom/android/server/display/DisplayManagerShellCommand;->toRefreshRateSwitchingType(I)I

    move-result v4

    .line 506
    .local v4, "refreshRateSwitchingType":I
    invoke-virtual {v3, v4}, Landroid/hardware/display/DisplayManager;->setRefreshRateSwitchingType(I)V

    .line 507
    const/4 v5, 0x0

    return v5

    .line 492
    .end local v1    # "context":Landroid/content/Context;
    .end local v2    # "matchContentFrameRatePreference":I
    .end local v3    # "dm":Landroid/hardware/display/DisplayManager;
    .end local v4    # "refreshRateSwitchingType":I
    :catch_3a
    move-exception v2

    .line 493
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    const-string v4, "Error: invalid format of matchContentFrameRatePreference"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 494
    return v1
.end method

.method private setUserDisabledHdrTypes()I
    .registers 11

    .line 519
    invoke-virtual {p0}, Landroid/os/ShellCommand;->peekRemainingArgs()[Ljava/lang/String;

    move-result-object v0

    .line 520
    .local v0, "userDisabledHdrTypesText":[Ljava/lang/String;
    const/4 v1, 0x1

    if-nez v0, :cond_11

    .line 521
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const-string v3, "Error: no userDisabledHdrTypes specified"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 522
    return v1

    .line 525
    :cond_11
    array-length v2, v0

    new-array v2, v2, [I

    .line 527
    .local v2, "userDisabledHdrTypes":[I
    const/4 v3, 0x0

    .line 528
    .local v3, "index":I
    :try_start_15
    array-length v4, v0

    const/4 v5, 0x0

    move v6, v5

    :goto_18
    if-ge v6, v4, :cond_2a

    aget-object v7, v0, v6

    .line 529
    .local v7, "userDisabledHdrType":Ljava/lang/String;
    add-int/lit8 v8, v3, 0x1

    .end local v3    # "index":I
    .local v8, "index":I
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    aput v9, v2, v3
    :try_end_24
    .catch Ljava/lang/NumberFormatException; {:try_start_15 .. :try_end_24} :catch_28

    .line 528
    .end local v7    # "userDisabledHdrType":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    move v3, v8

    goto :goto_18

    .line 531
    .end local v8    # "index":I
    :catch_28
    move-exception v3

    goto :goto_3e

    .line 528
    .restart local v3    # "index":I
    :cond_2a
    nop

    .line 534
    .end local v3    # "index":I
    nop

    .line 535
    iget-object v1, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 536
    .local v1, "context":Landroid/content/Context;
    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/display/DisplayManager;

    .line 537
    .local v3, "dm":Landroid/hardware/display/DisplayManager;
    invoke-virtual {v3, v2}, Landroid/hardware/display/DisplayManager;->setUserDisabledHdrTypes([I)V

    .line 538
    return v5

    .line 531
    .end local v1    # "context":Landroid/content/Context;
    .end local v3    # "dm":Landroid/hardware/display/DisplayManager;
    :goto_3e
    nop

    .line 532
    .local v3, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v4

    const-string v5, "Error: invalid format of userDisabledHdrTypes"

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 533
    return v1
.end method

.method private setUserPreferredDisplayMode()I
    .registers 13

    .line 372
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 373
    .local v0, "widthText":Ljava/lang/String;
    const/4 v1, 0x1

    if-nez v0, :cond_11

    .line 374
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const-string v3, "Error: no width specified"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 375
    return v1

    .line 378
    :cond_11
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v2

    .line 379
    .local v2, "heightText":Ljava/lang/String;
    if-nez v2, :cond_21

    .line 380
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    const-string v4, "Error: no height specified"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 381
    return v1

    .line 384
    :cond_21
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v3

    .line 385
    .local v3, "refreshRateText":Ljava/lang/String;
    if-nez v3, :cond_31

    .line 386
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v4

    const-string v5, "Error: no refresh-rate specified"

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 387
    return v1

    .line 393
    :cond_31
    :try_start_31
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 394
    .local v4, "width":I
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 395
    .local v5, "height":I
    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6
    :try_end_3d
    .catch Ljava/lang/NumberFormatException; {:try_start_31 .. :try_end_3d} :catch_75

    .line 399
    .local v6, "refreshRate":F
    nop

    .line 400
    if-ltz v4, :cond_42

    if-gez v5, :cond_51

    :cond_42
    const/4 v7, 0x0

    cmpg-float v7, v6, v7

    if-gtz v7, :cond_51

    .line 401
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v7

    const-string v8, "Error: invalid value of resolution (width, height) and refresh rate"

    invoke-virtual {v7, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 403
    return v1

    .line 406
    :cond_51
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v7

    .line 407
    .local v7, "displayIdText":Ljava/lang/String;
    const/4 v8, -0x1

    .line 408
    .local v8, "displayId":I
    if-eqz v7, :cond_69

    .line 410
    :try_start_58
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_5c
    .catch Ljava/lang/NumberFormatException; {:try_start_58 .. :try_end_5c} :catch_5e

    move v8, v1

    .line 414
    goto :goto_69

    .line 411
    :catch_5e
    move-exception v9

    .line 412
    .local v9, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v10

    const-string v11, "Error: invalid format of display ID"

    invoke-virtual {v10, v11}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 413
    return v1

    .line 416
    .end local v9    # "e":Ljava/lang/NumberFormatException;
    :cond_69
    :goto_69
    iget-object v1, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    new-instance v9, Landroid/view/Display$Mode;

    invoke-direct {v9, v4, v5, v6}, Landroid/view/Display$Mode;-><init>(IIF)V

    invoke-virtual {v1, v8, v9}, Lcom/android/server/display/DisplayManagerService;->setUserPreferredDisplayModeInternal(ILandroid/view/Display$Mode;)V

    .line 418
    const/4 v1, 0x0

    return v1

    .line 396
    .end local v4    # "width":I
    .end local v5    # "height":I
    .end local v6    # "refreshRate":F
    .end local v7    # "displayIdText":Ljava/lang/String;
    .end local v8    # "displayId":I
    :catch_75
    move-exception v4

    .line 397
    .local v4, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v5

    const-string v6, "Error: invalid format of width, height or refresh rate"

    invoke-virtual {v5, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 398
    return v1
.end method

.method private showNotification()I
    .registers 6

    .line 280
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 281
    .local v0, "notificationType":Ljava/lang/String;
    const/4 v1, 0x1

    if-nez v0, :cond_11

    .line 282
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const-string v3, "Error: no notificationType specified, use one of: on-hotplug-error, on-link-training-failure, on-cable-dp-incapable"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 284
    return v1

    .line 287
    :cond_11
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    sparse-switch v2, :sswitch_data_82

    :cond_19
    goto :goto_3b

    :sswitch_1a
    const-string/jumbo v2, "on-link-training-failure"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    move v2, v1

    goto :goto_3c

    :sswitch_25
    const-string/jumbo v2, "on-hotplug-error"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    move v2, v3

    goto :goto_3c

    :sswitch_30
    const-string/jumbo v2, "on-cable-dp-incapable"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v2, 0x2

    goto :goto_3c

    :goto_3b
    const/4 v2, -0x1

    :goto_3c
    packed-switch v2, :pswitch_data_90

    .line 298
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error: unexpected notification type="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", use one of: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "on-hotplug-error, on-link-training-failure, on-cable-dp-incapable"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 301
    return v1

    .line 295
    :pswitch_63
    iget-object v1, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v1}, Lcom/android/server/display/DisplayManagerService;->getDisplayNotificationManager()Lcom/android/server/display/notifications/DisplayNotificationManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/display/notifications/DisplayNotificationManager;->onCableNotCapableDisplayPort()V

    .line 296
    goto :goto_81

    .line 292
    :pswitch_6d
    iget-object v1, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v1}, Lcom/android/server/display/DisplayManagerService;->getDisplayNotificationManager()Lcom/android/server/display/notifications/DisplayNotificationManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/display/notifications/DisplayNotificationManager;->onDisplayPortLinkTrainingFailure()V

    .line 293
    goto :goto_81

    .line 289
    :pswitch_77
    iget-object v1, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v1}, Lcom/android/server/display/DisplayManagerService;->getDisplayNotificationManager()Lcom/android/server/display/notifications/DisplayNotificationManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/display/notifications/DisplayNotificationManager;->onHotplugConnectionError()V

    .line 290
    nop

    .line 304
    :goto_81
    return v3

    :sswitch_data_82
    .sparse-switch
        -0x5062e25c -> :sswitch_30
        0x538035a8 -> :sswitch_25
        0x7712479c -> :sswitch_1a
    .end sparse-switch

    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_77
        :pswitch_6d
        :pswitch_63
    .end packed-switch
.end method

.method private toRefreshRateSwitchingType(I)I
    .registers 4
    .param p1, "matchContentFrameRateType"    # I

    .line 553
    packed-switch p1, :pswitch_data_22

    .line 562
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " is not a valid value of matchContentFrameRate type."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DisplayManagerShellCommand"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    const/4 v0, -0x1

    return v0

    .line 559
    :pswitch_1b
    const/4 v0, 0x2

    return v0

    .line 557
    :pswitch_1d
    const/4 v0, 0x1

    return v0

    .line 555
    :pswitch_1f
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_1f
        :pswitch_1d
        :pswitch_1b
    .end packed-switch
.end method

.method private unsetDockedAndIdle()I
    .registers 3

    .line 574
    iget-object v0, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mService:Lcom/android/server/display/DisplayManagerService;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/android/server/display/DisplayManagerService;->setDockedAndIdleEnabled(ZI)V

    .line 575
    return v1
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 6
    .param p1, "cmd"    # Ljava/lang/String;

    .line 56
    if-nez p1, :cond_7

    .line 57
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 59
    :cond_7
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 60
    .local v0, "pw":Ljava/io/PrintWriter;
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch v1, :sswitch_data_1d6

    :cond_14
    goto/16 :goto_14b

    :sswitch_16
    const-string v1, "dwb-logging-disable"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x7

    goto/16 :goto_14c

    :sswitch_21
    const-string v1, "clear-user-preferred-display-mode"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0xc

    goto/16 :goto_14c

    :sswitch_2d
    const-string/jumbo v1, "set-user-disabled-hdr-types"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x11

    goto/16 :goto_14c

    :sswitch_3a
    const-string v1, "dmd-logging-enable"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x8

    goto/16 :goto_14c

    :sswitch_46
    const-string v1, "dmd-logging-disable"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x9

    goto/16 :goto_14c

    :sswitch_52
    const-string/jumbo v1, "get-match-content-frame-rate-pref"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x10

    goto/16 :goto_14c

    :sswitch_5f
    const-string/jumbo v1, "set-brightness"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x2

    goto/16 :goto_14c

    :sswitch_6b
    const-string/jumbo v1, "set-match-content-frame-rate-pref"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0xf

    goto/16 :goto_14c

    :sswitch_78
    const-string/jumbo v1, "get-active-display-mode-at-start"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0xe

    goto/16 :goto_14c

    :sswitch_85
    const-string v1, "ab-logging-disable"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x5

    goto/16 :goto_14c

    :sswitch_90
    const-string/jumbo v1, "power-on"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x18

    goto/16 :goto_14c

    :sswitch_9d
    const-string v1, "dwb-set-cct"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0xa

    goto/16 :goto_14c

    :sswitch_a9
    const-string/jumbo v1, "power-off"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x19

    goto/16 :goto_14c

    :sswitch_b6
    const-string v1, "ab-logging-enable"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x4

    goto/16 :goto_14c

    :sswitch_c1
    const-string v1, "cancel-notifications"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    move v1, v3

    goto/16 :goto_14c

    :sswitch_cc
    const-string v1, "disable-display"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x17

    goto/16 :goto_14c

    :sswitch_d8
    const-string v1, "dock"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x14

    goto/16 :goto_14c

    :sswitch_e4
    const-string/jumbo v1, "show-notification"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    move v1, v2

    goto :goto_14c

    :sswitch_ef
    const-string/jumbo v1, "get-user-preferred-display-mode"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0xd

    goto :goto_14c

    :sswitch_fb
    const-string/jumbo v1, "set-user-preferred-display-mode"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0xb

    goto :goto_14c

    :sswitch_107
    const-string v1, "dwb-logging-enable"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x6

    goto :goto_14c

    :sswitch_111
    const-string/jumbo v1, "undock"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x15

    goto :goto_14c

    :sswitch_11d
    const-string/jumbo v1, "get-user-disabled-hdr-types"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x12

    goto :goto_14c

    :sswitch_129
    const-string v1, "enable-display"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x16

    goto :goto_14c

    :sswitch_134
    const-string/jumbo v1, "get-displays"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x13

    goto :goto_14c

    :sswitch_140
    const-string/jumbo v1, "reset-brightness-configuration"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x3

    goto :goto_14c

    :goto_14b
    const/4 v1, -0x1

    :goto_14c
    packed-switch v1, :pswitch_data_240

    .line 114
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 112
    :pswitch_154
    invoke-direct {p0, v2}, Lcom/android/server/display/DisplayManagerShellCommand;->requestDisplayPower(Z)I

    move-result v1

    return v1

    .line 110
    :pswitch_159
    invoke-direct {p0, v3}, Lcom/android/server/display/DisplayManagerShellCommand;->requestDisplayPower(Z)I

    move-result v1

    return v1

    .line 108
    :pswitch_15e
    invoke-direct {p0, v2}, Lcom/android/server/display/DisplayManagerShellCommand;->setDisplayEnabled(Z)I

    move-result v1

    return v1

    .line 106
    :pswitch_163
    invoke-direct {p0, v3}, Lcom/android/server/display/DisplayManagerShellCommand;->setDisplayEnabled(Z)I

    move-result v1

    return v1

    .line 104
    :pswitch_168
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->unsetDockedAndIdle()I

    move-result v1

    return v1

    .line 102
    :pswitch_16d
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->setDockedAndIdle()I

    move-result v1

    return v1

    .line 100
    :pswitch_172
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->getDisplays()I

    move-result v1

    return v1

    .line 98
    :pswitch_177
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->getUserDisabledHdrTypes()I

    move-result v1

    return v1

    .line 96
    :pswitch_17c
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->setUserDisabledHdrTypes()I

    move-result v1

    return v1

    .line 94
    :pswitch_181
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->getMatchContentFrameRateUserPreference()I

    move-result v1

    return v1

    .line 92
    :pswitch_186
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->setMatchContentFrameRateUserPreference()I

    move-result v1

    return v1

    .line 90
    :pswitch_18b
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->getActiveDisplayModeAtStart()I

    move-result v1

    return v1

    .line 88
    :pswitch_190
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->getUserPreferredDisplayMode()I

    move-result v1

    return v1

    .line 86
    :pswitch_195
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->clearUserPreferredDisplayMode()I

    move-result v1

    return v1

    .line 84
    :pswitch_19a
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->setUserPreferredDisplayMode()I

    move-result v1

    return v1

    .line 82
    :pswitch_19f
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->setAmbientColorTemperatureOverride()I

    move-result v1

    return v1

    .line 80
    :pswitch_1a4
    invoke-direct {p0, v2}, Lcom/android/server/display/DisplayManagerShellCommand;->setDisplayModeDirectorLoggingEnabled(Z)I

    move-result v1

    return v1

    .line 78
    :pswitch_1a9
    invoke-direct {p0, v3}, Lcom/android/server/display/DisplayManagerShellCommand;->setDisplayModeDirectorLoggingEnabled(Z)I

    move-result v1

    return v1

    .line 76
    :pswitch_1ae
    invoke-direct {p0, v2}, Lcom/android/server/display/DisplayManagerShellCommand;->setDisplayWhiteBalanceLoggingEnabled(Z)I

    move-result v1

    return v1

    .line 74
    :pswitch_1b3
    invoke-direct {p0, v3}, Lcom/android/server/display/DisplayManagerShellCommand;->setDisplayWhiteBalanceLoggingEnabled(Z)I

    move-result v1

    return v1

    .line 72
    :pswitch_1b8
    invoke-direct {p0, v2}, Lcom/android/server/display/DisplayManagerShellCommand;->setAutoBrightnessLoggingEnabled(Z)I

    move-result v1

    return v1

    .line 70
    :pswitch_1bd
    invoke-direct {p0, v3}, Lcom/android/server/display/DisplayManagerShellCommand;->setAutoBrightnessLoggingEnabled(Z)I

    move-result v1

    return v1

    .line 68
    :pswitch_1c2
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->resetBrightnessConfiguration()I

    move-result v1

    return v1

    .line 66
    :pswitch_1c7
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->setBrightness()I

    move-result v1

    return v1

    .line 64
    :pswitch_1cc
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->cancelNotifications()I

    move-result v1

    return v1

    .line 62
    :pswitch_1d1
    invoke-direct {p0}, Lcom/android/server/display/DisplayManagerShellCommand;->showNotification()I

    move-result v1

    return v1

    :sswitch_data_1d6
    .sparse-switch
        -0x59bb9cc8 -> :sswitch_140
        -0x56ff2b78 -> :sswitch_134
        -0x49211188 -> :sswitch_129
        -0x3cdc7364 -> :sswitch_11d
        -0x321bc3b4 -> :sswitch_111
        -0x2b98d0f1 -> :sswitch_107
        -0x28f4f10f -> :sswitch_fb
        -0x23de541b -> :sswitch_ef
        -0x1bb0aa45 -> :sswitch_e4
        0x2f2233 -> :sswitch_d8
        0x9ab6dd -> :sswitch_cc
        0x107556d5 -> :sswitch_c1
        0x1cd1c6dd -> :sswitch_b6
        0x324ea0a7 -> :sswitch_a9
        0x327f7a8b -> :sswitch_9d
        0x332bd3a7 -> :sswitch_90
        0x40f5acce -> :sswitch_85
        0x4b6a78f7 -> :sswitch_78
        0x552bd509 -> :sswitch_6b
        0x5fa7aa9c -> :sswitch_5f
        0x6f0f04fd -> :sswitch_52
        0x6fae31a8 -> :sswitch_46
        0x70e83ec3 -> :sswitch_3a
        0x72f055a8 -> :sswitch_2d
        0x7bc64a5c -> :sswitch_21
        0x7c0d4adc -> :sswitch_16
    .end sparse-switch

    :pswitch_data_240
    .packed-switch 0x0
        :pswitch_1d1
        :pswitch_1cc
        :pswitch_1c7
        :pswitch_1c2
        :pswitch_1bd
        :pswitch_1b8
        :pswitch_1b3
        :pswitch_1ae
        :pswitch_1a9
        :pswitch_1a4
        :pswitch_19f
        :pswitch_19a
        :pswitch_195
        :pswitch_190
        :pswitch_18b
        :pswitch_186
        :pswitch_181
        :pswitch_17c
        :pswitch_177
        :pswitch_172
        :pswitch_16d
        :pswitch_168
        :pswitch_163
        :pswitch_15e
        :pswitch_159
        :pswitch_154
    .end packed-switch
.end method

.method public onHelp()V
    .registers 3

    .line 120
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 121
    .local v0, "pw":Ljava/io/PrintWriter;
    const-string v1, "Display manager commands:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 122
    const-string v1, "  help"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 123
    const-string v1, "    Print this help text."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 124
    invoke-virtual {v0}, Ljava/io/PrintWriter;->println()V

    .line 125
    const-string v1, "  show-notification NOTIFICATION_TYPE"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 126
    const-string v1, "    Show notification for one of the following types: on-hotplug-error, on-link-training-failure, on-cable-dp-incapable"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 127
    const-string v1, "  cancel-notifications"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 128
    const-string v1, "    Cancel notifications."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 129
    const-string v1, "  set-brightness BRIGHTNESS"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 130
    const-string v1, "    Sets the current brightness to BRIGHTNESS (a number between 0 and 1)."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 131
    const-string v1, "  reset-brightness-configuration"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 132
    const-string v1, "    Reset the brightness to its default configuration."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 133
    const-string v1, "  ab-logging-enable"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 134
    const-string v1, "    Enable auto-brightness logging."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 135
    const-string v1, "  ab-logging-disable"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 136
    const-string v1, "    Disable auto-brightness logging."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 137
    const-string v1, "  dwb-logging-enable"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 138
    const-string v1, "    Enable display white-balance logging."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 139
    const-string v1, "  dwb-logging-disable"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 140
    const-string v1, "    Disable display white-balance logging."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 141
    const-string v1, "  dmd-logging-enable"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 142
    const-string v1, "    Enable display mode director logging."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 143
    const-string v1, "  dmd-logging-disable"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 144
    const-string v1, "    Disable display mode director logging."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 145
    const-string v1, "  dwb-set-cct CCT"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 146
    const-string v1, "    Sets the ambient color temperature override to CCT (use -1 to disable)."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 147
    const-string v1, "  set-user-preferred-display-mode WIDTH HEIGHT REFRESH-RATE DISPLAY_ID (optional)"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 149
    const-string v1, "    Sets the user preferred display mode which has fields WIDTH, HEIGHT and REFRESH-RATE. If DISPLAY_ID is passed, the mode change is applied to displaywith id = DISPLAY_ID, else mode change is applied globally."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 152
    const-string v1, "  clear-user-preferred-display-mode DISPLAY_ID (optional)"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 153
    const-string v1, "    Clears the user preferred display mode. If DISPLAY_ID is passed, the mode is cleared for  display with id = DISPLAY_ID, else mode is cleared globally."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 155
    const-string v1, "  get-user-preferred-display-mode DISPLAY_ID (optional)"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 156
    const-string v1, "    Returns the user preferred display mode or null if no mode is set by user.If DISPLAY_ID is passed, the mode for display with id = DISPLAY_ID is returned, else global display mode is returned."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 159
    const-string v1, "  get-active-display-mode-at-start DISPLAY_ID"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 160
    const-string v1, "    Returns the display mode which was found at boot time of display with id = DISPLAY_ID"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 162
    const-string v1, "  set-match-content-frame-rate-pref PREFERENCE"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 163
    const-string v1, "    Sets the match content frame rate preference as PREFERENCE "

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 164
    const-string v1, "  get-match-content-frame-rate-pref"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 165
    const-string v1, "    Returns the match content frame rate preference"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 166
    const-string v1, "  set-user-disabled-hdr-types TYPES..."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 167
    const-string v1, "    Sets the user disabled HDR types as TYPES"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 168
    const-string v1, "  get-user-disabled-hdr-types"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 169
    const-string v1, "    Returns the user disabled HDR types"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 170
    const-string v1, "  get-displays [-c|--category CATEGORY] [-i|--ids-only] [-t|--type TYPE]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 171
    const-string v1, "    [CATEGORY]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 172
    const-string v1, "    Returns the current displays. Can specify string category among"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 173
    const-string v1, "    DisplayManager.DISPLAY_CATEGORY_*; must use the actual string value."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 174
    const-string v1, "    Can choose to print only the ids of the displays. Can filter by"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 175
    const-string v1, "    display types. For example, \'--type external\'"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 176
    const-string v1, "  dock"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 177
    const-string v1, "    Sets brightness to docked + idle screen brightness mode"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 178
    const-string v1, "  undock"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 179
    const-string v1, "    Sets brightness to active (normal) screen brightness mode"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 180
    iget-object v1, p0, Lcom/android/server/display/DisplayManagerShellCommand;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v1}, Lcom/android/server/display/feature/DisplayManagerFlags;->isConnectedDisplayManagementEnabled()Z

    move-result v1

    if-eqz v1, :cond_122

    .line 181
    const-string v1, "  enable-display DISPLAY_ID"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 182
    const-string v1, "    Enable the DISPLAY_ID. Only possible if this is a connected display."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 183
    const-string v1, "  disable-display DISPLAY_ID"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 184
    const-string v1, "    Disable the DISPLAY_ID. Only possible if this is a connected display."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 186
    :cond_122
    invoke-virtual {v0}, Ljava/io/PrintWriter;->println()V

    .line 187
    const-string v1, ""

    invoke-static {v0, v1}, Landroid/content/Intent;->printIntentArgsHelp(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 188
    return-void
.end method
