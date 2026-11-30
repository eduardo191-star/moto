.class Lcom/android/server/pm/TnPackageManagerServiceEx$3;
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

    .line 947
    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$3;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 950
    const-string v0, "TnPackageManagerServiceEx"

    const-string v1, "[CCE_SUB_CHANNEL_ID_READY] onReceive"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 951
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$3;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmChannelIdLock(Lcom/android/server/pm/TnPackageManagerServiceEx;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 952
    :try_start_e
    invoke-static {}, Lcom/moto/feature/Carrier;->getSubChannelId()Ljava/lang/String;

    move-result-object v1

    .line 953
    .local v1, "oldSubChannel":Ljava/lang/String;
    nop

    .line 954
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "sub_channel_id"

    .line 953
    invoke-static {v2, v3}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 955
    .local v2, "curSubChannel":Ljava/lang/String;
    const-string v3, "TnPackageManagerServiceEx"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[CCE_SUB_CHANNEL_ID_READY] oldSubChannel="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", curSubChannel:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 959
    const-string v3, "unknown"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4c

    .line 960
    iget-object v3, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$3;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v3}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$monChannelIdUpdatedLockedSpecial(Lcom/android/server/pm/TnPackageManagerServiceEx;)V

    .line 964
    :cond_4c
    invoke-static {v2}, Lcom/moto/feature/Carrier;->isValidChannelId(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_63

    .line 965
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_59

    goto :goto_63

    .line 969
    :cond_59
    invoke-static {v2}, Lcom/moto/feature/Carrier;->setSubChannelId(Ljava/lang/String;)V

    .line 970
    iget-object v3, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$3;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v3, v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$monChannelIdUpdatedLocked(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/lang/String;)V

    .line 971
    .end local v1    # "oldSubChannel":Ljava/lang/String;
    .end local v2    # "curSubChannel":Ljava/lang/String;
    monitor-exit v0

    .line 972
    return-void

    .line 966
    .restart local v1    # "oldSubChannel":Ljava/lang/String;
    .restart local v2    # "curSubChannel":Ljava/lang/String;
    :cond_63
    :goto_63
    monitor-exit v0

    return-void

    .line 971
    .end local v1    # "oldSubChannel":Ljava/lang/String;
    .end local v2    # "curSubChannel":Ljava/lang/String;
    :catchall_65
    move-exception v1

    monitor-exit v0
    :try_end_67
    .catchall {:try_start_e .. :try_end_67} :catchall_65

    throw v1
.end method
