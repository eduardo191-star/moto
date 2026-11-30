.class public final synthetic Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ServerSocketFactory;


# instance fields
.field public final synthetic f$0:Ljava/net/ServerSocket;


# direct methods
.method public synthetic constructor <init>(Ljava/net/ServerSocket;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda3;->f$0:Ljava/net/ServerSocket;

    return-void
.end method


# virtual methods
.method public final create()Ljava/net/ServerSocket;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/RedirectListener$$ExternalSyntheticLambda3;->f$0:Ljava/net/ServerSocket;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/soap/RedirectListener;->$r8$lambda$BtrOh3-E80WIaxhG4XYIBLQ0zZk(Ljava/net/ServerSocket;)Ljava/net/ServerSocket;

    move-result-object p0

    return-object p0
.end method
