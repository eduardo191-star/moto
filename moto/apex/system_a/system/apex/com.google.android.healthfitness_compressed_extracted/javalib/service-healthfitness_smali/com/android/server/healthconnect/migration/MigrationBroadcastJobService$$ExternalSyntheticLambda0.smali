.class public final synthetic Lcom/android/server/healthconnect/migration/MigrationBroadcastJobService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Landroid/content/Context;

.field public synthetic f$1:I


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcastJobService$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    .line 2
    .line 3
    iget p0, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcastJobService$$ExternalSyntheticLambda0;->f$1:I

    .line 4
    .line 5
    sget v1, Lcom/android/server/healthconnect/migration/MigrationBroadcastJobService;->$r8$clinit:I

    .line 6
    .line 7
    :try_start_6
    new-instance v1, Lcom/android/server/healthconnect/migration/MigrationBroadcast;

    .line 8
    .line 9
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, v1, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mContext:Landroid/content/Context;

    .line 17
    .line 18
    iput-object p0, v1, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mUser:Landroid/os/UserHandle;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1}, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->sendInvocationBroadcast()V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_19} :catch_1a

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :catch_1a
    move-exception p0

    .line 28
    const-string v0, "MigrationBroadcastJobService"

    .line 29
    .line 30
    const-string v1, "Exception while executing job : "

    .line 31
    .line 32
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 33
    .line 34
    .line 35
    return-void
.end method
