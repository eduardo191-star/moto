.class Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;
.super Ljava/lang/Object;
.source "SatelliteSessionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/satellite/SatelliteSessionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DatagramTransferState"
.end annotation


# instance fields
.field public blacklist receiveState:I

.field public blacklist sendState:I


# direct methods
.method constructor blacklist <init>(II)V
    .registers 3

    .line 434
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 435
    iput p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;->sendState:I

    .line 436
    iput p2, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;->receiveState:I

    return-void
.end method
