.class public final synthetic Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_2e

    .line 6
    .line 7
    .line 8
    check-cast p0, Ljava/lang/Runnable;

    .line 9
    .line 10
    :try_start_9
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_c} :catch_d

    .line 11
    .line 12
    .line 13
    goto :goto_15

    .line 14
    :catch_d
    move-exception p0

    .line 15
    const-string v0, "HealthConnectScheduler"

    .line 16
    .line 17
    const-string v1, "Internal task schedule failed"

    .line 18
    .line 19
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 20
    .line 21
    .line 22
    :goto_15
    return-void

    .line 23
    :pswitch_16
    check-cast p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 24
    .line 25
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mRoundRobinScheduler:Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;

    .line 26
    .line 27
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->getNextTask()Ljava/lang/Runnable;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :pswitch_22
    check-cast p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 36
    .line 37
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mRoundRobinScheduler:Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;

    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->getNextTask()Ljava/lang/Runnable;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_22
        :pswitch_16
    .end packed-switch
.end method
