.class public final Lcom/mediatek/anr/AnrAppManagerImpl;
.super Lcom/mediatek/anr/AnrAppManager;
.source "AnrAppManagerImpl.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "AnrAppManager"

.field private static blacklist lock:Ljava/lang/Object;

.field private static blacklist sInstance:Lcom/mediatek/anr/AnrAppManagerImpl;

.field protected static blacklist sMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/anr/MessageLogger;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sSingletonLogger:Lcom/mediatek/anr/MessageLogger;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 55
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sMap:Ljava/util/HashMap;

    .line 56
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sInstance:Lcom/mediatek/anr/AnrAppManagerImpl;

    .line 57
    sput-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sSingletonLogger:Lcom/mediatek/anr/MessageLogger;

    .line 58
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->lock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Lcom/mediatek/anr/AnrAppManager;-><init>()V

    return-void
.end method

.method public static blacklist dumpAllMessageHistory()V
    .registers 7

    .line 117
    const/4 v0, 0x0

    .line 118
    .local v0, "logger":Lcom/mediatek/anr/MessageLogger;
    const/4 v1, 0x0

    .line 119
    .local v1, "tmp_str":Ljava/lang/String;
    sget-object v2, Lcom/mediatek/anr/AnrAppManagerImpl;->sSingletonLogger:Lcom/mediatek/anr/MessageLogger;

    const-string v3, "informMessageDump exception "

    const-string v4, "AnrAppManager"

    if-eqz v2, :cond_33

    .line 120
    const-string v2, "!!! It is under multiple instance mode, but you are in singleton usage style. !!!\n"

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :try_start_f
    invoke-static {}, Lcom/mediatek/anr/AnrManagerNative;->getDefault()Lcom/mediatek/anr/IAnrManager;

    move-result-object v2

    const-string v5, "!!! It is under multiple instance mode,but you are in singleton usage style. !!!\n"

    .line 126
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v6

    .line 123
    invoke-interface {v2, v5, v6}, Lcom/mediatek/anr/IAnrManager;->informMessageDump(Ljava/lang/String;I)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_1c} :catch_1d

    .line 129
    goto :goto_32

    .line 127
    :catch_1d
    move-exception v2

    .line 128
    .local v2, "ex":Landroid/os/RemoteException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    .end local v2    # "ex":Landroid/os/RemoteException;
    :goto_32
    return-void

    .line 132
    :cond_33
    sget-object v2, Lcom/mediatek/anr/AnrAppManagerImpl;->sMap:Ljava/util/HashMap;

    if-nez v2, :cond_65

    .line 133
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v5, "!!! DumpAll, sMap is null\n"

    invoke-static {v5, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :try_start_43
    invoke-static {}, Lcom/mediatek/anr/AnrManagerNative;->getDefault()Lcom/mediatek/anr/IAnrManager;

    move-result-object v2

    .line 136
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v6

    .line 135
    invoke-interface {v2, v5, v6}, Lcom/mediatek/anr/IAnrManager;->informMessageDump(Ljava/lang/String;I)V
    :try_end_4e
    .catch Landroid/os/RemoteException; {:try_start_43 .. :try_end_4e} :catch_4f

    .line 139
    goto :goto_64

    .line 137
    :catch_4f
    move-exception v2

    .line 138
    .restart local v2    # "ex":Landroid/os/RemoteException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    .end local v2    # "ex":Landroid/os/RemoteException;
    :goto_64
    return-void

    .line 142
    :cond_65
    sget-object v2, Lcom/mediatek/anr/AnrAppManagerImpl;->sMap:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 143
    .local v2, "name_iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_6f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a8

    .line 144
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v1, v3

    check-cast v1, Ljava/lang/String;

    .line 145
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, ">>> DumpByName, Thread name: %s dump is starting <<<\n"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    sget-object v3, Lcom/mediatek/anr/AnrAppManagerImpl;->sMap:Ljava/util/HashMap;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/anr/MessageLogger;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/mediatek/anr/MessageLogger;->setInitStr(Ljava/lang/String;)V

    .line 149
    sget-object v3, Lcom/mediatek/anr/AnrAppManagerImpl;->sMap:Ljava/util/HashMap;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/anr/MessageLogger;

    invoke-virtual {v3}, Lcom/mediatek/anr/MessageLogger;->dumpMessageHistory()V

    goto :goto_6f

    .line 151
    :cond_a8
    return-void
.end method

.method public static blacklist dumpMessageHistory()V
    .registers 4

    .line 103
    sget-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sSingletonLogger:Lcom/mediatek/anr/MessageLogger;

    if-nez v0, :cond_2f

    .line 104
    const-string v0, "AnrAppManager"

    const-string v1, "!!! It is not under singleton mode, U can\'t use it. !!!\n"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    :try_start_b
    invoke-static {}, Lcom/mediatek/anr/AnrManagerNative;->getDefault()Lcom/mediatek/anr/IAnrManager;

    move-result-object v2

    .line 107
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    .line 106
    invoke-interface {v2, v1, v3}, Lcom/mediatek/anr/IAnrManager;->informMessageDump(Ljava/lang/String;I)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_16} :catch_17

    goto :goto_2e

    .line 108
    :catch_17
    move-exception v1

    .line 109
    .local v1, "ex":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "informMessageDump exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .end local v1    # "ex":Landroid/os/RemoteException;
    :goto_2e
    goto :goto_34

    .line 112
    :cond_2f
    sget-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sSingletonLogger:Lcom/mediatek/anr/MessageLogger;

    invoke-virtual {v0}, Lcom/mediatek/anr/MessageLogger;->dumpMessageHistory()V

    .line 114
    :goto_34
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/anr/AnrAppManagerImpl;
    .registers 2

    .line 61
    sget-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sInstance:Lcom/mediatek/anr/AnrAppManagerImpl;

    if-nez v0, :cond_17

    .line 62
    sget-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 63
    :try_start_7
    sget-object v1, Lcom/mediatek/anr/AnrAppManagerImpl;->sInstance:Lcom/mediatek/anr/AnrAppManagerImpl;

    if-nez v1, :cond_12

    .line 64
    new-instance v1, Lcom/mediatek/anr/AnrAppManagerImpl;

    invoke-direct {v1}, Lcom/mediatek/anr/AnrAppManagerImpl;-><init>()V

    sput-object v1, Lcom/mediatek/anr/AnrAppManagerImpl;->sInstance:Lcom/mediatek/anr/AnrAppManagerImpl;

    .line 66
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 68
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sInstance:Lcom/mediatek/anr/AnrAppManagerImpl;

    return-object v0
.end method

.method public static blacklist newMessageLogger(Z)Landroid/util/Printer;
    .registers 2
    .param p0, "mValue"    # Z

    .line 89
    new-instance v0, Lcom/mediatek/anr/MessageLogger;

    invoke-direct {v0, p0}, Lcom/mediatek/anr/MessageLogger;-><init>(Z)V

    sput-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sSingletonLogger:Lcom/mediatek/anr/MessageLogger;

    .line 90
    sget-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sSingletonLogger:Lcom/mediatek/anr/MessageLogger;

    return-object v0
.end method

.method public static blacklist newMessageLogger(ZLjava/lang/String;)Landroid/util/Printer;
    .registers 4
    .param p0, "mValue"    # Z
    .param p1, "name"    # Ljava/lang/String;

    .line 94
    sget-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 95
    sget-object v0, Lcom/mediatek/anr/AnrAppManagerImpl;->sMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    :cond_d
    new-instance v0, Lcom/mediatek/anr/MessageLogger;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/anr/MessageLogger;-><init>(ZLjava/lang/String;)V

    .line 98
    .local v0, "logger":Lcom/mediatek/anr/MessageLogger;
    sget-object v1, Lcom/mediatek/anr/AnrAppManagerImpl;->sMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    return-object v0
.end method


# virtual methods
.method public blacklist dumpMessage(Z)V
    .registers 2
    .param p1, "dumpAll"    # Z

    .line 81
    if-eqz p1, :cond_6

    .line 82
    invoke-static {}, Lcom/mediatek/anr/AnrAppManagerImpl;->dumpAllMessageHistory()V

    goto :goto_9

    .line 84
    :cond_6
    invoke-static {}, Lcom/mediatek/anr/AnrAppManagerImpl;->dumpMessageHistory()V

    .line 86
    :goto_9
    return-void
.end method

.method public blacklist setMessageLogger(Landroid/os/Looper;)V
    .registers 4
    .param p1, "looper"    # Landroid/os/Looper;

    .line 74
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 75
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/mediatek/anr/AnrAppManagerImpl;->newMessageLogger(Z)Landroid/util/Printer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Looper;->setMessageLogging(Landroid/util/Printer;)V

    .line 77
    :cond_12
    return-void
.end method
