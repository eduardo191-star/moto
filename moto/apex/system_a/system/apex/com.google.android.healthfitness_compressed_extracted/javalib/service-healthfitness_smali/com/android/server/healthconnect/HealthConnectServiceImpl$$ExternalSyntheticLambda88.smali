.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda88;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;

.field public synthetic f$1:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

.field public synthetic f$2:Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;


# virtual methods
.method public final run()V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda88;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda88;->f$1:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda88;->f$2:Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;

    .line 6
    .line 7
    const-string v2, "HealthConnectService"

    .line 8
    .line 9
    const-string v3, ": "

    .line 10
    .line 11
    :try_start_a
    invoke-interface {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;->execute()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_d} :catch_17
    .catchall {:try_start_a .. :try_end_d} :catchall_15

    .line 12
    .line 13
    .line 14
    :goto_d
    invoke-virtual {v1}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->build()Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->log()V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :catchall_15
    move-exception p0

    .line 23
    goto :goto_3a

    .line 24
    :catch_17
    move-exception v0

    .line 25
    :try_start_18
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getErrorCode(Ljava/lang/Exception;)I

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    move-result-object v5

    .line 33
    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v5

    .line 37
    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 42
    .line 43
    .line 44
    const/4 v3, 0x1

    .line 45
    if-ne v4, v3, :cond_33

    .line 46
    .line 47
    const-string v3, "errorCode should not be ERROR_UNKNOWN!"

    .line 48
    .line 49
    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    .line 51
    .line 52
    :cond_33
    invoke-virtual {v1, v4}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setHealthDataServiceApiStatusError(I)V

    .line 53
    .line 54
    .line 55
    invoke-static {p0, v0, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndThrowException(Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;Ljava/lang/Exception;I)V
    :try_end_39
    .catchall {:try_start_18 .. :try_end_39} :catchall_15

    .line 56
    .line 57
    .line 58
    goto :goto_d

    .line 59
    :goto_3a
    invoke-virtual {v1}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->build()Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    invoke-virtual {v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->log()V

    .line 64
    .line 65
    .line 66
    throw p0
.end method
