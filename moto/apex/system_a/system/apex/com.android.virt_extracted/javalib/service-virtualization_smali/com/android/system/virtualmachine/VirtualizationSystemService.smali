.class public Lcom/android/system/virtualmachine/VirtualizationSystemService;
.super Lcom/android/server/SystemService;
.source "VirtualizationSystemService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;
    }
.end annotation


# static fields
.field private static final SERVICE_NAME:Ljava/lang/String; = "android.system.virtualizationmaintenance"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mHandler:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/system/virtualmachine/VirtualizationSystemService;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyAppRemoved(Lcom/android/system/virtualmachine/VirtualizationSystemService;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->notifyAppRemoved(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyUserRemoved(Lcom/android/system/virtualmachine/VirtualizationSystemService;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->notifyUserRemoved(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/android/system/virtualmachine/VirtualizationSystemService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 42
    const-class v0, Lcom/android/system/virtualmachine/VirtualizationSystemService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/system/virtualmachine/VirtualizationSystemService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 47
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 48
    return-void
.end method

.method static connectToMaintenanceService()Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
    .registers 4

    .line 85
    const-string v0, "android.system.virtualizationmaintenance"

    invoke-static {v0}, Landroid/os/ServiceManager;->waitForService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 86
    .local v0, "binder":Landroid/os/IBinder;
    nop

    .line 87
    invoke-static {v0}, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Stub;->asInterface(Landroid/os/IBinder;)Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;

    move-result-object v1

    .line 88
    .local v1, "maintenance":Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
    if-eqz v1, :cond_e

    .line 91
    return-object v1

    .line 89
    :cond_e
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Failed to connect to android.system.virtualizationmaintenance"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private notifyAppRemoved(I)V
    .registers 5
    .param p1, "uid"    # I

    .line 68
    :try_start_0
    invoke-static {}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->connectToMaintenanceService()Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;

    move-result-object v0

    .line 69
    .local v0, "maintenance":Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;->appRemoved(II)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    .line 72
    .end local v0    # "maintenance":Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
    goto :goto_18

    .line 70
    :catch_10
    move-exception v0

    .line 71
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/android/system/virtualmachine/VirtualizationSystemService;->TAG:Ljava/lang/String;

    const-string v2, "notifyAppRemoved failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_18
    return-void
.end method

.method private notifyUserRemoved(I)V
    .registers 5
    .param p1, "userId"    # I

    .line 77
    :try_start_0
    invoke-static {}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->connectToMaintenanceService()Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;

    move-result-object v0

    .line 78
    .local v0, "maintenance":Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
    invoke-interface {v0, p1}, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;->userRemoved(I)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    .line 81
    .end local v0    # "maintenance":Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
    goto :goto_10

    .line 79
    :catch_8
    move-exception v0

    .line 80
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/android/system/virtualmachine/VirtualizationSystemService;->TAG:Ljava/lang/String;

    const-string v2, "notifyUserRemoved failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 82
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_10
    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 4
    .param p1, "phase"    # I

    .line 58
    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_5

    return-void

    .line 60
    :cond_5
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService;->mHandler:Landroid/os/Handler;

    .line 61
    new-instance v0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;-><init>(Lcom/android/system/virtualmachine/VirtualizationSystemService;Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver-IA;)V

    invoke-virtual {v0}, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->registerForBroadcasts()V

    .line 63
    invoke-virtual {p0}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/job/JobScheduler;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/job/JobScheduler;

    invoke-static {v0}, Lcom/android/system/virtualmachine/SecretkeeperJobService;->scheduleJob(Landroid/app/job/JobScheduler;)V

    .line 64
    return-void
.end method

.method public onStart()V
    .registers 1

    .line 54
    return-void
.end method
