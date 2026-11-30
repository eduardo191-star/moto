.class final Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;
.super Ljava/lang/Object;
.source "SatelliteController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/satellite/SatelliteController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProvisionSatelliteServiceArgument"
.end annotation


# instance fields
.field public blacklist callback:Ljava/util/function/Consumer;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public blacklist provisionData:[B
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field public blacklist subId:I

.field public blacklist token:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method constructor blacklist <init>(Ljava/lang/String;[BLjava/util/function/Consumer;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 870
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 871
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->token:Ljava/lang/String;

    .line 872
    iput-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->provisionData:[B

    .line 873
    iput-object p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->callback:Ljava/util/function/Consumer;

    .line 874
    iput p4, p0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->subId:I

    return-void
.end method
