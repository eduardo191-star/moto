.class public abstract Lcom/android/server/thread/ThreadNetworkLogger;
.super Ljava/lang/Object;
.source "ThreadNetworkLogger.java"


# static fields
.field private static final mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 29
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "ThreadNetwork"

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/thread/ThreadNetworkLogger;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-void
.end method

.method public static forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 2

    .line 32
    sget-object v0, Lcom/android/server/thread/ThreadNetworkLogger;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p0

    return-object p0
.end method
