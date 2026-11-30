.class public Lcom/android/server/scheduling/RebootReadinessManagerService$Lifecycle;
.super Lcom/android/server/SystemService;
.source "RebootReadinessManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/scheduling/RebootReadinessManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Lifecycle"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 252
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onStart()V
    .registers 3

    .line 257
    new-instance v0, Lcom/android/server/scheduling/RebootReadinessManagerService;

    .line 258
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/scheduling/RebootReadinessManagerService;-><init>(Landroid/content/Context;)V

    .line 259
    const-string v1, "reboot_readiness"

    invoke-virtual {p0, v1, v0}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method
