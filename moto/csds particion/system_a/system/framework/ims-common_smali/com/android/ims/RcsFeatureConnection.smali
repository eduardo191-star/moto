.class public Lcom/android/ims/RcsFeatureConnection;
.super Lcom/android/ims/FeatureConnection;
.source "RcsFeatureConnection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;,
        Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "RcsFeatureConnection"


# instance fields
.field public blacklist mAvailabilityCallbackManager:Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;

.field public blacklist mRegistrationCallbackManager:Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;


# direct methods
.method static bridge synthetic blacklist -$$Nest$maddCapabilityCallback(Lcom/android/ims/RcsFeatureConnection;Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/RcsFeatureConnection;->addCapabilityCallback(Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mloge(Lcom/android/ims/RcsFeatureConnection;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/RcsFeatureConnection;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlogi(Lcom/android/ims/RcsFeatureConnection;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/RcsFeatureConnection;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mremoveCapabilityCallback(Lcom/android/ims/RcsFeatureConnection;Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/RcsFeatureConnection;->removeCapabilityCallback(Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;IILandroid/telephony/ims/aidl/IImsRcsFeature;Landroid/telephony/ims/aidl/IImsConfig;Landroid/telephony/ims/aidl/IImsRegistration;Landroid/telephony/ims/aidl/ISipTransport;)V
    .registers 15
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "slotId"    # I
    .param p3, "subId"    # I
    .param p4, "feature"    # Landroid/telephony/ims/aidl/IImsRcsFeature;
    .param p5, "c"    # Landroid/telephony/ims/aidl/IImsConfig;
    .param p6, "r"    # Landroid/telephony/ims/aidl/IImsRegistration;
    .param p7, "s"    # Landroid/telephony/ims/aidl/ISipTransport;

    .line 123
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p5

    move-object v5, p6

    move-object v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/android/ims/FeatureConnection;-><init>(Landroid/content/Context;IILandroid/telephony/ims/aidl/IImsConfig;Landroid/telephony/ims/aidl/IImsRegistration;Landroid/telephony/ims/aidl/ISipTransport;)V

    .line 124
    if-eqz p4, :cond_11

    invoke-interface {p4}, Landroid/telephony/ims/aidl/IImsRcsFeature;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    invoke-virtual {p0, v0}, Lcom/android/ims/RcsFeatureConnection;->setBinder(Landroid/os/IBinder;)V

    .line 125
    new-instance v0, Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;

    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;-><init>(Lcom/android/ims/RcsFeatureConnection;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mAvailabilityCallbackManager:Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;

    .line 126
    new-instance v0, Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;

    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;-><init>(Lcom/android/ims/RcsFeatureConnection;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mRegistrationCallbackManager:Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;

    .line 127
    return-void
.end method

.method private blacklist addCapabilityCallback(Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V
    .registers 4
    .param p1, "callback"    # Landroid/telephony/ims/aidl/IImsCapabilityCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 200
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 201
    :try_start_3
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->checkServiceIsReady()V

    .line 202
    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    invoke-virtual {p0, v1}, Lcom/android/ims/RcsFeatureConnection;->getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/telephony/ims/aidl/IImsRcsFeature;->addCapabilityCallback(Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V

    .line 203
    monitor-exit v0

    .line 204
    return-void

    .line 203
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method private blacklist checkServiceIsAlive()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 159
    sget-boolean v0, Lcom/android/ims/RcsFeatureConnection;->sImsSupportedOnDevice:Z

    if-eqz v0, :cond_13

    .line 162
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->isBinderAlive()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 165
    return-void

    .line 163
    :cond_b
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "ImsServiceProxy is not alive."

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 160
    :cond_13
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "IMS is not supported on this device."

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RcsFeatureConnection ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/ims/RcsFeatureConnection;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RcsFeatureConnection ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/ims/RcsFeatureConnection;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    return-void
.end method

.method private blacklist logi(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RcsFeatureConnection ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/ims/RcsFeatureConnection;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    return-void
.end method

.method private blacklist removeCapabilityCallback(Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V
    .registers 4
    .param p1, "callback"    # Landroid/telephony/ims/aidl/IImsCapabilityCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 209
    :try_start_3
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->checkServiceIsReady()V

    .line 210
    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    invoke-virtual {p0, v1}, Lcom/android/ims/RcsFeatureConnection;->getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/telephony/ims/aidl/IImsRcsFeature;->removeCapabilityCallback(Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V

    .line 211
    monitor-exit v0

    .line 212
    return-void

    .line 211
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method


# virtual methods
.method public blacklist addCallback(Landroid/telephony/ims/aidl/IImsRegistrationCallback;)V
    .registers 3
    .param p1, "cb"    # Landroid/telephony/ims/aidl/IImsRegistrationCallback;

    .line 183
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mRegistrationCallbackManager:Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;

    invoke-virtual {v0, p1}, Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;->addCallback(Landroid/os/IInterface;)V

    .line 184
    return-void
.end method

.method public blacklist addCallbackForSubscription(ILandroid/telephony/ims/aidl/IImsCapabilityCallback;)V
    .registers 4
    .param p1, "subId"    # I
    .param p2, "cb"    # Landroid/telephony/ims/aidl/IImsCapabilityCallback;

    .line 175
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mAvailabilityCallbackManager:Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;

    invoke-virtual {v0, p2, p1}, Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;->addCallbackForSubscription(Landroid/os/IInterface;I)V

    .line 176
    return-void
.end method

.method public blacklist addCallbackForSubscription(ILandroid/telephony/ims/aidl/IImsRegistrationCallback;)V
    .registers 4
    .param p1, "subId"    # I
    .param p2, "cb"    # Landroid/telephony/ims/aidl/IImsRegistrationCallback;

    .line 179
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mRegistrationCallbackManager:Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;

    invoke-virtual {v0, p2, p1}, Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;->addCallbackForSubscription(Landroid/os/IInterface;I)V

    .line 180
    return-void
.end method

.method public blacklist changeEnabledCapabilities(Landroid/telephony/ims/feature/CapabilityChangeRequest;Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V
    .registers 5
    .param p1, "request"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;
    .param p2, "callback"    # Landroid/telephony/ims/aidl/IImsCapabilityCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 224
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 225
    :try_start_3
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->checkServiceIsReady()V

    .line 226
    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    invoke-virtual {p0, v1}, Lcom/android/ims/RcsFeatureConnection;->getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Landroid/telephony/ims/aidl/IImsRcsFeature;->changeCapabilitiesConfiguration(Landroid/telephony/ims/feature/CapabilityChangeRequest;Landroid/telephony/ims/aidl/IImsCapabilityCallback;)V

    .line 227
    monitor-exit v0

    .line 228
    return-void

    .line 227
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public blacklist close()V
    .registers 2

    .line 130
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->removeCapabilityExchangeEventListener()V

    .line 131
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mAvailabilityCallbackManager:Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;

    invoke-virtual {v0}, Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;->close()V

    .line 132
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mRegistrationCallbackManager:Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;

    invoke-virtual {v0}, Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;->close()V

    .line 133
    return-void
.end method

.method public blacklist getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;
    .registers 3
    .param p1, "b"    # Landroid/os/IBinder;

    .line 276
    invoke-static {p1}, Landroid/telephony/ims/aidl/IImsRcsFeature$Stub;->asInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v0

    return-object v0
.end method

.method public blacklist onFeatureCapabilitiesUpdated(J)V
    .registers 3
    .param p1, "capabilities"    # J

    .line 272
    return-void
.end method

.method protected blacklist onRemovedOrDied()V
    .registers 1

    .line 137
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->close()V

    .line 138
    invoke-super {p0}, Lcom/android/ims/FeatureConnection;->onRemovedOrDied()V

    .line 139
    return-void
.end method

.method public blacklist queryCapabilityConfiguration(IILandroid/telephony/ims/aidl/IImsCapabilityCallback;)V
    .registers 6
    .param p1, "capability"    # I
    .param p2, "radioTech"    # I
    .param p3, "c"    # Landroid/telephony/ims/aidl/IImsCapabilityCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 216
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 217
    :try_start_3
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->checkServiceIsReady()V

    .line 218
    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    invoke-virtual {p0, v1}, Lcom/android/ims/RcsFeatureConnection;->getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v1

    invoke-interface {v1, p1, p2, p3}, Landroid/telephony/ims/aidl/IImsRcsFeature;->queryCapabilityConfiguration(IILandroid/telephony/ims/aidl/IImsCapabilityCallback;)V

    .line 219
    monitor-exit v0

    .line 220
    return-void

    .line 219
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public blacklist queryCapabilityStatus()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 168
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 169
    :try_start_3
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->checkServiceIsReady()V

    .line 170
    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    invoke-virtual {p0, v1}, Lcom/android/ims/RcsFeatureConnection;->getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v1

    invoke-interface {v1}, Landroid/telephony/ims/aidl/IImsRcsFeature;->queryCapabilityStatus()I

    move-result v1

    monitor-exit v0

    return v1

    .line 171
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public blacklist removeCallback(Landroid/telephony/ims/aidl/IImsRegistrationCallback;)V
    .registers 3
    .param p1, "cb"    # Landroid/telephony/ims/aidl/IImsRegistrationCallback;

    .line 195
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mRegistrationCallbackManager:Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;

    invoke-virtual {v0, p1}, Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;->removeCallback(Landroid/os/IInterface;)V

    .line 196
    return-void
.end method

.method public blacklist removeCallbackForSubscription(ILandroid/telephony/ims/aidl/IImsCapabilityCallback;)V
    .registers 4
    .param p1, "subId"    # I
    .param p2, "cb"    # Landroid/telephony/ims/aidl/IImsCapabilityCallback;

    .line 187
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mAvailabilityCallbackManager:Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;

    invoke-virtual {v0, p2}, Lcom/android/ims/RcsFeatureConnection$AvailabilityCallbackManager;->removeCallback(Landroid/os/IInterface;)V

    .line 188
    return-void
.end method

.method public blacklist removeCallbackForSubscription(ILandroid/telephony/ims/aidl/IImsRegistrationCallback;)V
    .registers 4
    .param p1, "subId"    # I
    .param p2, "cb"    # Landroid/telephony/ims/aidl/IImsRegistrationCallback;

    .line 191
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mRegistrationCallbackManager:Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;

    invoke-virtual {v0, p2}, Lcom/android/ims/RcsFeatureConnection$RegistrationCallbackManager;->removeCallback(Landroid/os/IInterface;)V

    .line 192
    return-void
.end method

.method public blacklist removeCapabilityExchangeEventListener()V
    .registers 2

    .line 152
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0, v0}, Lcom/android/ims/RcsFeatureConnection;->setCapabilityExchangeEventListener(Landroid/telephony/ims/aidl/ICapabilityExchangeEventListener;)V
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_4} :catch_5

    .line 155
    goto :goto_6

    .line 153
    :catch_5
    move-exception v0

    .line 156
    :goto_6
    return-void
.end method

.method public blacklist requestCapabilities(Ljava/util/List;Landroid/telephony/ims/aidl/ISubscribeResponseCallback;)V
    .registers 5
    .param p2, "c"    # Landroid/telephony/ims/aidl/ISubscribeResponseCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/telephony/ims/aidl/ISubscribeResponseCallback;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 240
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Landroid/net/Uri;>;"
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 241
    :try_start_3
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->checkServiceIsReady()V

    .line 242
    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    invoke-virtual {p0, v1}, Lcom/android/ims/RcsFeatureConnection;->getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Landroid/telephony/ims/aidl/IImsRcsFeature;->subscribeForCapabilities(Ljava/util/List;Landroid/telephony/ims/aidl/ISubscribeResponseCallback;)V

    .line 243
    monitor-exit v0

    .line 244
    return-void

    .line 243
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public blacklist requestPublication(Ljava/lang/String;Landroid/telephony/ims/aidl/IPublishResponseCallback;)V
    .registers 5
    .param p1, "pidfXml"    # Ljava/lang/String;
    .param p2, "responseCallback"    # Landroid/telephony/ims/aidl/IPublishResponseCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 232
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 233
    :try_start_3
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->checkServiceIsReady()V

    .line 234
    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    invoke-virtual {p0, v1}, Lcom/android/ims/RcsFeatureConnection;->getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Landroid/telephony/ims/aidl/IImsRcsFeature;->publishCapabilities(Ljava/lang/String;Landroid/telephony/ims/aidl/IPublishResponseCallback;)V

    .line 235
    monitor-exit v0

    .line 236
    return-void

    .line 235
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public blacklist retrieveFeatureState()Ljava/lang/Integer;
    .registers 2

    .line 258
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    if-eqz v0, :cond_14

    .line 260
    :try_start_4
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    invoke-virtual {p0, v0}, Lcom/android/ims/RcsFeatureConnection;->getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v0

    invoke-interface {v0}, Landroid/telephony/ims/aidl/IImsRcsFeature;->getFeatureState()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_12} :catch_13

    return-object v0

    .line 261
    :catch_13
    move-exception v0

    .line 265
    :cond_14
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist sendOptionsCapabilityRequest(Landroid/net/Uri;Ljava/util/List;Landroid/telephony/ims/aidl/IOptionsResponseCallback;)V
    .registers 6
    .param p1, "contactUri"    # Landroid/net/Uri;
    .param p3, "callback"    # Landroid/telephony/ims/aidl/IOptionsResponseCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/telephony/ims/aidl/IOptionsResponseCallback;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 248
    .local p2, "myCapabilities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 249
    :try_start_3
    invoke-virtual {p0}, Lcom/android/ims/RcsFeatureConnection;->checkServiceIsReady()V

    .line 250
    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    invoke-virtual {p0, v1}, Lcom/android/ims/RcsFeatureConnection;->getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v1

    invoke-interface {v1, p1, p2, p3}, Landroid/telephony/ims/aidl/IImsRcsFeature;->sendOptionsCapabilityRequest(Landroid/net/Uri;Ljava/util/List;Landroid/telephony/ims/aidl/IOptionsResponseCallback;)V

    .line 252
    monitor-exit v0

    .line 253
    return-void

    .line 252
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public blacklist setCapabilityExchangeEventListener(Landroid/telephony/ims/aidl/ICapabilityExchangeEventListener;)V
    .registers 4
    .param p1, "listener"    # Landroid/telephony/ims/aidl/ICapabilityExchangeEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lcom/android/ims/RcsFeatureConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 145
    :try_start_3
    invoke-direct {p0}, Lcom/android/ims/RcsFeatureConnection;->checkServiceIsAlive()V

    .line 146
    iget-object v1, p0, Lcom/android/ims/RcsFeatureConnection;->mBinder:Landroid/os/IBinder;

    invoke-virtual {p0, v1}, Lcom/android/ims/RcsFeatureConnection;->getServiceInterface(Landroid/os/IBinder;)Landroid/telephony/ims/aidl/IImsRcsFeature;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/telephony/ims/aidl/IImsRcsFeature;->setCapabilityExchangeEventListener(Landroid/telephony/ims/aidl/ICapabilityExchangeEventListener;)V

    .line 147
    monitor-exit v0

    .line 148
    return-void

    .line 147
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method
