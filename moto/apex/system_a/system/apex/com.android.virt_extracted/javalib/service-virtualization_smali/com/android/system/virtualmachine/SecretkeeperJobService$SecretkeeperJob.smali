.class Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;
.super Ljava/lang/Object;
.source "SecretkeeperJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/system/virtualmachine/SecretkeeperJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SecretkeeperJob"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob$Callback;
    }
.end annotation


# instance fields
.field private mPackageManager:Landroid/content/pm/PackageManager;

.field private volatile mStopRequested:Z

.field private final mUserManager:Lcom/android/server/pm/UserManagerInternal;


# direct methods
.method static bridge synthetic -$$Nest$fgetmPackageManager(Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;)Landroid/content/pm/PackageManager;
    .registers 1

    iget-object p0, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->mPackageManager:Landroid/content/pm/PackageManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStopRequested(Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->mStopRequested:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserManager(Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;)Lcom/android/server/pm/UserManagerInternal;
    .registers 1

    iget-object p0, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->mUserManager:Lcom/android/server/pm/UserManagerInternal;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/pm/PackageManager;)V
    .registers 3
    .param p1, "packageManager"    # Landroid/content/pm/PackageManager;

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    const-class v0, Lcom/android/server/pm/UserManagerInternal;

    .line 117
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserManagerInternal;

    iput-object v0, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->mUserManager:Lcom/android/server/pm/UserManagerInternal;

    .line 118
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->mStopRequested:Z

    .line 122
    iput-object p1, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 123
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 127
    invoke-static {}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->connectToMaintenanceService()Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;

    move-result-object v0

    .line 128
    .local v0, "maintenance":Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
    new-instance v1, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob$Callback;

    invoke-direct {v1, p0}, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob$Callback;-><init>(Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;)V

    invoke-interface {v0, v1}, Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;->performReconciliation(Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;)V

    .line 129
    return-void
.end method

.method public stop()V
    .registers 2

    .line 132
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->mStopRequested:Z

    .line 133
    return-void
.end method
