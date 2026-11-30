.class public Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;
.super Ljava/lang/Object;
.source "SafeServiceInvoker.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    const-class v0, Lcom/motorola/android/enterpriseinternal/MotoExtEnterpriseInternalManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static invoke(Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 21
    .local p0, "callable":Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;, "Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable<TT;>;"
    :try_start_0
    invoke-interface {p0}, Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;->call()Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_4} :catch_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 24
    :catch_5
    move-exception v0

    .line 25
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v2, "Unexpected exception."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_17

    .line 22
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_e
    move-exception v0

    .line 23
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v2, "Service invocation returned exception"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    .end local v0    # "e":Landroid/os/RemoteException;
    nop

    .line 27
    :goto_17
    const/4 v0, 0x0

    return-object v0
.end method

.method public static invoke(Lcom/motorola/android/enterpriseinternal/managers/invoker/CallableWithVoidReturn;)V
    .registers 4
    .param p0, "callable"    # Lcom/motorola/android/enterpriseinternal/managers/invoker/CallableWithVoidReturn;

    .line 32
    :try_start_0
    invoke-interface {p0}, Lcom/motorola/android/enterpriseinternal/managers/invoker/CallableWithVoidReturn;->call()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    .line 37
    :goto_3
    goto :goto_16

    .line 35
    :catch_4
    move-exception v0

    .line 36
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v2, "Unexpected exception."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_16

    .line 33
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_d
    move-exception v0

    .line 34
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    const-string v2, "Service invocation returned exception"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_3

    .line 38
    :goto_16
    return-void
.end method

.method public static invokeWithBooleanReturn(Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 41
    .local p0, "callable":Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;, "Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable<Ljava/lang/Boolean;>;"
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0}, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
