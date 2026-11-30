.class public Landroid/system/composd/IIsolatedCompilationService$Default;
.super Ljava/lang/Object;
.source "IIsolatedCompilationService.java"

# interfaces
.implements Landroid/system/composd/IIsolatedCompilationService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/composd/IIsolatedCompilationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 41
    const/4 v0, 0x0

    return-object v0
.end method

.method public startStagedApexCompile(Landroid/system/composd/ICompilationTaskCallback;)Landroid/system/composd/ICompilationTask;
    .registers 3
    .param p1, "callback"    # Landroid/system/composd/ICompilationTaskCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 22
    const/4 v0, 0x0

    return-object v0
.end method

.method public startTestCompile(BLandroid/system/composd/ICompilationTaskCallback;)Landroid/system/composd/ICompilationTask;
    .registers 4
    .param p1, "apexSource"    # B
    .param p2, "callback"    # Landroid/system/composd/ICompilationTaskCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 37
    const/4 v0, 0x0

    return-object v0
.end method
