.class public Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;
.super Ljava/lang/Object;
.source "BiometricManager_wrap.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field private static final DEBUG:Z

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBiometricStateListener_wraps:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private final mListener:Landroid/hardware/biometrics/BiometricStateListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBiometricStateListener_wraps(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .registers 1

    .line 0
    iget-object p0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mBiometricStateListener_wraps:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 29
    const-class v0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->TAG:Ljava/lang/String;

    .line 30
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->DEBUG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mBiometricStateListener_wraps:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 37
    new-instance v0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;

    invoke-direct {v0, p0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;-><init>(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)V

    iput-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mListener:Landroid/hardware/biometrics/BiometricStateListener;

    .line 95
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mContext:Landroid/content/Context;

    .line 96
    if-nez p2, :cond_25

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    goto :goto_26

    :cond_25
    move-object v0, p2

    :goto_26
    iput-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mHandler:Landroid/os/Handler;

    .line 97
    return-void
.end method


# virtual methods
.method public registerBiometricStateListener(Ljava/lang/Object;Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;)V
    .registers 7
    .param p1, "biometricAuthenticator"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "biometricStateListener"    # Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 105
    instance-of v0, p1, Landroid/hardware/biometrics/BiometricAuthenticator;

    if-eqz v0, :cond_58

    if-eqz p2, :cond_58

    .line 107
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mBiometricStateListener_wraps:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    .line 108
    .local v0, "size":I
    iget-object v1, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_41

    .line 109
    sget-object v1, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "registerBiometricStateListener biometricStateListener="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " mBiometricStateListener_wraps.size="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " by ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mContext:Landroid/content/Context;

    .line 112
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 109
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    :cond_41
    iget-object v1, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mBiometricStateListener_wraps:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58

    .line 115
    iget-object v1, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mBiometricStateListener_wraps:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    if-nez v0, :cond_58

    .line 117
    move-object v1, p1

    check-cast v1, Landroid/hardware/biometrics/BiometricAuthenticator;

    iget-object v2, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mListener:Landroid/hardware/biometrics/BiometricStateListener;

    .line 118
    invoke-interface {v1, v2}, Landroid/hardware/biometrics/BiometricAuthenticator;->registerBiometricStateListenerWrap(Landroid/hardware/biometrics/BiometricStateListener;)V

    .line 122
    .end local v0    # "size":I
    :cond_58
    return-void
.end method

.method public unregisterBiometricStateListener(Ljava/lang/Object;Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;)V
    .registers 7
    .param p1, "biometricAuthenticator"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "biometricStateListener"    # Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 130
    instance-of v0, p1, Landroid/hardware/biometrics/BiometricAuthenticator;

    if-eqz v0, :cond_59

    if-eqz p2, :cond_59

    .line 132
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mBiometricStateListener_wraps:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    .line 133
    .local v0, "size":I
    iget-object v1, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_41

    .line 134
    sget-object v1, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unregisterBiometricStateListener biometricStateListener="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " mBiometricStateListener_wraps.size="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " by ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mContext:Landroid/content/Context;

    .line 137
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 134
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    :cond_41
    iget-object v1, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mBiometricStateListener_wraps:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    .line 140
    iget-object v1, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mBiometricStateListener_wraps:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    if-nez v1, :cond_59

    .line 141
    move-object v1, p1

    check-cast v1, Landroid/hardware/biometrics/BiometricAuthenticator;

    iget-object v2, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->mListener:Landroid/hardware/biometrics/BiometricStateListener;

    .line 142
    invoke-interface {v1, v2}, Landroid/hardware/biometrics/BiometricAuthenticator;->unregisterBiometricStateListener(Landroid/hardware/biometrics/BiometricStateListener;)V

    .line 146
    .end local v0    # "size":I
    :cond_59
    return-void
.end method
