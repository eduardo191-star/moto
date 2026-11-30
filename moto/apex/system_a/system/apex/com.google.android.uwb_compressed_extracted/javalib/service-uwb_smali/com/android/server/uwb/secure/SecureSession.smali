.class public abstract Lcom/android/server/uwb/secure/SecureSession;
.super Ljava/lang/Object;
.source "SecureSession.java"


# instance fields
.field protected final mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

.field protected mIsController:Z

.field protected mIsDefaultUniqueSessionId:Z

.field protected final mRunningProfileSessionInfo:Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

.field private final mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

.field protected final mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

.field protected mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

.field protected mUniqueSessionId:Ljava/util/Optional;

.field protected final mWorkHandler:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$mlogd(Lcom/android/server/uwb/secure/SecureSession;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/SecureSession;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogw(Lcom/android/server/uwb/secure/SecureSession;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/SecureSession;->logw(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Looper;Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V
    .registers 6

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mUniqueSessionId:Ljava/util/Optional;

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mIsDefaultUniqueSessionId:Z

    .line 51
    iput-boolean v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mIsController:Z

    .line 53
    new-instance v0, Lcom/android/server/uwb/secure/SecureSession$1;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/SecureSession$1;-><init>(Lcom/android/server/uwb/secure/SecureSession;)V

    iput-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    .line 107
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mWorkHandler:Landroid/os/Handler;

    .line 108
    iput-object p2, p0, Lcom/android/server/uwb/secure/SecureSession;->mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    .line 109
    iput-object p3, p0, Lcom/android/server/uwb/secure/SecureSession;->mSessionCallback:Lcom/android/server/uwb/secure/SecureSession$Callback;

    .line 110
    iput-object p4, p0, Lcom/android/server/uwb/secure/SecureSession;->mRunningProfileSessionInfo:Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 2

    .line 160
    const-string p0, "SecureSession"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logw(Ljava/lang/String;)V
    .registers 2

    .line 164
    const-string p0, "SecureSession"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method protected abstract handleDispatchCommandFailure()V
.end method

.method protected abstract handleDispatchResponse(Lcom/android/server/uwb/secure/csml/DispatchResponse;)V
.end method

.method protected abstract handleFiRaSecureChannelEstablished()V
.end method

.method public final startSession()V
    .registers 2

    .line 123
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureSession;->mFiRaSecureChannel:Lcom/android/server/uwb/secure/FiRaSecureChannel;

    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureSession;->mSecureChannelCallback:Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/secure/FiRaSecureChannel;->init(Lcom/android/server/uwb/secure/FiRaSecureChannel$SecureChannelCallback;)V

    return-void
.end method

.method public abstract terminateSession()V
.end method
