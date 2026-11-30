.class public Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;
.super Ljava/lang/Object;
.source "WifiChip.java"


# instance fields
.field public final antennaMode:I

.field public final bandInfo:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 268
    iput p1, p0, Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;->bandInfo:I

    .line 269
    iput p2, p0, Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;->antennaMode:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{bandInfo="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;->bandInfo:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", antennaMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;->antennaMode:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
