.class public Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;
.super Ljava/lang/Object;
.source "ReleaseLockApplier.java"


# instance fields
.field private final mEnforceLock:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithParam;

.field private final mReleaseLock:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithReturn;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithReturn;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithParam;)V
    .registers 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;->mReleaseLock:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithReturn;

    .line 13
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;->mEnforceLock:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithParam;

    return-void
.end method


# virtual methods
.method public apply(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithException;)V
    .registers 5

    .line 17
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;->mReleaseLock:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithReturn;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithReturn;->run()Ljava/lang/Object;

    move-result-object v0

    .line 20
    :try_start_6
    invoke-interface {p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithException;->run()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_9} :catch_11
    .catchall {:try_start_6 .. :try_end_9} :catchall_f

    .line 24
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;->mEnforceLock:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithParam;

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithParam;->run(Ljava/lang/Object;)V

    return-void

    :catchall_f
    move-exception p1

    goto :goto_1a

    :catch_11
    move-exception p1

    .line 22
    :try_start_12
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Error applying runnable with lock down."

    invoke-direct {v1, v2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_1a
    .catchall {:try_start_12 .. :try_end_1a} :catchall_f

    .line 24
    :goto_1a
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;->mEnforceLock:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithParam;

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithParam;->run(Ljava/lang/Object;)V

    .line 25
    throw p1
.end method
