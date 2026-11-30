.class Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;
.super Landroid/telephony/TelephonyCallback;
.source "SatelliteManagerWrapper.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$CarrierRoamingNtnModeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CarrierRoamingNtnModeListener"
.end annotation


# instance fields
.field private mListenerWrapper:Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;

.field final synthetic this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;


# direct methods
.method public constructor <init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;)V
    .registers 3
    .param p2, "listenerWrapper"    # Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 831
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    .line 832
    iput-object p2, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;->mListenerWrapper:Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;

    .line 833
    return-void
.end method


# virtual methods
.method public onCarrierRoamingNtnModeChanged(Z)V
    .registers 5
    .param p1, "active"    # Z

    .line 837
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCarrierRoamingNtnModeChanged: active="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->-$$Nest$mlogd(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Ljava/lang/String;)V

    .line 838
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;->mListenerWrapper:Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;

    invoke-interface {v0, p1}, Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;->onCarrierRoamingNtnModeChanged(Z)V

    .line 839
    return-void
.end method
