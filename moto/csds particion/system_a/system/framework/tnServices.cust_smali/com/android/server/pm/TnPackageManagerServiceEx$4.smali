.class Lcom/android/server/pm/TnPackageManagerServiceEx$4;
.super Landroid/database/ContentObserver;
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
.method constructor <init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/os/Handler;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/pm/TnPackageManagerServiceEx;
    .param p2, "arg0"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 978
    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$4;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 8
    .param p1, "selfChange"    # Z

    .line 981
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 982
    const-string v0, "TnPackageManagerServiceEx"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[MotorolaSettings] onChange selfChange="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 983
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$4;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmChannelIdLock(Lcom/android/server/pm/TnPackageManagerServiceEx;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 984
    :try_start_22
    invoke-static {}, Lcom/moto/feature/Carrier;->getSubChannelId()Ljava/lang/String;

    move-result-object v1

    .line 985
    .local v1, "oldSubChannel":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$4;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/content/Context;

    move-result-object v2

    .line 986
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "sub_channel_id"

    .line 985
    invoke-static {v2, v3}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 989
    .local v2, "curSubChannel":Ljava/lang/String;
    const-string v3, "TnPackageManagerServiceEx"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[MotorolaSettings] oldSubChannel="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", curSubChannel="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 993
    const-string v3, "unknown"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_65

    .line 994
    iget-object v3, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$4;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v3}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$monChannelIdUpdatedLockedSpecial(Lcom/android/server/pm/TnPackageManagerServiceEx;)V

    .line 998
    :cond_65
    invoke-static {v2}, Lcom/moto/feature/Carrier;->isValidChannelId(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7c

    .line 999
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_72

    goto :goto_7c

    .line 1003
    :cond_72
    invoke-static {v2}, Lcom/moto/feature/Carrier;->setSubChannelId(Ljava/lang/String;)V

    .line 1004
    iget-object v3, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$4;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v3, v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$monChannelIdUpdatedLocked(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/lang/String;)V

    .line 1005
    .end local v1    # "oldSubChannel":Ljava/lang/String;
    .end local v2    # "curSubChannel":Ljava/lang/String;
    monitor-exit v0

    .line 1006
    return-void

    .line 1000
    .restart local v1    # "oldSubChannel":Ljava/lang/String;
    .restart local v2    # "curSubChannel":Ljava/lang/String;
    :cond_7c
    :goto_7c
    monitor-exit v0

    return-void

    .line 1005
    .end local v1    # "oldSubChannel":Ljava/lang/String;
    .end local v2    # "curSubChannel":Ljava/lang/String;
    :catchall_7e
    move-exception v1

    monitor-exit v0
    :try_end_80
    .catchall {:try_start_22 .. :try_end_80} :catchall_7e

    throw v1
.end method
