.class public final synthetic Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/telephony/satellite/SatelliteCapabilitiesCallback;


# instance fields
.field public final synthetic f$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

.field public final synthetic f$1:Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;


# direct methods
.method public synthetic constructor <init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$$ExternalSyntheticLambda0;->f$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    iput-object p2, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$$ExternalSyntheticLambda0;->f$1:Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;

    return-void
.end method


# virtual methods
.method public final onSatelliteCapabilitiesChanged(Landroid/telephony/satellite/SatelliteCapabilities;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$$ExternalSyntheticLambda0;->f$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$$ExternalSyntheticLambda0;->f$1:Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;

    invoke-static {v0, v1, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->$r8$lambda$F09dNkuGk-LotY_TxPyCMDMqG5Y(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;Landroid/telephony/satellite/SatelliteCapabilities;)V

    return-void
.end method
