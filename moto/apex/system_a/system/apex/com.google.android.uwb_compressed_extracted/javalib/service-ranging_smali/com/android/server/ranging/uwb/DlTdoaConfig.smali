.class public Lcom/android/server/ranging/uwb/DlTdoaConfig;
.super Ljava/lang/Object;
.source "DlTdoaConfig.java"

# interfaces
.implements Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;


# instance fields
.field private final mAddress:Landroid/ranging/uwb/UwbAddress;

.field private final mParams:Landroid/ranging/uwb/DlTdoaRangingParams;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;

.field private final mTagDevice:Landroid/ranging/RangingDevice;


# direct methods
.method public constructor <init>(Landroid/ranging/uwb/DlTdoaRangingParams;Landroid/ranging/SessionConfig;ILandroid/ranging/RangingDevice;Landroid/ranging/uwb/UwbAddress;)V
    .registers 6

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p3, p1

    check-cast p3, Landroid/ranging/uwb/DlTdoaRangingParams;

    iput-object p1, p0, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    .line 49
    iput-object p2, p0, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 50
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p4

    check-cast p1, Landroid/ranging/RangingDevice;

    iput-object p4, p0, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mTagDevice:Landroid/ranging/RangingDevice;

    .line 51
    iput-object p5, p0, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mAddress:Landroid/ranging/uwb/UwbAddress;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 85
    :cond_4
    instance-of v0, p1, Lcom/android/server/ranging/uwb/DlTdoaConfig;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 86
    :cond_a
    check-cast p1, Lcom/android/server/ranging/uwb/DlTdoaConfig;

    .line 87
    iget-object p0, p0, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    iget-object p1, p1, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getDeviceAddress()Landroid/ranging/uwb/UwbAddress;
    .registers 1

    .line 75
    iget-object p0, p0, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mAddress:Landroid/ranging/uwb/UwbAddress;

    return-object p0
.end method

.method public getDeviceRole()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public getParams()Landroid/ranging/uwb/DlTdoaRangingParams;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    return-object p0
.end method

.method public getRangingInterval()Ljava/time/Duration;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSessionConfig()Landroid/ranging/SessionConfig;
    .registers 1

    .line 79
    iget-object p0, p0, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method public getTechnology()Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 57
    sget-object p0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 92
    iget-object p0, p0, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DlTdoaConfig{mParams="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/ranging/uwb/DlTdoaConfig;->mParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
