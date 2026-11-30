.class Landroid/uwb/timesync/CccDkTimeSync$1;
.super Ljava/lang/Object;
.source "CccDkTimeSync.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/uwb/timesync/CccDkTimeSync;-><init>(Landroid/content/Context;Ljava/util/concurrent/Executor;Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/uwb/timesync/CccDkTimeSync;

.field final synthetic blacklist val$callback:Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;

.field final synthetic blacklist val$executor:Ljava/util/concurrent/Executor;


# direct methods
.method constructor blacklist <init>(Landroid/uwb/timesync/CccDkTimeSync;Ljava/util/concurrent/Executor;Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;)V
    .registers 4
    .param p1, "this$0"    # Landroid/uwb/timesync/CccDkTimeSync;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 85
    iput-object p1, p0, Landroid/uwb/timesync/CccDkTimeSync$1;->this$0:Landroid/uwb/timesync/CccDkTimeSync;

    iput-object p2, p0, Landroid/uwb/timesync/CccDkTimeSync$1;->val$executor:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Landroid/uwb/timesync/CccDkTimeSync$1;->val$callback:Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onServiceConnected$0(Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;)V
    .registers 1
    .param p0, "callback"    # Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;

    .line 91
    invoke-interface {p0}, Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;->onConnected()V

    return-void
.end method

.method static synthetic blacklist lambda$onServiceDisconnected$1(Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;)V
    .registers 1
    .param p0, "callback"    # Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;

    .line 102
    invoke-interface {p0}, Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;->onDisconnected()V

    return-void
.end method


# virtual methods
.method public declared-synchronized whitelist onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 8
    .param p1, "className"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    monitor-enter p0

    .line 88
    :try_start_1
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$1;->this$0:Landroid/uwb/timesync/CccDkTimeSync;

    invoke-static {p2}, Landroid/uwb/timesync/ICccDkTimeSync$Stub;->asInterface(Landroid/os/IBinder;)Landroid/uwb/timesync/ICccDkTimeSync;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/uwb/timesync/CccDkTimeSync;->-$$Nest$fputmService(Landroid/uwb/timesync/CccDkTimeSync;Landroid/uwb/timesync/ICccDkTimeSync;)V

    .line 89
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_2c

    .line 91
    .local v0, "token":J
    :try_start_e
    iget-object v2, p0, Landroid/uwb/timesync/CccDkTimeSync$1;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v3, p0, Landroid/uwb/timesync/CccDkTimeSync$1;->val$callback:Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;

    new-instance v4, Landroid/uwb/timesync/CccDkTimeSync$1$$ExternalSyntheticLambda1;

    invoke-direct {v4, v3}, Landroid/uwb/timesync/CccDkTimeSync$1$$ExternalSyntheticLambda1;-><init>(Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;)V

    invoke-interface {v2, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_27

    .line 93
    :try_start_1a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 94
    nop

    .line 95
    const-string v2, "CccDkTimeSync"

    const-string v3, "Service onServiceConnected"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_2c

    .line 96
    monitor-exit p0

    return-void

    .line 93
    .end local p0    # "this":Landroid/uwb/timesync/CccDkTimeSync$1;
    :catchall_27
    move-exception v2

    :try_start_28
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 94
    throw v2

    .line 87
    .end local v0    # "token":J
    .end local p1    # "className":Landroid/content/ComponentName;
    .end local p2    # "service":Landroid/os/IBinder;
    :catchall_2c
    move-exception p1

    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_28 .. :try_end_2e} :catchall_2c

    throw p1
.end method

.method public whitelist onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 7
    .param p1, "className"    # Landroid/content/ComponentName;

    .line 99
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$1;->this$0:Landroid/uwb/timesync/CccDkTimeSync;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/uwb/timesync/CccDkTimeSync;->-$$Nest$fputmService(Landroid/uwb/timesync/CccDkTimeSync;Landroid/uwb/timesync/ICccDkTimeSync;)V

    .line 100
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 102
    .local v0, "token":J
    :try_start_a
    iget-object v2, p0, Landroid/uwb/timesync/CccDkTimeSync$1;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v3, p0, Landroid/uwb/timesync/CccDkTimeSync$1;->val$callback:Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;

    new-instance v4, Landroid/uwb/timesync/CccDkTimeSync$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Landroid/uwb/timesync/CccDkTimeSync$1$$ExternalSyntheticLambda0;-><init>(Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;)V

    invoke-interface {v2, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_22

    .line 104
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 105
    nop

    .line 106
    const-string v2, "CccDkTimeSync"

    const-string v3, "Service onServiceDisconnected"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    return-void

    .line 104
    :catchall_22
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 105
    throw v2
.end method
