.class Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;
.super Landroid/content/pm/IStagedApexObserver$Stub;
.source "IsolatedCompilationService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/compos/IsolatedCompilationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StagedApexObserver"
.end annotation


# instance fields
.field private final mPackageNative:Landroid/content/pm/IPackageManagerNative;

.field private final mScheduler:Landroid/app/job/JobScheduler;


# direct methods
.method private constructor <init>(Landroid/app/job/JobScheduler;Landroid/content/pm/IPackageManagerNative;)V
    .registers 3
    .param p1, "scheduler"    # Landroid/app/job/JobScheduler;
    .param p2, "packageNative"    # Landroid/content/pm/IPackageManagerNative;

    .line 114
    invoke-direct {p0}, Landroid/content/pm/IStagedApexObserver$Stub;-><init>()V

    .line 115
    iput-object p1, p0, Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;->mScheduler:Landroid/app/job/JobScheduler;

    .line 116
    iput-object p2, p0, Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;->mPackageNative:Landroid/content/pm/IPackageManagerNative;

    .line 117
    return-void
.end method

.method static registerForStagedApexUpdates(Landroid/app/job/JobScheduler;)V
    .registers 6
    .param p0, "scheduler"    # Landroid/app/job/JobScheduler;

    .line 95
    nop

    .line 96
    const-string v0, "package_native"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 95
    invoke-static {v0}, Landroid/content/pm/IPackageManagerNative$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/pm/IPackageManagerNative;

    move-result-object v0

    .line 97
    .local v0, "packageNative":Landroid/content/pm/IPackageManagerNative;
    if-nez v0, :cond_17

    .line 98
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "No IPackageManagerNative"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    return-void

    .line 102
    :cond_17
    new-instance v1, Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;

    invoke-direct {v1, p0, v0}, Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;-><init>(Landroid/app/job/JobScheduler;Landroid/content/pm/IPackageManagerNative;)V

    .line 104
    .local v1, "observer":Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;
    :try_start_1c
    invoke-interface {v0, v1}, Landroid/content/pm/IPackageManagerNative;->registerStagedApexObserver(Landroid/content/pm/IStagedApexObserver;)V

    .line 107
    invoke-interface {v0}, Landroid/content/pm/IPackageManagerNative;->getStagedApexModuleNames()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;->checkModules([Ljava/lang/String;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_26} :catch_27

    .line 110
    goto :goto_31

    .line 108
    :catch_27
    move-exception v2

    .line 109
    .local v2, "e":Landroid/os/RemoteException;
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Failed to initialize observer"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_31
    return-void
.end method


# virtual methods
.method checkModules([Ljava/lang/String;)V
    .registers 10
    .param p1, "moduleNames"    # [Ljava/lang/String;

    .line 126
    iget-object v0, p0, Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;->mScheduler:Landroid/app/job/JobScheduler;

    invoke-static {v0}, Lcom/android/server/compos/IsolatedCompilationJobService;->isStagedApexJobScheduled(Landroid/app/job/JobScheduler;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 127
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Job already scheduled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    return-void

    .line 131
    :cond_12
    const/4 v0, 0x0

    .line 132
    .local v0, "needCompilation":Z
    array-length v1, p1

    const/4 v2, 0x0

    :goto_15
    if-ge v2, v1, :cond_60

    aget-object v3, p1, v2

    .line 134
    .local v3, "moduleName":Ljava/lang/String;
    :try_start_19
    iget-object v4, p0, Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;->mPackageNative:Landroid/content/pm/IPackageManagerNative;

    invoke-interface {v4, v3}, Landroid/content/pm/IPackageManagerNative;->getStagedApexInfo(Ljava/lang/String;)Landroid/content/pm/StagedApexInfo;

    move-result-object v4

    .line 135
    .local v4, "apexInfo":Landroid/content/pm/StagedApexInfo;
    if-eqz v4, :cond_41

    iget-boolean v5, v4, Landroid/content/pm/StagedApexInfo;->hasClassPathJars:Z

    if-eqz v5, :cond_41

    .line 136
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Classpath affecting module updated: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3f
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_3f} :catch_42

    .line 137
    const/4 v0, 0x1

    .line 138
    goto :goto_60

    .line 142
    .end local v4    # "apexInfo":Landroid/content/pm/StagedApexInfo;
    :cond_41
    goto :goto_5d

    .line 140
    :catch_42
    move-exception v4

    .line 141
    .local v4, "e":Landroid/os/RemoteException;
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed to get getStagedApexInfo for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    .end local v3    # "moduleName":Ljava/lang/String;
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_5d
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 144
    :cond_60
    :goto_60
    if-eqz v0, :cond_67

    .line 145
    iget-object v1, p0, Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;->mScheduler:Landroid/app/job/JobScheduler;

    invoke-static {v1}, Lcom/android/server/compos/IsolatedCompilationJobService;->scheduleStagedApexJob(Landroid/app/job/JobScheduler;)V

    .line 147
    :cond_67
    return-void
.end method

.method public onApexStaged(Landroid/content/pm/ApexStagedEvent;)V
    .registers 4
    .param p1, "event"    # Landroid/content/pm/ApexStagedEvent;

    .line 121
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onApexStaged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    iget-object v0, p1, Landroid/content/pm/ApexStagedEvent;->stagedApexModuleNames:[Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;->checkModules([Ljava/lang/String;)V

    .line 123
    return-void
.end method
