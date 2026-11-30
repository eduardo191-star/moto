.class Landroid/net/connectivity/com/android/server/net/L2capNetwork$1;
.super Landroid/net/NetworkAgent;
.source "L2capNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/net/L2capNetwork;-><init>(Ljava/lang/String;Landroid/os/Handler;Landroid/content/Context;Landroid/net/NetworkProvider;Landroid/bluetooth/BluetoothSocket;Landroid/os/ParcelFileDescriptor;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/net/L2capNetwork;

.field final synthetic val$cb:Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/net/L2capNetwork;Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V
    .registers 11

    .line 135
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$1;->this$0:Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    iput-object p10, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$1;->val$cb:Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;

    move-object p1, p2

    move-object p2, p3

    move-object p3, p4

    move-object p4, p5

    move-object p5, p6

    move-object p6, p7

    move-object p7, p8

    move-object p8, p9

    invoke-direct/range {p0 .. p8}, Landroid/net/NetworkAgent;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;)V

    return-void
.end method


# virtual methods
.method public onNetworkUnwanted()V
    .registers 3

    .line 138
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$1;->this$0:Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->-$$Nest$fgetmLogTag(Landroid/net/connectivity/com/android/server/net/L2capNetwork;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Network is unwanted"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$1;->val$cb:Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$1;->this$0:Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    invoke-interface {v0, p0}, Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;->onTeardownRequested(Landroid/net/connectivity/com/android/server/net/L2capNetwork;)V

    return-void
.end method
