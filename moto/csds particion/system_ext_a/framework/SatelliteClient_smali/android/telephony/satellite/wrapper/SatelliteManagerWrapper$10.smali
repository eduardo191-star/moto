.class Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$10;
.super Ljava/lang/Object;
.source "SatelliteManagerWrapper.java"

# interfaces
.implements Landroid/telephony/satellite/SatelliteDatagramCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->registerForIncomingDatagram(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

.field final synthetic val$callback:Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;


# direct methods
.method constructor <init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;)V
    .registers 3
    .param p1, "this$0"    # Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 796
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$10;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    iput-object p2, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$10;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSatelliteDatagramReceived(JLandroid/telephony/satellite/SatelliteDatagram;ILjava/util/function/Consumer;)V
    .registers 12
    .param p1, "datagramId"    # J
    .param p3, "datagram"    # Landroid/telephony/satellite/SatelliteDatagram;
    .param p4, "pendingCount"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Landroid/telephony/satellite/SatelliteDatagram;",
            "I",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 803
    .local p5, "internalCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Void;>;"
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$10;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;

    new-instance v3, Landroid/telephony/satellite/wrapper/SatelliteDatagramWrapper;

    .line 805
    invoke-virtual {p3}, Landroid/telephony/satellite/SatelliteDatagram;->getSatelliteDatagram()[B

    move-result-object v1

    invoke-direct {v3, v1}, Landroid/telephony/satellite/wrapper/SatelliteDatagramWrapper;-><init>([B)V

    .line 803
    move-wide v1, p1

    move v4, p4

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;->onSatelliteDatagramReceived(JLandroid/telephony/satellite/wrapper/SatelliteDatagramWrapper;ILjava/util/function/Consumer;)V

    .line 808
    return-void
.end method
