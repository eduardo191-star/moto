.class public Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;
.super Ljava/lang/Object;
.source "SafeServiceInvoker.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 18
    const-class v0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/motorola/android/enterprise/managers/invoker/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 28
    .local p0, "callable":Lcom/motorola/android/enterprise/managers/invoker/Callable;, "Lcom/motorola/android/enterprise/managers/invoker/Callable<TT;>;"
    const-string v0, "Can\'t call "

    :try_start_2
    invoke-interface {p0}, Lcom/motorola/android/enterprise/managers/invoker/Callable;->call()Ljava/lang/Object;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_6} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_6} :catch_7

    return-object v0

    .line 34
    :catch_7
    move-exception v1

    .line 35
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v3, "Unexpected exception."

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 36
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p0}, Lcom/motorola/android/enterprise/managers/invoker/Callable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 37
    .local v0, "message":Ljava/lang/String;
    sget-object v2, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    new-instance v2, Lcom/motorola/android/enterprise/ApiUnavailableException;

    invoke-direct {v2, v0, v1}, Lcom/motorola/android/enterprise/ApiUnavailableException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 29
    .end local v0    # "message":Ljava/lang/String;
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_2f
    move-exception v1

    .line 30
    .local v1, "e":Landroid/os/RemoteException;
    sget-object v2, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v3, "Service invocation returned exception"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 31
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p0}, Lcom/motorola/android/enterprise/managers/invoker/Callable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 32
    .restart local v0    # "message":Ljava/lang/String;
    sget-object v2, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    new-instance v2, Lcom/motorola/android/enterprise/ApiUnavailableException;

    invoke-direct {v2, v0, v1}, Lcom/motorola/android/enterprise/ApiUnavailableException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public static invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V
    .registers 5
    .param p0, "callable"    # Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 50
    const-string v0, "Can\'t call "

    :try_start_2
    invoke-interface {p0}, Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;->call()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_5} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5} :catch_7

    .line 61
    nop

    .line 62
    return-void

    .line 56
    :catch_7
    move-exception v1

    .line 57
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v3, "Unexpected exception."

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p0}, Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 59
    .local v0, "message":Ljava/lang/String;
    sget-object v2, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    new-instance v2, Lcom/motorola/android/enterprise/ApiUnavailableException;

    invoke-direct {v2, v0, v1}, Lcom/motorola/android/enterprise/ApiUnavailableException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 51
    .end local v0    # "message":Ljava/lang/String;
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_2f
    move-exception v1

    .line 52
    .local v1, "e":Landroid/os/RemoteException;
    sget-object v2, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v3, "Service invocation returned exception"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p0}, Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 54
    .restart local v0    # "message":Ljava/lang/String;
    sget-object v2, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    new-instance v2, Lcom/motorola/android/enterprise/ApiUnavailableException;

    invoke-direct {v2, v0, v1}, Lcom/motorola/android/enterprise/ApiUnavailableException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method
