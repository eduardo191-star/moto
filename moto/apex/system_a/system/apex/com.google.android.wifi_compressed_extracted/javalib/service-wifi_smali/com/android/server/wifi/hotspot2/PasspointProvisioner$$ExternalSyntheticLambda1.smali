.class public final synthetic Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

.field public final synthetic f$1:Landroid/net/wifi/hotspot2/OsuProvider;

.field public final synthetic f$2:Landroid/net/wifi/hotspot2/IProvisioningCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;Landroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda1;->f$1:Landroid/net/wifi/hotspot2/OsuProvider;

    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda1;->f$2:Landroid/net/wifi/hotspot2/IProvisioningCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda1;->f$1:Landroid/net/wifi/hotspot2/OsuProvider;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda1;->f$2:Landroid/net/wifi/hotspot2/IProvisioningCallback;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->$r8$lambda$18XA7Lb-pMr1qp8rokZo8ZHjiCM(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;Landroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V

    return-void
.end method
