.class public final synthetic Lcom/android/server/nearby/provider/ChreDiscoveryProvider$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

.field public final synthetic f$1:Landroid/nearby/OffloadCapability$Builder;

.field public final synthetic f$2:Landroid/nearby/aidl/IOffloadCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Landroid/nearby/OffloadCapability$Builder;Landroid/nearby/aidl/IOffloadCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    iput-object p2, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$$ExternalSyntheticLambda0;->f$1:Landroid/nearby/OffloadCapability$Builder;

    iput-object p3, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$$ExternalSyntheticLambda0;->f$2:Landroid/nearby/aidl/IOffloadCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    iget-object v1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$$ExternalSyntheticLambda0;->f$1:Landroid/nearby/OffloadCapability$Builder;

    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$$ExternalSyntheticLambda0;->f$2:Landroid/nearby/aidl/IOffloadCallback;

    invoke-static {v0, v1, p0}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->$r8$lambda$bMyYvCiO4gj2XnahyzUICL0I3Tw(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Landroid/nearby/OffloadCapability$Builder;Landroid/nearby/aidl/IOffloadCallback;)V

    return-void
.end method
