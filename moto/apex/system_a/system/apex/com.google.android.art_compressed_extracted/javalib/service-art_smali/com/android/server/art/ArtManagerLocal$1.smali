.class Lcom/android/server/art/ArtManagerLocal$1;
.super Landroid/content/BroadcastReceiver;
.source "ArtManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/art/ArtManagerLocal;->systemReady()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/art/ArtManagerLocal;


# direct methods
.method constructor <init>(Lcom/android/server/art/ArtManagerLocal;)V
    .registers 2

    .line 1043
    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$1;->this$0:Lcom/android/server/art/ArtManagerLocal;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1046
    const-string p2, "ACTION_BOOT_COMPLETED onReceive"

    invoke-static {p2}, Lcom/android/server/art/AsLog;->d(Ljava/lang/String;)V

    .line 1047
    invoke-virtual {p1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1049
    iget-object p1, p0, Lcom/android/server/art/ArtManagerLocal$1;->this$0:Lcom/android/server/art/ArtManagerLocal;

    invoke-static {p1}, Lcom/android/server/art/ArtManagerLocal;->-$$Nest$fgetmShouldCommitPreRebootStagedFiles(Lcom/android/server/art/ArtManagerLocal;)Z

    move-result p1

    if-eqz p1, :cond_58

    .line 1050
    invoke-static {}, Lcom/android/server/art/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    if-eqz p1, :cond_50

    .line 1054
    iget-object p1, p0, Lcom/android/server/art/ArtManagerLocal$1;->this$0:Lcom/android/server/art/ArtManagerLocal;

    invoke-static {p1}, Lcom/android/server/art/ArtManagerLocal;->-$$Nest$fgetmInjector(Lcom/android/server/art/ArtManagerLocal;)Lcom/android/server/art/ArtManagerLocal$Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/art/ArtManagerLocal$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object p1

    .line 1055
    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object p1

    .line 1056
    :try_start_24
    iget-object p2, p0, Lcom/android/server/art/ArtManagerLocal$1;->this$0:Lcom/android/server/art/ArtManagerLocal;

    const/4 v0, 0x1

    invoke-static {p2, p1, v0}, Lcom/android/server/art/ArtManagerLocal;->-$$Nest$mcommitPreRebootStagedFiles(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Z)V
    :try_end_2a
    .catchall {:try_start_24 .. :try_end_2a} :catchall_44

    if-eqz p1, :cond_2f

    .line 1057
    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    .line 1058
    :cond_2f
    iget-object p1, p0, Lcom/android/server/art/ArtManagerLocal$1;->this$0:Lcom/android/server/art/ArtManagerLocal;

    invoke-static {p1}, Lcom/android/server/art/ArtManagerLocal;->-$$Nest$fgetmStatsAfterRebootSession(Lcom/android/server/art/ArtManagerLocal;)Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->reportAsync()V

    .line 1059
    iget-object p1, p0, Lcom/android/server/art/ArtManagerLocal$1;->this$0:Lcom/android/server/art/ArtManagerLocal;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/android/server/art/ArtManagerLocal;->-$$Nest$fputmStatsAfterRebootSession(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;)V

    .line 1061
    const-string p1, "Pre-reboot staged files committed"

    invoke-static {p1}, Lcom/android/server/art/AsLog;->d(Ljava/lang/String;)V

    goto :goto_58

    :catchall_44
    move-exception p0

    if-eqz p1, :cond_4f

    .line 1054
    :try_start_47
    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4b

    goto :goto_4f

    :catchall_4b
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4f
    :goto_4f
    throw p0

    .line 1051
    :cond_50
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Broadcast receiver unexpectedly called"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1068
    :cond_58
    :goto_58
    iget-object p1, p0, Lcom/android/server/art/ArtManagerLocal$1;->this$0:Lcom/android/server/art/ArtManagerLocal;

    invoke-static {p1}, Lcom/android/server/art/ArtManagerLocal;->-$$Nest$fgetmShouldRunPostUnattendedRebootJobLock(Lcom/android/server/art/ArtManagerLocal;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1069
    :try_start_5f
    iget-object p2, p0, Lcom/android/server/art/ArtManagerLocal$1;->this$0:Lcom/android/server/art/ArtManagerLocal;

    invoke-static {p2}, Lcom/android/server/art/ArtManagerLocal;->-$$Nest$fgetmShouldRunPostUnattendedRebootJob(Lcom/android/server/art/ArtManagerLocal;)Z

    move-result p2

    if-eqz p2, :cond_75

    .line 1070
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$1;->this$0:Lcom/android/server/art/ArtManagerLocal;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal;->getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;

    move-result-object p0

    sget-object p2, Lcom/android/server/art/BackgroundDexoptJob$JobType;->POST_UNATTENDED_REBOOT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    invoke-virtual {p0, p2}, Lcom/android/server/art/BackgroundDexoptJob;->schedule(Lcom/android/server/art/BackgroundDexoptJob$JobType;)I

    goto :goto_75

    :catchall_73
    move-exception p0

    goto :goto_77

    .line 1073
    :cond_75
    :goto_75
    monitor-exit p1

    return-void

    :goto_77
    monitor-exit p1
    :try_end_78
    .catchall {:try_start_5f .. :try_end_78} :catchall_73

    throw p0
.end method
