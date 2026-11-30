.class public Lcom/android/server/ranging/cs/CsConfig;
.super Ljava/lang/Object;
.source "CsConfig.java"

# interfaces
.implements Lcom/android/server/ranging/session/ConfigurationManager$UnicastTechnologyConfig;


# static fields
.field public static final CS_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;


# instance fields
.field private final mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

.field private final mPeerDevice:Landroid/ranging/RangingDevice;

.field private final mRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const/4 v0, 0x1

    .line 52
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-wide/16 v2, 0xc8

    invoke-static {v2, v3}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v2

    const/4 v0, 0x2

    .line 53
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-wide/16 v4, 0x5

    invoke-static {v4, v5}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v4

    const/4 v0, 0x3

    .line 54
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-wide/16 v6, 0x64

    invoke-static {v6, v7}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v6

    .line 51
    invoke-static/range {v1 .. v6}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/cs/CsConfig;->CS_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    return-void
.end method

.method public constructor <init>(Landroid/ranging/ble/cs/BleCsRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;Landroid/bluetooth/BluetoothDevice;)V
    .registers 5

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Lcom/android/server/ranging/cs/CsConfig;->mRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    .line 67
    iput-object p2, p0, Lcom/android/server/ranging/cs/CsConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 68
    iput-object p3, p0, Lcom/android/server/ranging/cs/CsConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    .line 69
    iput-object p4, p0, Lcom/android/server/ranging/cs/CsConfig;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 126
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/cs/CsConfig;

    const/4 v2, 0x0

    if-eqz v1, :cond_2a

    check-cast p1, Lcom/android/server/ranging/cs/CsConfig;

    .line 127
    iget-object v1, p0, Lcom/android/server/ranging/cs/CsConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object v3, p1, Lcom/android/server/ranging/cs/CsConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-object v1, p0, Lcom/android/server/ranging/cs/CsConfig;->mRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    iget-object v3, p1, Lcom/android/server/ranging/cs/CsConfig;->mRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    .line 128
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    iget-object p1, p1, Lcom/android/server/ranging/cs/CsConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    .line 129
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2a

    return v0

    :cond_2a
    return v2
.end method

.method public getDeviceRole()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getPeerBluetoothDevice()Landroid/bluetooth/BluetoothDevice;
    .registers 1

    .line 106
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfig;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    return-object p0
.end method

.method public getPeerDevice()Landroid/ranging/RangingDevice;
    .registers 1

    .line 102
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    return-object p0
.end method

.method public getRangingInterval()Ljava/time/Duration;
    .registers 3

    .line 87
    invoke-virtual {p0}, Lcom/android/server/ranging/cs/CsConfig;->getRangingParams()Landroid/ranging/ble/cs/BleCsRangingParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/ranging/ble/cs/BleCsRangingParams;->getRangingUpdateRate()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_27

    const/4 v0, 0x2

    if-eq p0, v0, :cond_20

    const/4 v0, 0x3

    if-ne p0, v0, :cond_18

    const-wide/16 v0, 0x64

    .line 90
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 91
    :cond_18
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown update rate"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_20
    const-wide/16 v0, 0x5

    .line 89
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    :cond_27
    const-wide/16 v0, 0xc8

    .line 88
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public getRangingParams()Landroid/ranging/ble/cs/BleCsRangingParams;
    .registers 1

    .line 82
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfig;->mRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    return-object p0
.end method

.method public getSessionConfig()Landroid/ranging/SessionConfig;
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method public getTechnology()Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 74
    sget-object p0, Lcom/android/server/ranging/RangingTechnology;->CS:Lcom/android/server/ranging/RangingTechnology;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 134
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object v1, p0, Lcom/android/server/ranging/cs/CsConfig;->mRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CsConfig{ mSessionConfig="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/cs/CsConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/cs/CsConfig;->mRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPeerDevice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/cs/CsConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPeerBluetoothDevice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfig;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
