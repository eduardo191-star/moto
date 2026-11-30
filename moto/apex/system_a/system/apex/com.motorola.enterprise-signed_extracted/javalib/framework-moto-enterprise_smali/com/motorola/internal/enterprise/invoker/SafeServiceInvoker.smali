.class public Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;
.super Ljava/lang/Object;
.source "SafeServiceInvoker.java"


# static fields
.field private static final blacklist DEBUG:Z

.field private static final blacklist TAG:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 19
    const-class v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    .line 20
    invoke-static {}, Lcom/motorola/internal/enterprise/utils/DeviceAndBuildInformation;->isDebuggable()Z

    move-result v0

    sput-boolean v0, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->DEBUG:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "Lcom/motorola/internal/enterprise/invoker/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 23
    invoke-static {p0}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->log(Landroid/content/Context;)V

    .line 25
    :try_start_3
    invoke-interface {p1}, Lcom/motorola/internal/enterprise/invoker/Callable;->call()Ljava/lang/Object;

    move-result-object p0
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_7} :catch_f
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_7} :catch_8

    return-object p0

    :catch_8
    move-exception p0

    .line 29
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_f
    move-exception p0

    .line 27
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public static blacklist invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V
    .registers 2

    .line 34
    invoke-static {p0}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->log(Landroid/content/Context;)V

    .line 36
    :try_start_3
    invoke-interface {p1}, Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;->call()V
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_6} :catch_e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception p0

    .line 40
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_e
    move-exception p0

    .line 38
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method private static blacklist log(Landroid/content/Context;)V
    .registers 4

    .line 45
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    if-eqz p0, :cond_37

    .line 46
    sget-boolean v1, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->DEBUG:Z

    if-eqz v1, :cond_37

    .line 47
    sget-object v1, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " by ("

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_37
    return-void
.end method
