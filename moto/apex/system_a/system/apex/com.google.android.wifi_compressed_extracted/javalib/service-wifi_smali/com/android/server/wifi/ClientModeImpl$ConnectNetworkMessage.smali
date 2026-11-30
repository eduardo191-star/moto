.class Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;
.super Ljava/lang/Object;
.source "ClientModeImpl.java"


# instance fields
.field public final attributionTag:Ljava/lang/String;

.field public final listener:Lcom/android/server/wifi/util/ActionListenerWrapper;

.field public final packageName:Ljava/lang/String;

.field public final result:Lcom/android/server/wifi/NetworkUpdateResult;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 8449
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8450
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->result:Lcom/android/server/wifi/NetworkUpdateResult;

    .line 8451
    iput-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->listener:Lcom/android/server/wifi/util/ActionListenerWrapper;

    .line 8452
    iput-object p3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->packageName:Ljava/lang/String;

    .line 8453
    iput-object p4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->attributionTag:Ljava/lang/String;

    return-void
.end method
