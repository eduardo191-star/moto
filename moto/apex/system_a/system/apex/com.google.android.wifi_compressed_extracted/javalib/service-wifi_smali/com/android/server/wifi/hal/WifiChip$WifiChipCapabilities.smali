.class public Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;
.super Ljava/lang/Object;
.source "WifiChip.java"


# instance fields
.field public final maxConcurrentTdlsSessionCount:I

.field public final maxMloAssociationLinkCount:I

.field public final maxMloStrLinkCount:I


# direct methods
.method public constructor <init>(III)V
    .registers 4

    .line 357
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 358
    iput p1, p0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;->maxMloAssociationLinkCount:I

    .line 359
    iput p2, p0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;->maxMloStrLinkCount:I

    .line 360
    iput p3, p0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;->maxConcurrentTdlsSessionCount:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 365
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{maxMloAssociationLinkCount="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;->maxMloAssociationLinkCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxMloStrLinkCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;->maxMloStrLinkCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxConcurrentTdlsSessionCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;->maxConcurrentTdlsSessionCount:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
