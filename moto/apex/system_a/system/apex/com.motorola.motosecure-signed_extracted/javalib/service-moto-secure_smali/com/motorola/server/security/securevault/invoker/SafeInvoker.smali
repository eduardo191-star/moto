.class public abstract Lcom/motorola/server/security/securevault/invoker/SafeInvoker;
.super Ljava/lang/Object;
.source "SafeInvoker.java"


# static fields
.field private static final DEBUG:Z

.field private static final TAG:Ljava/lang/String; = "SafeInvoker"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->DEBUG:Z

    return-void
.end method

.method public static invoke(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;
    .registers 3

    .line 118
    :try_start_0
    invoke-interface {p0}, Lcom/motorola/server/security/securevault/invoker/Callable;->call()Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_4} :catch_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 122
    sget-object v0, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->TAG:Ljava/lang/String;

    const-string v1, "Unexpected exception."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_16

    :catch_e
    move-exception p0

    .line 120
    sget-object v0, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->TAG:Ljava/lang/String;

    const-string v1, "Service invocation returned exception"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_16
    const/4 p0, 0x0

    return-object p0
.end method

.method public static invoke(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V
    .registers 3

    .line 108
    :try_start_0
    invoke-interface {p0}, Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;->call()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_15

    :catch_4
    move-exception p0

    .line 112
    sget-object v0, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->TAG:Ljava/lang/String;

    const-string v1, "Unexpected exception."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_15

    :catch_d
    move-exception p0

    .line 110
    sget-object v0, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->TAG:Ljava/lang/String;

    const-string v1, "Service invocation returned exception"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_15
    return-void
.end method

.method public static invokeInVaultProfileContext(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;)V
    .registers 6

    .line 29
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v0

    .line 30
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 32
    :try_start_8
    invoke-static {p1, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result p1

    if-ltz p1, :cond_1f

    .line 34
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 35
    invoke-interface {p2, p0}, Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;->call(Landroid/content/Context;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_1a} :catch_1d
    .catchall {:try_start_8 .. :try_end_1a} :catchall_1b

    goto :goto_1f

    :catchall_1b
    move-exception p0

    goto :goto_2c

    :catch_1d
    move-exception p0

    goto :goto_23

    .line 40
    :cond_1f
    :goto_1f
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_2b

    .line 38
    :goto_23
    :try_start_23
    sget-object p1, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->TAG:Ljava/lang/String;

    const-string p2, "Service invocation returned exception"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2a
    .catchall {:try_start_23 .. :try_end_2a} :catchall_1b

    goto :goto_1f

    :goto_2b
    return-void

    .line 40
    :goto_2c
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 41
    throw p0
.end method

.method public static invokeInVaultProfileContextReturnable(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContext;)Ljava/lang/Object;
    .registers 6

    .line 76
    invoke-static {p0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->log(Landroid/content/Context;)V

    .line 77
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v0

    .line 78
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 80
    :try_start_b
    invoke-static {p1, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result p1

    if-ltz p1, :cond_26

    .line 82
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 83
    invoke-interface {p2, p0}, Lcom/motorola/server/security/securevault/invoker/CallableContext;->call(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_1e} :catch_24
    .catchall {:try_start_b .. :try_end_1e} :catchall_22

    .line 88
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_22
    move-exception p0

    goto :goto_34

    :catch_24
    move-exception p0

    goto :goto_2a

    :cond_26
    :goto_26
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_32

    .line 86
    :goto_2a
    :try_start_2a
    sget-object p1, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->TAG:Ljava/lang/String;

    const-string p2, "Service invocation returned exception"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_31
    .catchall {:try_start_2a .. :try_end_31} :catchall_22

    goto :goto_26

    :goto_32
    const/4 p0, 0x0

    return-object p0

    .line 88
    :goto_34
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 89
    throw p0
.end method

.method public static invokeInVaultProfileContextWithBooleanReturn(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContext;)Z
    .registers 4

    .line 95
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0, p1, p2}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContextReturnable(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContext;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V
    .registers 5

    .line 45
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 47
    :try_start_4
    invoke-interface {p0}, Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;->call()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_7} :catch_d
    .catchall {:try_start_4 .. :try_end_7} :catchall_b

    .line 51
    :goto_7
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_16

    :catchall_b
    move-exception p0

    goto :goto_17

    :catch_d
    move-exception p0

    .line 49
    :try_start_e
    sget-object v2, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->TAG:Ljava/lang/String;

    const-string v3, "Service invocation returned exception"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_b

    goto :goto_7

    :goto_16
    return-void

    .line 51
    :goto_17
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 52
    throw p0
.end method

.method public static invokeWithClearCallingReturnable(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;
    .registers 5

    .line 63
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 65
    :try_start_4
    invoke-interface {p0}, Lcom/motorola/server/security/securevault/invoker/Callable;->call()Ljava/lang/Object;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_8} :catch_e
    .catchall {:try_start_4 .. :try_end_8} :catchall_c

    .line 69
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_1b

    :catch_e
    move-exception p0

    .line 67
    :try_start_f
    sget-object v2, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->TAG:Ljava/lang/String;

    const-string v3, "Service invocation returned exception"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_c

    .line 69
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return-object p0

    :goto_1b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 70
    throw p0
.end method

.method public static invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z
    .registers 2

    .line 99
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingReturnable(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static invokeWithClearCallingWithIntReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)I
    .registers 2

    .line 103
    invoke-static {p0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingReturnable(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static log(Landroid/content/Context;)V
    .registers 4

    .line 56
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    if-eqz p0, :cond_37

    .line 57
    sget-boolean v1, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->DEBUG:Z

    if-eqz v1, :cond_37

    .line 58
    sget-object v1, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->TAG:Ljava/lang/String;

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
