.class public Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;
.super Ljava/lang/Object;
.source "DiscoveryProviderManagerLegacy.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ScanListenerDeathRecipient"
.end annotation


# instance fields
.field public listener:Landroid/nearby/IScanListener;

.field final synthetic this$0:Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;


# direct methods
.method constructor <init>(Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;Landroid/nearby/IScanListener;)V
    .registers 3

    .line 505
    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;->this$0:Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 506
    iput-object p2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;->listener:Landroid/nearby/IScanListener;

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 511
    const-string v0, "NearbyService"

    const-string v1, "Binder is dead - unregistering scan listener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 512
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;->this$0:Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;

    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;->listener:Landroid/nearby/IScanListener;

    invoke-virtual {v0, p0}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;->unregisterScanListener(Landroid/nearby/IScanListener;)V

    return-void
.end method
