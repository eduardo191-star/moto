.class public Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;
.super Ljava/lang/Object;
.source "SafeServiceInvoker.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "SafeServiceInvoker"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 19
    const-string v0, "Can\'t call "

    :try_start_2
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;->call()Ljava/lang/Object;

    move-result-object p0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_6} :catch_2d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception v1

    .line 26
    sget-object v2, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v3, "Unexpected exception."

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 27
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 28
    sget-object v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_2d
    move-exception v1

    .line 21
    sget-object v2, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v3, "Service invocation returned exception"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 23
    sget-object v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static blacklist invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V
    .registers 5

    .line 35
    const-string v0, "Can\'t call "

    :try_start_2
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;->call()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_5} :catch_2c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v1

    .line 42
    sget-object v2, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v3, "Unexpected exception."

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 43
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 44
    sget-object v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_2c
    move-exception v1

    .line 37
    sget-object v2, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v3, "Service invocation returned exception"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 39
    sget-object v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
