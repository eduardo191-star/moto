.class public final synthetic Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

.field public final synthetic f$1:Ljava/net/URL;

.field public final synthetic f$2:Landroid/net/Network;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Ljava/net/URL;Landroid/net/Network;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda2;->f$1:Ljava/net/URL;

    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda2;->f$2:Landroid/net/Network;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda2;->f$1:Ljava/net/URL;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda2;->f$2:Landroid/net/Network;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->$r8$lambda$-YOuMRi4tfN3BZTwMNW1BfzmzoY(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Ljava/net/URL;Landroid/net/Network;)V

    return-void
.end method
