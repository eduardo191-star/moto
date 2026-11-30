.class Lcom/android/server/art/ArtManagerLocal$2;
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

    .line 1079
    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$2;->this$0:Lcom/android/server/art/ArtManagerLocal;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1082
    const-string p2, "ACTION_USER_PRESENT onReceive"

    invoke-static {p2}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;)V

    .line 1083
    invoke-virtual {p1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1085
    iget-object p1, p0, Lcom/android/server/art/ArtManagerLocal$2;->this$0:Lcom/android/server/art/ArtManagerLocal;

    invoke-static {p1}, Lcom/android/server/art/ArtManagerLocal;->-$$Nest$fgetmShouldRunPostUnattendedRebootJobLock(Lcom/android/server/art/ArtManagerLocal;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1086
    :try_start_f
    iget-object p2, p0, Lcom/android/server/art/ArtManagerLocal$2;->this$0:Lcom/android/server/art/ArtManagerLocal;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/android/server/art/ArtManagerLocal;->-$$Nest$fputmShouldRunPostUnattendedRebootJob(Lcom/android/server/art/ArtManagerLocal;Z)V

    .line 1087
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$2;->this$0:Lcom/android/server/art/ArtManagerLocal;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal;->getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;

    move-result-object p0

    sget-object p2, Lcom/android/server/art/BackgroundDexoptJob$JobType;->POST_UNATTENDED_REBOOT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    invoke-virtual {p0, p2}, Lcom/android/server/art/BackgroundDexoptJob;->unschedule(Lcom/android/server/art/BackgroundDexoptJob$JobType;)V

    .line 1089
    monitor-exit p1

    return-void

    :catchall_22
    move-exception p0

    monitor-exit p1
    :try_end_24
    .catchall {:try_start_f .. :try_end_24} :catchall_22

    throw p0
.end method
