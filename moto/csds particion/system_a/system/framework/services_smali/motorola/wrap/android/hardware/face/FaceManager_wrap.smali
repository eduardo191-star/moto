.class public Lmotorola/wrap/android/hardware/face/FaceManager_wrap;
.super Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;
.source "FaceManager_wrap.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;
    }
.end annotation


# static fields
.field private static sInstance:Lmotorola/wrap/android/hardware/face/FaceManager_wrap;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mFM:Landroid/hardware/face/FaceManager;


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 55
    invoke-direct {p0, p1, p2}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->mContext:Landroid/content/Context;

    .line 57
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->mContext:Landroid/content/Context;

    const-string v1, "face"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/face/FaceManager;

    iput-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->mFM:Landroid/hardware/face/FaceManager;

    .line 58
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lmotorola/wrap/android/hardware/face/FaceManager_wrap;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 36
    const-class v0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;

    monitor-enter v0

    .line 37
    :try_start_3
    sget-object v1, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->sInstance:Lmotorola/wrap/android/hardware/face/FaceManager_wrap;

    if-nez v1, :cond_12

    .line 38
    new-instance v1, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    sput-object v1, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->sInstance:Lmotorola/wrap/android/hardware/face/FaceManager_wrap;

    goto :goto_12

    .line 40
    :catchall_10
    move-exception v1

    goto :goto_16

    :cond_12
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_10

    .line 41
    sget-object v0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->sInstance:Lmotorola/wrap/android/hardware/face/FaceManager_wrap;

    return-object v0

    .line 40
    :goto_16
    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_10

    throw v1
.end method

.method public static getInstance(Landroid/content/Context;Landroid/os/Handler;)Lmotorola/wrap/android/hardware/face/FaceManager_wrap;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "handler"    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 46
    const-class v0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;

    monitor-enter v0

    .line 47
    :try_start_3
    sget-object v1, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->sInstance:Lmotorola/wrap/android/hardware/face/FaceManager_wrap;

    if-nez v1, :cond_11

    .line 48
    new-instance v1, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;

    invoke-direct {v1, p0, p1}, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    sput-object v1, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->sInstance:Lmotorola/wrap/android/hardware/face/FaceManager_wrap;

    goto :goto_11

    .line 50
    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_f

    .line 51
    sget-object v0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->sInstance:Lmotorola/wrap/android/hardware/face/FaceManager_wrap;

    return-object v0

    .line 50
    :goto_15
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_f

    throw v1
.end method


# virtual methods
.method public enroll(I[BLandroid/os/CancellationSignal;Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;[I)V
    .registers 12
    .param p1, "userId"    # I
    .param p2, "token"    # [B
    .param p3, "cancel"    # Landroid/os/CancellationSignal;
    .param p4, "callback"    # Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;
    .param p5, "disabledFeatures"    # [I

    .line 66
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->mFM:Landroid/hardware/face/FaceManager;

    invoke-virtual {p4}, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;->getCallback()Landroid/hardware/face/FaceManager$EnrollmentCallback;

    move-result-object v4

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/hardware/face/FaceManager;->enroll(I[BLandroid/os/CancellationSignal;Landroid/hardware/face/FaceManager$EnrollmentCallback;[I)V

    .line 67
    return-void
.end method

.method public enroll(I[BLandroid/os/CancellationSignal;Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;[ILandroid/view/Surface;Z)V
    .registers 18
    .param p1, "userId"    # I
    .param p2, "token"    # [B
    .param p3, "cancel"    # Landroid/os/CancellationSignal;
    .param p4, "callback"    # Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;
    .param p5, "disabledFeatures"    # [I
    .param p6, "previewSurface"    # Landroid/view/Surface;
    .param p7, "debugConsent"    # Z

    .line 76
    move-object v0, p0

    iget-object v1, v0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->mFM:Landroid/hardware/face/FaceManager;

    invoke-virtual {p4}, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;->getCallback()Landroid/hardware/face/FaceManager$EnrollmentCallback;

    move-result-object v5

    new-instance v2, Landroid/hardware/face/FaceEnrollOptions$Builder;

    invoke-direct {v2}, Landroid/hardware/face/FaceEnrollOptions$Builder;-><init>()V

    .line 77
    invoke-virtual {v2}, Landroid/hardware/face/FaceEnrollOptions$Builder;->build()Landroid/hardware/face/FaceEnrollOptions;

    move-result-object v9

    .line 76
    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v1 .. v9}, Landroid/hardware/face/FaceManager;->enroll(I[BLandroid/os/CancellationSignal;Landroid/hardware/face/FaceManager$EnrollmentCallback;[ILandroid/view/Surface;ZLandroid/hardware/face/FaceEnrollOptions;)V

    .line 78
    return-void
.end method

.method public getSensorProperties()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lmotorola/wrap/android/hardware/face/FaceSensorProperties_wrap;",
            ">;"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->mFM:Landroid/hardware/face/FaceManager;

    invoke-virtual {v0}, Landroid/hardware/face/FaceManager;->getSensorProperties()Ljava/util/List;

    move-result-object v0

    .line 95
    .local v0, "sensorProperties":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/face/FaceSensorProperties;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 96
    .local v1, "properties":Ljava/util/List;, "Ljava/util/List<Lmotorola/wrap/android/hardware/face/FaceSensorProperties_wrap;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/face/FaceSensorProperties;

    .line 97
    .local v3, "property":Landroid/hardware/face/FaceSensorProperties;
    new-instance v4, Lmotorola/wrap/android/hardware/face/FaceSensorProperties_wrap;

    invoke-direct {v4, v3}, Lmotorola/wrap/android/hardware/face/FaceSensorProperties_wrap;-><init>(Landroid/hardware/face/FaceSensorProperties;)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    .end local v3    # "property":Landroid/hardware/face/FaceSensorProperties;
    goto :goto_f

    .line 99
    :cond_24
    return-object v1
.end method

.method public hasEnrolledTemplates()Z
    .registers 2

    .line 86
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->mFM:Landroid/hardware/face/FaceManager;

    invoke-virtual {v0}, Landroid/hardware/face/FaceManager;->hasEnrolledTemplates()Z

    move-result v0

    return v0
.end method

.method public hasEnrolledTemplatesWrap()Z
    .registers 2

    .line 140
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v0

    invoke-virtual {p0, v0}, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->hasEnrolledTemplatesWrap(I)Z

    move-result v0

    return v0
.end method

.method public hasEnrolledTemplatesWrap(I)Z
    .registers 3
    .param p1, "userId"    # I

    .line 148
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->mFM:Landroid/hardware/face/FaceManager;

    invoke-virtual {v0, p1}, Landroid/hardware/face/FaceManager;->hasEnrolledTemplatesWrap(I)Z

    move-result v0

    return v0
.end method

.method public registerFaceStateListener(Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;)V
    .registers 3
    .param p1, "faceStateListener"    # Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 157
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->mFM:Landroid/hardware/face/FaceManager;

    invoke-super {p0, v0, p1}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->registerBiometricStateListener(Ljava/lang/Object;Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;)V

    .line 158
    return-void
.end method

.method public unregisterFaceStateListener(Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;)V
    .registers 3
    .param p1, "faceStateListener"    # Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 166
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap;->mFM:Landroid/hardware/face/FaceManager;

    invoke-super {p0, v0, p1}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->unregisterBiometricStateListener(Ljava/lang/Object;Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;)V

    .line 167
    return-void
.end method
