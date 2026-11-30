.class public Lcom/mediatek/aee/ExceptionLog;
.super Ljava/lang/Object;
.source "ExceptionLog.java"


# static fields
.field public static blacklist sClassLoader:Ldalvik/system/PathClassLoader;

.field private static blacklist sInstance:Lcom/mediatek/aee/ExceptionLog;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/aee/ExceptionLog;
    .registers 6

    .line 48
    sget-object v0, Lcom/mediatek/aee/ExceptionLog;->sInstance:Lcom/mediatek/aee/ExceptionLog;

    if-nez v0, :cond_53

    .line 49
    const-string v0, "com.mediatek.aee.ExceptionLogImpl"

    .line 50
    .local v0, "className":Ljava/lang/String;
    const-string v1, "/system_ext/framework/mediatek-framework.jar"

    .line 51
    .local v1, "classPackage":Ljava/lang/String;
    const/4 v2, 0x0

    .line 53
    .local v2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_9
    new-instance v3, Ldalvik/system/PathClassLoader;

    const-class v4, Lcom/mediatek/aee/ExceptionLog;

    .line 54
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    sput-object v3, Lcom/mediatek/aee/ExceptionLog;->sClassLoader:Ldalvik/system/PathClassLoader;

    .line 55
    sget-object v3, Lcom/mediatek/aee/ExceptionLog;->sClassLoader:Ldalvik/system/PathClassLoader;

    const/4 v4, 0x0

    invoke-static {v0, v4, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    move-object v2, v3

    .line 56
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 57
    .local v3, "constructor":Ljava/lang/reflect/Constructor;
    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/aee/ExceptionLog;

    sput-object v4, Lcom/mediatek/aee/ExceptionLog;->sInstance:Lcom/mediatek/aee/ExceptionLog;
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_2e} :catch_2f

    .line 61
    .end local v3    # "constructor":Ljava/lang/reflect/Constructor;
    goto :goto_53

    .line 58
    :catch_2f
    move-exception v3

    .line 59
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getInstance: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ExceptionLog"

    invoke-static {v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    new-instance v4, Lcom/mediatek/aee/ExceptionLog;

    invoke-direct {v4}, Lcom/mediatek/aee/ExceptionLog;-><init>()V

    sput-object v4, Lcom/mediatek/aee/ExceptionLog;->sInstance:Lcom/mediatek/aee/ExceptionLog;

    .line 63
    .end local v0    # "className":Ljava/lang/String;
    .end local v1    # "classPackage":Ljava/lang/String;
    .end local v2    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_53
    :goto_53
    sget-object v0, Lcom/mediatek/aee/ExceptionLog;->sInstance:Lcom/mediatek/aee/ExceptionLog;

    return-object v0
.end method


# virtual methods
.method public blacklist SFMatterJava(JJ)J
    .registers 7
    .param p1, "setorget"    # J
    .param p3, "lParam"    # J

    .line 84
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public blacklist WDTMatterJava(J)V
    .registers 3
    .param p1, "lParam"    # J

    .line 82
    return-void
.end method

.method public blacklist getNativeExceptionPidList([I)Z
    .registers 3
    .param p1, "pidList"    # [I

    .line 74
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist handle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "info"    # Ljava/lang/String;
    .param p3, "pid"    # Ljava/lang/String;

    .line 68
    return-void
.end method

.method public blacklist switchFtrace(I)V
    .registers 2
    .param p1, "config"    # I

    .line 78
    return-void
.end method

.method public blacklist systemreport(BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "Type"    # B
    .param p2, "Module"    # Ljava/lang/String;
    .param p3, "Msg"    # Ljava/lang/String;
    .param p4, "Path"    # Ljava/lang/String;

    .line 71
    return-void
.end method
