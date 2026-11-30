.class public final Lcom/android/server/wifi/WifiServiceImpl$LocalOnlyRequestorCallback;
.super Ljava/lang/Object;
.source "WifiServiceImpl.java"

# interfaces
.implements Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo$RequestingApplicationDeathCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 409
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LocalOnlyRequestorCallback;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocalOnlyHotspotRequestorDeath(Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V
    .registers 5

    .line 416
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LocalOnlyRequestorCallback;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object v0

    const-string v1, "onLocalOnlyHotspotRequestorDeath pid=%"

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->trace(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    .line 417
    invoke-virtual {p1}, Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;->getPid()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 418
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LocalOnlyRequestorCallback;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLohsSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->stopByRequest(Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V

    return-void
.end method
