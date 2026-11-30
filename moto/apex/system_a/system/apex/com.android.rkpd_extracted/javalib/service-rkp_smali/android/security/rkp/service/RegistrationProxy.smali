.class public Landroid/security/rkp/service/RegistrationProxy;
.super Ljava/lang/Object;
.source "RegistrationProxy.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "RegistrationProxy"


# instance fields
.field mBinder:Lcom/android/rkpdapp/IRegistration;


# direct methods
.method public static synthetic $r8$lambda$bo0jbYZpod251F2iass7z0yRPBU(Landroid/security/rkp/service/RegistrationProxy;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/security/rkp/service/RegistrationProxy$2;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/security/rkp/service/RegistrationProxy;->lambda$getKeyAsync$1(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/security/rkp/service/RegistrationProxy$2;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smconvertGetKeyError(B)I
    .registers 1

    invoke-static {p0}, Landroid/security/rkp/service/RegistrationProxy;->convertGetKeyError(B)I

    move-result p0

    return p0
.end method

.method private constructor <init>(Lcom/android/rkpdapp/IRegistration;)V
    .registers 2
    .param p1, "binder"    # Lcom/android/rkpdapp/IRegistration;

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    iput-object p1, p0, Landroid/security/rkp/service/RegistrationProxy;->mBinder:Lcom/android/rkpdapp/IRegistration;

    .line 221
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/rkpdapp/IRegistration;Landroid/security/rkp/service/RegistrationProxy-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/security/rkp/service/RegistrationProxy;-><init>(Lcom/android/rkpdapp/IRegistration;)V

    return-void
.end method

.method private static convertGetKeyError(B)I
    .registers 4
    .param p0, "error"    # B

    .line 343
    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_24

    .line 353
    :pswitch_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Undefined error from rkpd: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegistrationProxy"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    return v0

    .line 349
    :pswitch_1d
    const/4 v0, 0x3

    return v0

    .line 347
    :pswitch_1f
    const/4 v0, 0x2

    return v0

    .line 345
    :pswitch_21
    const/4 v0, 0x1

    return v0

    .line 351
    :pswitch_23
    return v0

    :pswitch_data_24
    .packed-switch 0x1
        :pswitch_23
        :pswitch_21
        :pswitch_1f
        :pswitch_4
        :pswitch_1d
    .end packed-switch
.end method

.method public static createAsync(Landroid/content/Context;ILjava/lang/String;Ljava/time/Duration;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "callerUid"    # I
    .param p2, "irpcName"    # Ljava/lang/String;
    .param p3, "bindTimeout"    # Ljava/time/Duration;
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/lang/String;",
            "Ljava/time/Duration;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/security/rkp/service/RegistrationProxy;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 186
    .local p5, "receiver":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/security/rkp/service/RegistrationProxy;Ljava/lang/Exception;>;"
    :try_start_0
    new-instance v0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;

    invoke-direct {v0, p0}, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;-><init>(Landroid/content/Context;)V

    .line 188
    .local v0, "connection":Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;
    new-instance v1, Landroid/security/rkp/service/RegistrationProxy$1;

    invoke-direct {v1, p0, v0, p4, p5}, Landroid/security/rkp/service/RegistrationProxy$1;-><init>(Landroid/content/Context;Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 210
    .local v1, "callbackHandler":Lcom/android/rkpdapp/IGetRegistrationCallback$Stub;
    nop

    .line 211
    invoke-virtual {v0, p3}, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->waitForRemoteProvisioningService(Ljava/time/Duration;)Lcom/android/rkpdapp/IRemoteProvisioning;

    move-result-object v2

    .line 212
    .local v2, "remoteProvisioningService":Lcom/android/rkpdapp/IRemoteProvisioning;
    invoke-interface {v2, p1, p2, v1}, Lcom/android/rkpdapp/IRemoteProvisioning;->getRegistration(ILjava/lang/String;Lcom/android/rkpdapp/IGetRegistrationCallback;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    .line 216
    .end local v0    # "connection":Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;
    .end local v1    # "callbackHandler":Lcom/android/rkpdapp/IGetRegistrationCallback$Stub;
    .end local v2    # "remoteProvisioningService":Lcom/android/rkpdapp/IRemoteProvisioning;
    goto :goto_23

    .line 213
    :catch_13
    move-exception v0

    .line 214
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "RegistrationProxy"

    const-string v2, "Error getting registration"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 215
    new-instance v1, Landroid/security/rkp/service/RegistrationProxy$$ExternalSyntheticLambda0;

    invoke-direct {v1, p5, v0}, Landroid/security/rkp/service/RegistrationProxy$$ExternalSyntheticLambda0;-><init>(Landroid/os/OutcomeReceiver;Ljava/lang/Exception;)V

    invoke-interface {p4, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 217
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_23
    return-void
.end method

.method static synthetic lambda$createAsync$0(Landroid/os/OutcomeReceiver;Ljava/lang/Exception;)V
    .registers 2
    .param p0, "receiver"    # Landroid/os/OutcomeReceiver;
    .param p1, "e"    # Ljava/lang/Exception;

    .line 215
    invoke-interface {p0, p1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$getKeyAsync$1(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/security/rkp/service/RegistrationProxy$2;)V
    .registers 6
    .param p1, "operationComplete"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p2, "callback"    # Landroid/security/rkp/service/RegistrationProxy$2;

    .line 278
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "RegistrationProxy"

    if-eqz v0, :cond_23

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignoring cancel call after operation complete for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 280
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 279
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_49

    .line 283
    :cond_23
    :try_start_23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempting to cancel getKeyAsync for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    iget-object v0, p0, Landroid/security/rkp/service/RegistrationProxy;->mBinder:Lcom/android/rkpdapp/IRegistration;

    invoke-interface {v0, p2}, Lcom/android/rkpdapp/IRegistration;->cancelGetKey(Lcom/android/rkpdapp/IGetKeyCallback;)V
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_42} :catch_43

    .line 287
    goto :goto_49

    .line 285
    :catch_43
    move-exception v0

    .line 286
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "Error cancelling getKey operation"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 289
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_49
    return-void
.end method


# virtual methods
.method public getKeyAsync(ILandroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 10
    .param p1, "keyId"    # I
    .param p2, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/CancellationSignal;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/security/rkp/service/RemotelyProvisionedKey;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 240
    .local p4, "receiver":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/security/rkp/service/RemotelyProvisionedKey;Ljava/lang/Exception;>;"
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 242
    .local v0, "operationComplete":Ljava/util/concurrent/atomic/AtomicBoolean;
    new-instance v1, Landroid/security/rkp/service/RegistrationProxy$2;

    invoke-direct {v1, p0, v0, p3, p4}, Landroid/security/rkp/service/RegistrationProxy$2;-><init>(Landroid/security/rkp/service/RegistrationProxy;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 277
    .local v1, "callback":Landroid/security/rkp/service/RegistrationProxy$2;
    new-instance v2, Landroid/security/rkp/service/RegistrationProxy$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, v1}, Landroid/security/rkp/service/RegistrationProxy$$ExternalSyntheticLambda1;-><init>(Landroid/security/rkp/service/RegistrationProxy;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/security/rkp/service/RegistrationProxy$2;)V

    invoke-virtual {p2, v2}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 292
    :try_start_13
    const-string v2, "RegistrationProxy"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getKeyAsync operation started with callback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    iget-object v2, p0, Landroid/security/rkp/service/RegistrationProxy;->mBinder:Lcom/android/rkpdapp/IRegistration;

    invoke-interface {v2, p1, v1}, Lcom/android/rkpdapp/IRegistration;->getKey(ILcom/android/rkpdapp/IGetKeyCallback;)V
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_34} :catch_36

    .line 296
    nop

    .line 297
    return-void

    .line 294
    :catch_36
    move-exception v2

    .line 295
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3
.end method

.method public storeUpgradedKeyAsync([B[BLjava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 9
    .param p1, "oldKeyBlob"    # [B
    .param p2, "newKeyBlob"    # [B
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 318
    .local p4, "receiver":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    new-instance v0, Landroid/security/rkp/service/RegistrationProxy$3;

    invoke-direct {v0, p0, p3, p4}, Landroid/security/rkp/service/RegistrationProxy$3;-><init>(Landroid/security/rkp/service/RegistrationProxy;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 333
    .local v0, "callback":Landroid/security/rkp/service/RegistrationProxy$3;
    :try_start_5
    const-string v1, "RegistrationProxy"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "storeUpgradedKeyAsync operation started with callback "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 334
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 333
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    iget-object v1, p0, Landroid/security/rkp/service/RegistrationProxy;->mBinder:Lcom/android/rkpdapp/IRegistration;

    invoke-interface {v1, p1, p2, v0}, Lcom/android/rkpdapp/IRegistration;->storeUpgradedKeyAsync([B[BLcom/android/rkpdapp/IStoreUpgradedKeyCallback;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_26} :catch_28

    .line 338
    nop

    .line 339
    return-void

    .line 336
    :catch_28
    move-exception v1

    .line 337
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method
