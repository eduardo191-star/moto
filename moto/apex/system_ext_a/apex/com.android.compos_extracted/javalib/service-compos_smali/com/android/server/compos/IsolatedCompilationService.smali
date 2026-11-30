.class public Lcom/android/server/compos/IsolatedCompilationService;
.super Lcom/android/server/SystemService;
.source "IsolatedCompilationService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/android/server/compos/IsolatedCompilationService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 42
    const-class v0, Lcom/android/server/compos/IsolatedCompilationService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/compos/IsolatedCompilationService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 45
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 46
    return-void
.end method

.method private static isIsolatedCompilationSupported()Z
    .registers 3

    .line 78
    invoke-static {}, Landroid/sysprop/HypervisorProperties;->hypervisor_protected_vm_supported()Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 79
    const/4 v0, 0x1

    return v0

    .line 83
    :cond_17
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 84
    invoke-static {}, Landroid/sysprop/HypervisorProperties;->hypervisor_vm_supported()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 87
    :cond_2c
    return v1
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 5
    .param p1, "phase"    # I

    .line 56
    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_5

    return-void

    .line 58
    :cond_5
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationService;->isIsolatedCompilationSupported()Z

    move-result v0

    if-nez v0, :cond_13

    .line 59
    sget-object v0, Lcom/android/server/compos/IsolatedCompilationService;->TAG:Ljava/lang/String;

    const-string v1, "Isolated compilation not supported, not scheduling job"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    return-void

    .line 64
    :cond_13
    invoke-virtual {p0}, Lcom/android/server/compos/IsolatedCompilationService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/job/JobScheduler;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/job/JobScheduler;

    .line 65
    .local v0, "scheduler":Landroid/app/job/JobScheduler;
    if-nez v0, :cond_29

    .line 66
    sget-object v1, Lcom/android/server/compos/IsolatedCompilationService;->TAG:Ljava/lang/String;

    const-string v2, "No scheduler"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    return-void

    .line 70
    :cond_29
    invoke-static {v0}, Lcom/android/server/compos/IsolatedCompilationService$StagedApexObserver;->registerForStagedApexUpdates(Landroid/app/job/JobScheduler;)V

    .line 71
    return-void
.end method

.method public onStart()V
    .registers 1

    .line 52
    return-void
.end method
