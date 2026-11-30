.class public Lcom/android/server/biometrics/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BiometricUtils"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static authenticatorStatusToBiometricConstant(I)I
    .registers 2
    .param p0, "status"    # I

    .line 343
    packed-switch p0, :pswitch_data_1c

    .line 371
    :pswitch_3
    const/4 v0, 0x1

    return v0

    .line 366
    :pswitch_5
    const/16 v0, 0x12

    return v0

    .line 364
    :pswitch_8
    const/16 v0, 0x9

    return v0

    .line 361
    :pswitch_b
    const/4 v0, 0x7

    return v0

    .line 358
    :pswitch_d
    const/16 v0, 0xe

    return v0

    .line 355
    :pswitch_10
    const/16 v0, 0xb

    return v0

    .line 352
    :pswitch_13
    const/16 v0, 0xf

    return v0

    .line 346
    :pswitch_16
    const/16 v0, 0xc

    return v0

    .line 349
    :pswitch_19
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_19
        :pswitch_16
        :pswitch_3
        :pswitch_16
        :pswitch_13
        :pswitch_3
        :pswitch_10
        :pswitch_3
        :pswitch_d
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static authenticatorStrengthToPropertyStrength(I)I
    .registers 4
    .param p0, "strength"    # I

    .line 552
    sparse-switch p0, :sswitch_data_20

    .line 560
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown strength: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 554
    :sswitch_1a
    const/4 v0, 0x0

    return v0

    .line 556
    :sswitch_1c
    const/4 v0, 0x1

    return v0

    .line 558
    :sswitch_1e
    const/4 v0, 0x2

    return v0

    :sswitch_data_20
    .sparse-switch
        0xf -> :sswitch_1e
        0xff -> :sswitch_1c
        0xfff -> :sswitch_1a
    .end sparse-switch
.end method

.method static biometricConstantsToBiometricManager(I)I
    .registers 3
    .param p0, "biometricConstantsCode"    # I

    .line 282
    sparse-switch p0, :sswitch_data_2e

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unhandled result code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BiometricService"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    const/4 v0, 0x1

    .local v0, "biometricManagerCode":I
    goto :goto_2c

    .line 304
    .end local v0    # "biometricManagerCode":I
    :sswitch_1b
    const/4 v0, 0x1

    .line 305
    .restart local v0    # "biometricManagerCode":I
    goto :goto_2c

    .line 297
    .end local v0    # "biometricManagerCode":I
    :sswitch_1d
    const/16 v0, 0xf

    .line 298
    .restart local v0    # "biometricManagerCode":I
    goto :goto_2c

    .line 294
    .end local v0    # "biometricManagerCode":I
    :sswitch_20
    const/16 v0, 0xc

    .line 295
    .restart local v0    # "biometricManagerCode":I
    goto :goto_2c

    .line 288
    .end local v0    # "biometricManagerCode":I
    :sswitch_23
    const/16 v0, 0xb

    .line 289
    .restart local v0    # "biometricManagerCode":I
    goto :goto_2c

    .line 301
    .end local v0    # "biometricManagerCode":I
    :sswitch_26
    const/4 v0, 0x0

    .line 302
    .restart local v0    # "biometricManagerCode":I
    goto :goto_2c

    .line 291
    .end local v0    # "biometricManagerCode":I
    :sswitch_28
    const/4 v0, 0x1

    .line 292
    .restart local v0    # "biometricManagerCode":I
    goto :goto_2c

    .line 284
    .end local v0    # "biometricManagerCode":I
    :sswitch_2a
    const/4 v0, 0x0

    .line 285
    .restart local v0    # "biometricManagerCode":I
    nop

    .line 311
    :goto_2c
    return v0

    nop

    :sswitch_data_2e
    .sparse-switch
        0x0 -> :sswitch_2a
        0x1 -> :sswitch_28
        0x7 -> :sswitch_26
        0x9 -> :sswitch_26
        0xb -> :sswitch_23
        0xc -> :sswitch_20
        0xe -> :sswitch_23
        0xf -> :sswitch_1d
        0x12 -> :sswitch_1b
    .end sparse-switch
.end method

.method public static checkPermission(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "permission"    # Ljava/lang/String;

    .line 408
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Must have "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " permission."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    return-void
.end method

.method public static checkPermissionOrShell(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "permission"    # Ljava/lang/String;

    .line 400
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x7d0

    if-ne v0, v1, :cond_9

    .line 401
    return-void

    .line 403
    :cond_9
    invoke-static {p0, p1}, Lcom/android/server/biometrics/Utils;->checkPermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 404
    return-void
.end method

.method static combineAuthenticatorBundles(Landroid/hardware/biometrics/PromptInfo;)V
    .registers 3
    .param p0, "promptInfo"    # Landroid/hardware/biometrics/PromptInfo;

    .line 117
    invoke-virtual {p0}, Landroid/hardware/biometrics/PromptInfo;->isDeviceCredentialAllowed()Z

    move-result v0

    .line 118
    .local v0, "deviceCredentialAllowed":Z
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/PromptInfo;->setDeviceCredentialAllowed(Z)V

    .line 121
    invoke-virtual {p0}, Landroid/hardware/biometrics/PromptInfo;->getAuthenticators()I

    move-result v1

    if-eqz v1, :cond_13

    .line 123
    invoke-virtual {p0}, Landroid/hardware/biometrics/PromptInfo;->getAuthenticators()I

    move-result v1

    .local v1, "authenticators":I
    goto :goto_1c

    .line 126
    .end local v1    # "authenticators":I
    :cond_13
    if-eqz v0, :cond_19

    .line 127
    const v1, 0x80ff

    goto :goto_1b

    .line 128
    :cond_19
    const/16 v1, 0xff

    :goto_1b
    nop

    .line 131
    .restart local v1    # "authenticators":I
    :goto_1c
    invoke-virtual {p0, v1}, Landroid/hardware/biometrics/PromptInfo;->setAuthenticators(I)V

    .line 132
    return-void
.end method

.method private static containsFlag(II)Z
    .registers 3
    .param p0, "haystack"    # I
    .param p1, "needle"    # I

    .line 512
    and-int v0, p0, p1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method static getAuthenticationTypeForResult(I)I
    .registers 4
    .param p0, "reason"    # I

    .line 327
    sparse-switch p0, :sswitch_data_1e

    .line 336
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported dismissal reason: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 329
    :sswitch_1a
    const/4 v0, 0x1

    return v0

    .line 333
    :sswitch_1c
    const/4 v0, 0x2

    return v0

    :sswitch_data_1e
    .sparse-switch
        0x1 -> :sswitch_1c
        0x4 -> :sswitch_1c
        0x7 -> :sswitch_1a
    .end sparse-switch
.end method

.method public static getClientName(Lcom/android/server/biometrics/sensors/BaseClientMonitor;)Ljava/lang/String;
    .registers 2
    .param p0, "client"    # Lcom/android/server/biometrics/sensors/BaseClientMonitor;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 508
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_b
    const-string/jumbo v0, "null"

    :goto_e
    return-object v0
.end method

.method public static getCurrentStrength(I)I
    .registers 5
    .param p0, "sensorId"    # I

    .line 453
    nop

    .line 454
    const-string v0, "biometric"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 453
    invoke-static {v0}, Landroid/hardware/biometrics/IBiometricService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/biometrics/IBiometricService;

    move-result-object v0

    .line 456
    .local v0, "service":Landroid/hardware/biometrics/IBiometricService;
    :try_start_b
    invoke-interface {v0, p0}, Landroid/hardware/biometrics/IBiometricService;->getCurrentStrength(I)I

    move-result v1
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_f} :catch_10

    return v1

    .line 457
    :catch_10
    move-exception v1

    .line 458
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "BiometricUtils"

    const-string v3, "RemoteException"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 459
    const/4 v2, 0x0

    return v2
.end method

.method static getPublicBiometricStrength(I)I
    .registers 2
    .param p0, "authenticators"    # I

    .line 159
    and-int/lit16 v0, p0, 0xff

    return v0
.end method

.method static getPublicBiometricStrength(Landroid/hardware/biometrics/PromptInfo;)I
    .registers 2
    .param p0, "promptInfo"    # Landroid/hardware/biometrics/PromptInfo;

    .line 170
    invoke-virtual {p0}, Landroid/hardware/biometrics/PromptInfo;->getAuthenticators()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/biometrics/Utils;->getPublicBiometricStrength(I)I

    move-result v0

    return v0
.end method

.method private static hasInternalPermission(Landroid/content/Context;)Z
    .registers 2
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 503
    const-string v0, "android.permission.USE_BIOMETRIC_INTERNAL"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public static isAtLeastStrength(II)Z
    .registers 6
    .param p0, "sensorStrength"    # I
    .param p1, "requestedStrength"    # I

    .line 202
    and-int/lit16 p0, p0, 0x7fff

    .line 205
    not-int v0, p1

    and-int/2addr v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 206
    return v1

    .line 209
    :cond_8
    const/4 v0, 0x1

    .line 210
    .local v0, "i":I
    :goto_9
    if-gt v0, p1, :cond_14

    .line 211
    const/4 v2, 0x1

    if-ne v0, p0, :cond_f

    .line 212
    return v2

    .line 210
    :cond_f
    shl-int/lit8 v3, v0, 0x1

    or-int/lit8 v0, v3, 0x1

    goto :goto_9

    :cond_14
    nop

    .line 216
    .end local v0    # "i":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown sensorStrength: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", requestedStrength: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "BiometricService"

    invoke-static {v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    return v1
.end method

.method public static isBackground(Ljava/lang/String;)Z
    .registers 10
    .param p0, "clientPackage"    # Ljava/lang/String;

    .line 587
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Checking if the authenticating is in background, clientPackage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BiometricUtils"

    invoke-static {v1, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 590
    invoke-static {}, Landroid/app/ActivityTaskManager;->getInstance()Landroid/app/ActivityTaskManager;

    move-result-object v0

    const v2, 0x7fffffff

    invoke-virtual {v0, v2}, Landroid/app/ActivityTaskManager;->getTasks(I)Ljava/util/List;

    move-result-object v0

    .line 592
    .local v0, "tasks":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningTaskInfo;>;"
    const/4 v2, 0x1

    if-eqz v0, :cond_2a

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2b

    :cond_2a
    goto :goto_73

    .line 597
    :cond_2b
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_72

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager$RunningTaskInfo;

    .line 598
    .local v4, "taskInfo":Landroid/app/ActivityManager$RunningTaskInfo;
    iget-object v5, v4, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    .line 599
    .local v5, "topActivity":Landroid/content/ComponentName;
    if-eqz v5, :cond_71

    .line 600
    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 601
    .local v6, "topPackage":Ljava/lang/String;
    invoke-virtual {v6, p0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_51

    invoke-virtual {v4}, Landroid/app/ActivityManager$RunningTaskInfo;->isVisible()Z

    move-result v7

    if-eqz v7, :cond_51

    .line 602
    const/4 v1, 0x0

    return v1

    .line 604
    :cond_51
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Running task, top: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", isVisible: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 605
    invoke-virtual {v4}, Landroid/app/ActivityManager$RunningTaskInfo;->isVisible()Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 604
    invoke-static {v1, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 608
    .end local v4    # "taskInfo":Landroid/app/ActivityManager$RunningTaskInfo;
    .end local v5    # "topActivity":Landroid/content/ComponentName;
    .end local v6    # "topPackage":Ljava/lang/String;
    :cond_71
    goto :goto_2f

    .line 610
    :cond_72
    return v2

    .line 593
    :goto_73
    const-string v3, "No running tasks reported"

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    return v2
.end method

.method static isBiometricRequested(I)Z
    .registers 2
    .param p0, "authenticators"    # I

    .line 180
    invoke-static {p0}, Lcom/android/server/biometrics/Utils;->getPublicBiometricStrength(I)I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static isBiometricRequested(Landroid/hardware/biometrics/PromptInfo;)Z
    .registers 2
    .param p0, "promptInfo"    # Landroid/hardware/biometrics/PromptInfo;

    .line 191
    invoke-static {p0}, Lcom/android/server/biometrics/Utils;->getPublicBiometricStrength(Landroid/hardware/biometrics/PromptInfo;)I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static isConfirmationSupported(I)Z
    .registers 2
    .param p0, "modality"    # I

    .line 376
    sparse-switch p0, :sswitch_data_8

    .line 381
    const/4 v0, 0x0

    return v0

    .line 379
    :sswitch_5
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_8
    .sparse-switch
        0x4 -> :sswitch_5
        0x8 -> :sswitch_5
    .end sparse-switch
.end method

.method static isCredentialRequested(I)Z
    .registers 2
    .param p0, "authenticators"    # I

    .line 139
    const v0, 0x8000

    and-int/2addr v0, p0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static isCredentialRequested(Landroid/hardware/biometrics/PromptInfo;)Z
    .registers 2
    .param p0, "promptInfo"    # Landroid/hardware/biometrics/PromptInfo;

    .line 148
    invoke-virtual {p0}, Landroid/hardware/biometrics/PromptInfo;->getAuthenticators()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/biometrics/Utils;->isCredentialRequested(I)Z

    move-result v0

    return v0
.end method

.method public static isCurrentUserOrProfile(Landroid/content/Context;I)Z
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "userId"    # I

    .line 413
    invoke-static {p0}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v0

    .line 414
    .local v0, "um":Landroid/os/UserManager;
    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 415
    const-string v2, "BiometricUtils"

    const-string v3, "Unable to get UserManager"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    return v1

    .line 419
    :cond_f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 422
    .local v2, "token":J
    :try_start_13
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/os/UserManager;->getEnabledProfileIds(I)[I

    move-result-object v4

    array-length v5, v4

    move v6, v1

    :goto_1d
    if-ge v6, v5, :cond_2f

    aget v7, v4, v6
    :try_end_21
    .catchall {:try_start_13 .. :try_end_21} :catchall_2d

    .line 423
    .local v7, "profileId":I
    if-ne v7, p1, :cond_29

    .line 424
    nop

    .line 428
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 424
    const/4 v1, 0x1

    return v1

    .line 423
    :cond_29
    nop

    .line 422
    .end local v7    # "profileId":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_1d

    .line 428
    :catchall_2d
    move-exception v1

    goto :goto_34

    :cond_2f
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 429
    nop

    .line 431
    return v1

    .line 428
    :goto_34
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 429
    throw v1
.end method

.method public static isDebugEnabled(Landroid/content/Context;I)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "targetUserId"    # I

    .line 76
    const/16 v0, -0x2710

    const/4 v1, 0x0

    if-ne p1, v0, :cond_6

    .line 77
    return v1

    .line 80
    :cond_6
    sget-boolean v0, Landroid/os/Build;->IS_ENG:Z

    if-nez v0, :cond_f

    sget-boolean v0, Landroid/os/Build;->IS_USERDEBUG:Z

    if-nez v0, :cond_f

    .line 81
    return v1

    .line 84
    :cond_f
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "biometric_debug_enabled"

    invoke-static {v0, v2, v1, p1}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-nez v0, :cond_1c

    .line 87
    return v1

    .line 89
    :cond_1c
    const/4 v0, 0x1

    return v0
.end method

.method public static isFaceVirtualEnabled(Landroid/content/Context;)Z
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 104
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    .line 105
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "biometric_face_virtual_enabled"

    const/4 v3, -0x2

    invoke-static {v0, v2, v1, v3}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_21

    .line 107
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "biometric_virtual_enabled"

    invoke-static {v0, v4, v1, v3}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-ne v0, v2, :cond_23

    :cond_21
    move v1, v2

    goto :goto_24

    :cond_23
    nop

    .line 104
    :goto_24
    return v1
.end method

.method public static isFingerprintVirtualEnabled(Landroid/content/Context;)Z
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 94
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    .line 95
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "biometric_fingerprint_virtual_enabled"

    const/4 v3, -0x2

    invoke-static {v0, v2, v1, v3}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_21

    .line 98
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "biometric_virtual_enabled"

    invoke-static {v0, v4, v1, v3}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-ne v0, v2, :cond_23

    :cond_21
    move v1, v2

    goto :goto_24

    :cond_23
    nop

    .line 94
    :goto_24
    return v1
.end method

.method public static isForeground(II)Z
    .registers 9
    .param p0, "callingUid"    # I
    .param p1, "callingPid"    # I

    .line 527
    const-string v0, "BiometricUtils"

    :try_start_2
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/app/IActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v1

    .line 528
    .local v1, "procs":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    const/4 v2, 0x1

    if-nez v1, :cond_15

    .line 529
    const-string v3, "No running app processes found, defaulting to true"

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    return v2

    .line 540
    .end local v1    # "procs":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    :catch_13
    move-exception v1

    goto :goto_36

    .line 533
    .restart local v1    # "procs":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    :cond_15
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_16
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_34

    .line 534
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 535
    .local v4, "proc":Landroid/app/ActivityManager$RunningAppProcessInfo;
    iget v5, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    if-ne v5, p1, :cond_31

    iget v5, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->uid:I

    if-ne v5, p0, :cond_31

    iget v5, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2c} :catch_13

    const/16 v6, 0x7d

    if-gt v5, v6, :cond_31

    .line 537
    return v2

    .line 533
    .end local v4    # "proc":Landroid/app/ActivityManager$RunningAppProcessInfo;
    :cond_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_34
    nop

    .line 542
    .end local v1    # "procs":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    .end local v3    # "i":I
    goto :goto_3c

    .line 540
    :goto_36
    nop

    .line 541
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "am.getRunningAppProcesses() failed"

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_3c
    const/4 v0, 0x0

    return v0
.end method

.method public static isKeyguard(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "clientPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 471
    invoke-static {p0}, Lcom/android/server/biometrics/Utils;->hasInternalPermission(Landroid/content/Context;)Z

    move-result v0

    .line 472
    .local v0, "hasPermission":Z
    nop

    .line 473
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x104027c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 472
    invoke-static {v1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    .line 474
    .local v1, "keyguardComponent":Landroid/content/ComponentName;
    if-eqz v1, :cond_1b

    .line 475
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x0

    .line 476
    .local v2, "keyguardPackage":Ljava/lang/String;
    :goto_1c
    if-eqz v0, :cond_28

    if-eqz v2, :cond_28

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    const/4 v3, 0x1

    goto :goto_29

    :cond_28
    const/4 v3, 0x0

    :goto_29
    return v3
.end method

.method public static isSettings(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "clientPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 499
    invoke-static {p0}, Lcom/android/server/biometrics/Utils;->hasInternalPermission(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "com.android.settings"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static isStrongBiometric(I)Z
    .registers 5
    .param p0, "sensorId"    # I

    .line 435
    nop

    .line 436
    const-string v0, "biometric"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 435
    invoke-static {v0}, Landroid/hardware/biometrics/IBiometricService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/biometrics/IBiometricService;

    move-result-object v0

    .line 438
    .local v0, "service":Landroid/hardware/biometrics/IBiometricService;
    :try_start_b
    invoke-interface {v0, p0}, Landroid/hardware/biometrics/IBiometricService;->getCurrentStrength(I)I

    move-result v1

    const/16 v2, 0xf

    invoke-static {v1, v2}, Lcom/android/server/biometrics/Utils;->isAtLeastStrength(II)Z

    move-result v1
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_15} :catch_16

    return v1

    .line 440
    :catch_16
    move-exception v1

    .line 441
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "BiometricUtils"

    const-string v3, "RemoteException"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 442
    const/4 v2, 0x0

    return v2
.end method

.method public static isSystem(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "clientPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 488
    invoke-static {p0}, Lcom/android/server/biometrics/Utils;->hasInternalPermission(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "android"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static isUserEncryptedOrLockdown(Lcom/android/internal/widget/LockPatternUtils;I)Z
    .registers 9
    .param p0, "lpu"    # Lcom/android/internal/widget/LockPatternUtils;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "user"    # I

    .line 516
    invoke-virtual {p0, p1}, Lcom/android/internal/widget/LockPatternUtils;->getStrongAuthForUser(I)I

    move-result v0

    .line 517
    .local v0, "strongAuth":I
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/server/biometrics/Utils;->containsFlag(II)Z

    move-result v2

    .line 518
    .local v2, "isEncrypted":Z
    const/4 v3, 0x2

    invoke-static {v0, v3}, Lcom/android/server/biometrics/Utils;->containsFlag(II)Z

    move-result v3

    const/4 v4, 0x0

    nop

    if-nez v3, :cond_1d

    .line 519
    const/16 v3, 0x20

    invoke-static {v0, v3}, Lcom/android/server/biometrics/Utils;->containsFlag(II)Z

    move-result v3

    if-eqz v3, :cond_1b

    goto :goto_1d

    :cond_1b
    move v3, v4

    goto :goto_1e

    :cond_1d
    :goto_1d
    move v3, v1

    :goto_1e
    nop

    .line 520
    .local v3, "isLockDown":Z
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "isEncrypted: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " isLockdown: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "BiometricUtils"

    invoke-static {v6, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    if-nez v2, :cond_42

    if-eqz v3, :cond_43

    :cond_42
    goto :goto_44

    :cond_43
    move v1, v4

    :goto_44
    return v1
.end method

.method static isValidAuthenticatorConfig(I)Z
    .registers 7
    .param p0, "authenticators"    # I

    .line 238
    const/4 v0, 0x1

    if-nez p0, :cond_4

    .line 239
    return v0

    .line 244
    :cond_4
    const/high16 v1, -0x10000

    .line 246
    .local v1, "testBits":I
    const/high16 v2, -0x10000

    and-int/2addr v2, p0

    const/4 v3, 0x0

    const-string v4, "BiometricService"

    if-eqz v2, :cond_23

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-biometric, non-credential bits found. Authenticators: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    return v3

    .line 254
    :cond_23
    and-int/lit16 v2, p0, 0x7fff

    .line 255
    .local v2, "biometricBits":I
    if-nez v2, :cond_2e

    .line 256
    invoke-static {p0}, Lcom/android/server/biometrics/Utils;->isCredentialRequested(I)Z

    move-result v5

    if-eqz v5, :cond_2e

    .line 257
    return v0

    .line 258
    :cond_2e
    const/16 v5, 0xf

    if-ne v2, v5, :cond_33

    .line 259
    return v0

    .line 260
    :cond_33
    const/16 v5, 0xff

    if-ne v2, v5, :cond_38

    .line 261
    return v0

    .line 264
    :cond_38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unsupported biometric flags. Authenticators: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    return v3
.end method

.method static isValidAuthenticatorConfig(Landroid/hardware/biometrics/PromptInfo;)Z
    .registers 3
    .param p0, "promptInfo"    # Landroid/hardware/biometrics/PromptInfo;

    .line 227
    invoke-virtual {p0}, Landroid/hardware/biometrics/PromptInfo;->getAuthenticators()I

    move-result v0

    .line 228
    .local v0, "authenticators":I
    invoke-static {v0}, Lcom/android/server/biometrics/Utils;->isValidAuthenticatorConfig(I)Z

    move-result v1

    return v1
.end method

.method public static listContains([II)Z
    .registers 4
    .param p0, "haystack"    # [I
    .param p1, "needle"    # I

    .line 390
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    array-length v1, p0

    if-ge v0, v1, :cond_d

    .line 391
    aget v1, p0, v0

    if-ne v1, p1, :cond_a

    .line 392
    const/4 v1, 0x1

    return v1

    .line 390
    :cond_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_d
    nop

    .line 395
    .end local v0    # "i":I
    const/4 v0, 0x0

    return v0
.end method

.method public static propertyStrengthToAuthenticatorStrength(I)I
    .registers 4
    .param p0, "strength"    # I

    .line 566
    packed-switch p0, :pswitch_data_24

    .line 574
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown strength: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 572
    :pswitch_1a
    const/16 v0, 0xf

    return v0

    .line 570
    :pswitch_1d
    const/16 v0, 0xff

    return v0

    .line 568
    :pswitch_20
    const/16 v0, 0xfff

    return v0

    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
    .end packed-switch
.end method

.method static removeBiometricBits(I)I
    .registers 2
    .param p0, "authenticators"    # I

    .line 386
    and-int/lit16 v0, p0, -0x8000

    return v0
.end method
