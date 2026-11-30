.class Lcom/android/server/am/ProcessList$1;
.super Ljava/lang/Object;
.source "ProcessList.java"

# interfaces
.implements Lcom/android/server/am/OomConnection$OomConnectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/am/ProcessList;->init(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ActiveUids;Lcom/android/server/compat/PlatformCompat;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/am/ProcessList;


# direct methods
.method constructor <init>(Lcom/android/server/am/ProcessList;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/am/ProcessList;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 910
    iput-object p1, p0, Lcom/android/server/am/ProcessList$1;->this$0:Lcom/android/server/am/ProcessList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleOomEvent([Landroid/os/OomKillRecord;)V
    .registers 12
    .param p1, "oomKills"    # [Landroid/os/OomKillRecord;

    .line 913
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_31

    aget-object v2, p1, v1

    .line 914
    .local v2, "oomKill":Landroid/os/OomKillRecord;
    iget-object v3, p0, Lcom/android/server/am/ProcessList$1;->this$0:Lcom/android/server/am/ProcessList;

    iget-object v3, v3, Lcom/android/server/am/ProcessList;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v3

    .line 915
    :try_start_e
    iget-object v4, p0, Lcom/android/server/am/ProcessList$1;->this$0:Lcom/android/server/am/ProcessList;

    .line 916
    invoke-virtual {v2}, Landroid/os/OomKillRecord;->getPid()I

    move-result v5

    .line 917
    invoke-virtual {v2}, Landroid/os/OomKillRecord;->getUid()I

    move-result v6

    const-string/jumbo v9, "oom"

    .line 915
    const/4 v7, 0x3

    const/16 v8, 0x1e

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/am/ProcessList;->noteAppKill(IIIILjava/lang/String;)V

    .line 922
    invoke-virtual {v2}, Landroid/os/OomKillRecord;->logKillOccurred()V

    .line 923
    monitor-exit v3
    :try_end_25
    .catchall {:try_start_e .. :try_end_25} :catchall_2b

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 913
    .end local v2    # "oomKill":Landroid/os/OomKillRecord;
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 923
    .restart local v2    # "oomKill":Landroid/os/OomKillRecord;
    :catchall_2b
    move-exception v0

    :try_start_2c
    monitor-exit v3
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v0

    .line 925
    .end local v2    # "oomKill":Landroid/os/OomKillRecord;
    :cond_31
    return-void
.end method
