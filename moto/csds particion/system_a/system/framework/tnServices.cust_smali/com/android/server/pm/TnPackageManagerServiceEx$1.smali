.class Lcom/android/server/pm/TnPackageManagerServiceEx$1;
.super Landroid/content/BroadcastReceiver;
.source "TnPackageManagerServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/pm/TnPackageManagerServiceEx;->startWaitChannelChange()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;


# direct methods
.method constructor <init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/pm/TnPackageManagerServiceEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 865
    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$1;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 869
    const-string v0, "TnPackageManagerServiceEx"

    const-string v1, "[CCE_CHANNEL_ID_UPDATED] onReceive"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 870
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$1;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmChannelIdLock(Lcom/android/server/pm/TnPackageManagerServiceEx;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 871
    :try_start_e
    invoke-static {}, Lcom/moto/feature/Carrier;->getChannelId()Ljava/lang/String;

    move-result-object v1

    .line 872
    .local v1, "oldChannel":Ljava/lang/String;
    invoke-static {}, Lcom/moto/feature/Carrier;->getSubChannelId()Ljava/lang/String;

    move-result-object v2

    .line 873
    .local v2, "oldSubChannel":Ljava/lang/String;
    nop

    .line 874
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "channel_id"

    .line 873
    invoke-static {v3, v4}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 875
    .local v3, "curChannel":Ljava/lang/String;
    nop

    .line 876
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "sub_channel_id"

    .line 875
    invoke-static {v4, v5}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 877
    .local v4, "curSubChannel":Ljava/lang/String;
    const-string v5, "TnPackageManagerServiceEx"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[CCE_CHANNEL_ID_UPDATED] oldChannel="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", curChannel="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", oldSubChannel="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", curSubChannel="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 881
    const/4 v5, 0x0

    .line 883
    .local v5, "updatedChannel":Ljava/lang/String;
    const-string v6, "persist.sys.channel_id_brapp"

    invoke-static {v6, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 884
    iget-object v6, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$1;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v6, v3}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$muninstallBrappForSomeChannel(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/lang/String;)V

    .line 886
    invoke-static {v3}, Lcom/moto/feature/Carrier;->isValidChannelId(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_89

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_89

    .line 888
    const-string v6, "TnPackageManagerServiceEx"

    const-string v7, "[CCE_CHANNEL_ID_UPDATED] update Channel"

    invoke-static {v6, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    invoke-static {v3}, Lcom/moto/feature/Carrier;->setChannelId(Ljava/lang/String;)V

    .line 891
    iget-object v6, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$1;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v6, p1, v3}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$msendBroadcastToSettings(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/content/Context;Ljava/lang/String;)V

    .line 893
    move-object v5, v3

    .line 895
    :cond_89
    invoke-static {v4}, Lcom/moto/feature/Carrier;->isValidChannelId(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a0

    .line 896
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a0

    .line 898
    const-string v6, "TnPackageManagerServiceEx"

    const-string v7, "[CCE_CHANNEL_ID_UPDATED] update SubChannel"

    invoke-static {v6, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    invoke-static {v4}, Lcom/moto/feature/Carrier;->setSubChannelId(Ljava/lang/String;)V

    .line 900
    move-object v5, v4

    .line 904
    :cond_a0
    const-string v6, "unknown"

    invoke-virtual {v6, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ad

    .line 905
    iget-object v6, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$1;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v6}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$monChannelIdUpdatedLockedSpecial(Lcom/android/server/pm/TnPackageManagerServiceEx;)V

    .line 909
    :cond_ad
    if-nez v5, :cond_b1

    .line 910
    monitor-exit v0

    return-void

    .line 913
    :cond_b1
    iget-object v6, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$1;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v6, v5}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$monChannelIdUpdatedLocked(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/lang/String;)V

    .line 914
    .end local v1    # "oldChannel":Ljava/lang/String;
    .end local v2    # "oldSubChannel":Ljava/lang/String;
    .end local v3    # "curChannel":Ljava/lang/String;
    .end local v4    # "curSubChannel":Ljava/lang/String;
    .end local v5    # "updatedChannel":Ljava/lang/String;
    monitor-exit v0

    .line 915
    return-void

    .line 914
    :catchall_b8
    move-exception v1

    monitor-exit v0
    :try_end_ba
    .catchall {:try_start_e .. :try_end_ba} :catchall_b8

    throw v1
.end method
