.class public final synthetic Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;ILjava/util/Map;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    iput p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda1;->f$2:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda1;->f$1:I

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda1;->f$2:Ljava/util/Map;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->$r8$lambda$btmd2pdmI5IFOVZI4bVhqFVVA-A(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;ILjava/util/Map;)V

    return-void
.end method
