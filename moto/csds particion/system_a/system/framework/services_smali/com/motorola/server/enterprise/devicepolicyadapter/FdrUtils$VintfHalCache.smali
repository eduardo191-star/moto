.class Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;
.super Ljava/lang/Object;
.source "FdrUtils.java"

# interfaces
.implements Ljava/util/function/Supplier;
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "VintfHalCache"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Lmotorola/hardware/fdrcontrol/IFdrControl;",
        ">;",
        "Landroid/os/IBinder$DeathRecipient;"
    }
.end annotation


# instance fields
.field private mBinder:Landroid/os/IBinder;

.field private mInstance:Lmotorola/hardware/fdrcontrol/IFdrControl;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized binderDied()V
    .registers 6

    monitor-enter p0

    .line 56
    :try_start_1
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mBinder:Landroid/os/IBinder;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_d

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    .line 58
    :try_start_6
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mBinder:Landroid/os/IBinder;

    const/4 v2, 0x0

    invoke-interface {v0, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_c
    .catch Ljava/util/NoSuchElementException; {:try_start_6 .. :try_end_c} :catch_f
    .catchall {:try_start_6 .. :try_end_c} :catchall_d

    .line 61
    goto :goto_29

    .line 55
    .end local p0    # "this":Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;
    :catchall_d
    move-exception v0

    goto :goto_38

    .line 59
    :catch_f
    move-exception v0

    nop

    .line 60
    .local v0, "nsee":Ljava/util/NoSuchElementException;
    :try_start_11
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IFdrControl unlinkToDeath failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    .end local v0    # "nsee":Ljava/util/NoSuchElementException;
    :goto_29
    iput-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mBinder:Landroid/os/IBinder;

    .line 64
    :cond_2b
    iput-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mInstance:Lmotorola/hardware/fdrcontrol/IFdrControl;

    .line 65
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "IFdrControl binderDied."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36
    .catchall {:try_start_11 .. :try_end_36} :catchall_d

    .line 66
    monitor-exit p0

    return-void

    .line 55
    :goto_38
    monitor-exit p0

    throw v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .registers 2

    .line 29
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->get()Lmotorola/hardware/fdrcontrol/IFdrControl;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized get()Lmotorola/hardware/fdrcontrol/IFdrControl;
    .registers 6

    monitor-enter p0

    .line 36
    :try_start_1
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mInstance:Lmotorola/hardware/fdrcontrol/IFdrControl;

    if-nez v0, :cond_79

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lmotorola/hardware/fdrcontrol/IFdrControl;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_36

    .line 39
    .local v0, "declaredService":Ljava/lang/String;
    nop

    .line 40
    :try_start_19
    invoke-static {v0}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 39
    invoke-static {v1}, Landroid/os/Binder;->allowBlocking(Landroid/os/IBinder;)Landroid/os/IBinder;

    move-result-object v1

    iput-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mBinder:Landroid/os/IBinder;

    .line 41
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mBinder:Landroid/os/IBinder;

    if-eqz v1, :cond_3a

    .line 42
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mBinder:Landroid/os/IBinder;

    invoke-static {v1}, Lmotorola/hardware/fdrcontrol/IFdrControl$Stub;->asInterface(Landroid/os/IBinder;)Lmotorola/hardware/fdrcontrol/IFdrControl;

    move-result-object v1

    iput-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mInstance:Lmotorola/hardware/fdrcontrol/IFdrControl;

    .line 43
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mBinder:Landroid/os/IBinder;

    const/4 v2, 0x0

    invoke-interface {v1, p0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_35} :catch_38
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_35} :catch_38
    .catchall {:try_start_19 .. :try_end_35} :catchall_36

    goto :goto_3a

    .line 35
    .end local v0    # "declaredService":Ljava/lang/String;
    .end local p0    # "this":Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;
    :catchall_36
    move-exception v0

    goto :goto_7d

    .line 45
    .restart local v0    # "declaredService":Ljava/lang/String;
    :catch_38
    move-exception v1

    goto :goto_3b

    .line 48
    :cond_3a
    :goto_3a
    goto :goto_57

    .line 45
    :goto_3b
    nop

    .line 46
    .local v1, "e":Ljava/lang/Exception;
    const/4 v2, 0x0

    :try_start_3d
    iput-object v2, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mInstance:Lmotorola/hardware/fdrcontrol/IFdrControl;

    .line 47
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to get EM AIDL Service: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_57
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IFdrControl instance "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mInstance:Lmotorola/hardware/fdrcontrol/IFdrControl;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    .end local v0    # "declaredService":Ljava/lang/String;
    :cond_79
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils$VintfHalCache;->mInstance:Lmotorola/hardware/fdrcontrol/IFdrControl;
    :try_end_7b
    .catchall {:try_start_3d .. :try_end_7b} :catchall_36

    monitor-exit p0

    return-object v0

    .line 35
    :goto_7d
    monitor-exit p0

    throw v0
.end method
