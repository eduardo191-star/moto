.class Lcom/android/server/wifi/SoftApModeConfiguration;
.super Ljava/lang/Object;
.source "SoftApModeConfiguration.java"


# instance fields
.field private final mCapability:Landroid/net/wifi/SoftApCapability;

.field private final mCountryCode:Ljava/lang/String;

.field private final mSoftApConfig:Landroid/net/wifi/SoftApConfiguration;

.field private final mTargetMode:I

.field private final mTetheringRequest:Landroid/net/TetheringManager$TetheringRequest;


# direct methods
.method constructor <init>(ILandroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Ljava/lang/String;Landroid/net/TetheringManager$TetheringRequest;)V
    .registers 8

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    if-eq p1, v0, :cond_b

    const/4 v1, 0x2

    if-ne p1, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 53
    :cond_b
    :goto_b
    invoke-static {v0}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 57
    iput p1, p0, Lcom/android/server/wifi/SoftApModeConfiguration;->mTargetMode:I

    .line 58
    iput-object p2, p0, Lcom/android/server/wifi/SoftApModeConfiguration;->mSoftApConfig:Landroid/net/wifi/SoftApConfiguration;

    .line 59
    iput-object p3, p0, Lcom/android/server/wifi/SoftApModeConfiguration;->mCapability:Landroid/net/wifi/SoftApCapability;

    .line 60
    iput-object p4, p0, Lcom/android/server/wifi/SoftApModeConfiguration;->mCountryCode:Ljava/lang/String;

    .line 61
    iput-object p5, p0, Lcom/android/server/wifi/SoftApModeConfiguration;->mTetheringRequest:Landroid/net/TetheringManager$TetheringRequest;

    return-void
.end method


# virtual methods
.method public getCapability()Landroid/net/wifi/SoftApCapability;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/android/server/wifi/SoftApModeConfiguration;->mCapability:Landroid/net/wifi/SoftApCapability;

    return-object p0
.end method

.method public getCountryCode()Ljava/lang/String;
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/android/server/wifi/SoftApModeConfiguration;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;
    .registers 1

    .line 69
    iget-object p0, p0, Lcom/android/server/wifi/SoftApModeConfiguration;->mSoftApConfig:Landroid/net/wifi/SoftApConfiguration;

    return-object p0
.end method

.method public getTargetMode()I
    .registers 1

    .line 65
    iget p0, p0, Lcom/android/server/wifi/SoftApModeConfiguration;->mTargetMode:I

    return p0
.end method

.method public getTetheringRequest()Landroid/net/TetheringManager$TetheringRequest;
    .registers 1

    .line 81
    iget-object p0, p0, Lcom/android/server/wifi/SoftApModeConfiguration;->mTetheringRequest:Landroid/net/TetheringManager$TetheringRequest;

    return-object p0
.end method
