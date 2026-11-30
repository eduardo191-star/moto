.class Lcom/android/server/pm/PackageInstallerSession$5;
.super Landroid/content/pm/IPackageInstallObserver2$Stub;
.source "PackageInstallerSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/pm/PackageInstallerSession;->createInstallingSession(Ljava/util/concurrent/CompletableFuture;)Lcom/android/server/pm/InstallingSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/pm/PackageInstallerSession;

.field final synthetic val$future:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method constructor <init>(Lcom/android/server/pm/PackageInstallerSession;Ljava/util/concurrent/CompletableFuture;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/pm/PackageInstallerSession;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 3197
    iput-object p1, p0, Lcom/android/server/pm/PackageInstallerSession$5;->this$0:Lcom/android/server/pm/PackageInstallerSession;

    iput-object p2, p0, Lcom/android/server/pm/PackageInstallerSession$5;->val$future:Ljava/util/concurrent/CompletableFuture;

    invoke-direct {p0}, Landroid/content/pm/IPackageInstallObserver2$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onPackageInstalled(Ljava/lang/String;ILjava/lang/String;Landroid/os/Bundle;)V
    .registers 10
    .param p1, "basePackageName"    # Ljava/lang/String;
    .param p2, "returnCode"    # I
    .param p3, "msg"    # Ljava/lang/String;
    .param p4, "extras"    # Landroid/os/Bundle;

    .line 3206
    const/4 v0, 0x1

    if-ne p2, v0, :cond_68

    .line 3208
    new-instance v0, Lcom/android/server/pm/PackageInstallerSession$InstallResult;

    iget-object v1, p0, Lcom/android/server/pm/PackageInstallerSession$5;->this$0:Lcom/android/server/pm/PackageInstallerSession;

    invoke-direct {v0, v1, p4}, Lcom/android/server/pm/PackageInstallerSession$InstallResult;-><init>(Lcom/android/server/pm/PackageInstallerSession;Landroid/os/Bundle;)V

    .line 3209
    .local v0, "installResult":Lcom/android/server/pm/PackageInstallerSession$InstallResult;
    iget-object v1, p0, Lcom/android/server/pm/PackageInstallerSession$5;->val$future:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 3210
    iget-object v1, p0, Lcom/android/server/pm/PackageInstallerSession$5;->this$0:Lcom/android/server/pm/PackageInstallerSession;

    invoke-static {v1}, Lcom/android/server/pm/PackageInstallerSession;->-$$Nest$fgetstartInstallTime(Lcom/android/server/pm/PackageInstallerSession;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_67

    .line 3211
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/android/server/pm/PackageInstallerSession$5;->this$0:Lcom/android/server/pm/PackageInstallerSession;

    invoke-static {v3}, Lcom/android/server/pm/PackageInstallerSession;->-$$Nest$fgetstartInstallTime(Lcom/android/server/pm/PackageInstallerSession;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 3212
    .local v1, "installTime":J
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v3

    if-eqz v3, :cond_49

    .line 3213
    new-instance v3, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v4, 0x2fcd8c85

    invoke-direct {v3, v4}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3214
    .local v3, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    const-string/jumbo v4, "packageName"

    invoke-virtual {v3, v4, p1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3215
    const-string/jumbo v4, "installTime"

    invoke-virtual {v3, v4, v1, v2}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;J)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3216
    iget-object v4, p0, Lcom/android/server/pm/PackageInstallerSession$5;->this$0:Lcom/android/server/pm/PackageInstallerSession;

    invoke-static {v4}, Lcom/android/server/pm/PackageInstallerSession;->-$$Nest$fgetmContext(Lcom/android/server/pm/PackageInstallerSession;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3218
    .end local v3    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_49
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " install time ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PackageInstallerSession"

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3221
    .end local v0    # "installResult":Lcom/android/server/pm/PackageInstallerSession$InstallResult;
    .end local v1    # "installTime":J
    :cond_67
    goto :goto_72

    .line 3222
    :cond_68
    iget-object v0, p0, Lcom/android/server/pm/PackageInstallerSession$5;->val$future:Ljava/util/concurrent/CompletableFuture;

    new-instance v1, Lcom/android/server/pm/PackageManagerException;

    invoke-direct {v1, p2, p3}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 3224
    :goto_72
    return-void
.end method

.method public onUserActionRequired(Landroid/content/Intent;)V
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 3200
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
