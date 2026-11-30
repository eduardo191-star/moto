.class Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;
.super Ljava/lang/Object;
.source "Vcn.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/Vcn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VcnNetworkRequestListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/Vcn;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;)V
    .registers 2

    .line 291
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/Vcn;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;Landroid/net/connectivity/com/android/server/vcn/Vcn-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;-><init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;)V

    return-void
.end method


# virtual methods
.method public onNetworkRequested(Landroid/net/NetworkRequest;)V
    .registers 3

    .line 294
    const-string v0, "Missing request"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 296
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/Vcn;

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
