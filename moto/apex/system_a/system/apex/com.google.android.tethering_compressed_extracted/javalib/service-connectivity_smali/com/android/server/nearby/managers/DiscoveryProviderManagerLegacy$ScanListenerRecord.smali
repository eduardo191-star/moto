.class Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;
.super Ljava/lang/Object;
.source "DiscoveryProviderManagerLegacy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ScanListenerRecord"
.end annotation


# instance fields
.field private final mCallerIdentity:Lcom/android/server/nearby/util/identity/CallerIdentity;

.field private final mDeathRecipient:Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;

.field private final mScanListener:Landroid/nearby/IScanListener;

.field private final mScanRequest:Landroid/nearby/ScanRequest;


# direct methods
.method constructor <init>(Landroid/nearby/ScanRequest;Landroid/nearby/IScanListener;Lcom/android/server/nearby/util/identity/CallerIdentity;Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;)V
    .registers 5

    .line 460
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 461
    iput-object p2, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mScanListener:Landroid/nearby/IScanListener;

    .line 462
    iput-object p1, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mScanRequest:Landroid/nearby/ScanRequest;

    .line 463
    iput-object p3, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mCallerIdentity:Lcom/android/server/nearby/util/identity/CallerIdentity;

    .line 464
    iput-object p4, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mDeathRecipient:Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 485
    instance-of v0, p1, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    .line 486
    check-cast p1, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;

    .line 487
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mScanRequest:Landroid/nearby/ScanRequest;

    iget-object v2, p1, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mScanRequest:Landroid/nearby/ScanRequest;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mScanListener:Landroid/nearby/IScanListener;

    iget-object p1, p1, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mScanListener:Landroid/nearby/IScanListener;

    .line 488
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    return v1
.end method

.method getCallerIdentity()Lcom/android/server/nearby/util/identity/CallerIdentity;
    .registers 1

    .line 476
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mCallerIdentity:Lcom/android/server/nearby/util/identity/CallerIdentity;

    return-object p0
.end method

.method getDeathRecipient()Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;
    .registers 1

    .line 480
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mDeathRecipient:Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerDeathRecipient;

    return-object p0
.end method

.method getScanListener()Landroid/nearby/IScanListener;
    .registers 1

    .line 468
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mScanListener:Landroid/nearby/IScanListener;

    return-object p0
.end method

.method getScanRequest()Landroid/nearby/ScanRequest;
    .registers 1

    .line 472
    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mScanRequest:Landroid/nearby/ScanRequest;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 495
    iget-object v0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mScanListener:Landroid/nearby/IScanListener;

    iget-object p0, p0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy$ScanListenerRecord;->mScanRequest:Landroid/nearby/ScanRequest;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
