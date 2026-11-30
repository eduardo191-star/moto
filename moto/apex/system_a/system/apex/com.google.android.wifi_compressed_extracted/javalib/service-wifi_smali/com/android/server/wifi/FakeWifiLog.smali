.class public Lcom/android/server/wifi/FakeWifiLog;
.super Ljava/lang/Object;
.source "FakeWifiLog.java"

# interfaces
.implements Lcom/android/server/wifi/WifiLog;


# static fields
.field private static final NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 21
    new-instance v0, Lcom/android/server/wifi/NoLogMessage;

    invoke-direct {v0}, Lcom/android/server/wifi/NoLogMessage;-><init>()V

    sput-object v0, Lcom/android/server/wifi/FakeWifiLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public dump(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 2

    .line 51
    sget-object p0, Lcom/android/server/wifi/FakeWifiLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    return-object p0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 2

    .line 26
    sget-object p0, Lcom/android/server/wifi/FakeWifiLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    return-object p0
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public info(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 2

    .line 36
    sget-object p0, Lcom/android/server/wifi/FakeWifiLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    return-object p0
.end method

.method public trace(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 2

    .line 41
    sget-object p0, Lcom/android/server/wifi/FakeWifiLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    return-object p0
.end method

.method public trace(Ljava/lang/String;I)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 3

    .line 46
    sget-object p0, Lcom/android/server/wifi/FakeWifiLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    return-object p0
.end method

.method public w(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public wC(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public warn(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 2

    .line 31
    sget-object p0, Lcom/android/server/wifi/FakeWifiLog;->NO_LOG_MESSAGE:Lcom/android/server/wifi/NoLogMessage;

    return-object p0
.end method
