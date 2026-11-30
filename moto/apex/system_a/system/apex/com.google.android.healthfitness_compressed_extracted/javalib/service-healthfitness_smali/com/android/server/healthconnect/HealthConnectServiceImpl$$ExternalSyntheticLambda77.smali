.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;

.field public synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;->$r8$classId:I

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
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_3a

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;->f$0:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;

    .line 9
    .line 10
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;->f$1:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;

    .line 13
    .line 14
    :try_start_d
    invoke-interface {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;->execute()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_10} :catch_11

    .line 15
    .line 16
    .line 17
    goto :goto_2c

    .line 18
    :catch_11
    move-exception v0

    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    const-string v2, ": "

    .line 28
    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    const-string v2, "HealthConnectService"

    .line 34
    .line 35
    invoke-static {v2, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 36
    .line 37
    .line 38
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getErrorCode(Ljava/lang/Exception;)I

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    invoke-static {p0, v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndThrowException(Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;Ljava/lang/Exception;I)V

    .line 43
    .line 44
    .line 45
    :goto_2c
    return-void

    .line 46
    :pswitch_2d
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;->f$0:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 49
    .line 50
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;->f$1:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast p0, Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;

    .line 53
    .line 54
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$getHealthConnectDataState$30(Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;)V

    .line 55
    .line 56
    .line 57
    return-void

    .line 58
    nop

    .line 59
    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2d
    .end packed-switch
.end method
