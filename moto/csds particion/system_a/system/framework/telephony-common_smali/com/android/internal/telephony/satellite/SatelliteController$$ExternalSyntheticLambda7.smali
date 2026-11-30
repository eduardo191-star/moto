.class public final synthetic Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/CancellationSignal$OnCancelListener;


# instance fields
.field public final synthetic blacklist f$0:Lcom/android/internal/telephony/satellite/SatelliteController;

.field public final synthetic blacklist f$1:Ljava/lang/String;

.field public final synthetic blacklist f$2:[B

.field public final synthetic blacklist f$3:I


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/String;[BI)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;->f$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;->f$2:[B

    iput p4, p0, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;->f$3:I

    return-void
.end method


# virtual methods
.method public final whitelist onCancel()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;->f$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;->f$2:[B

    iget p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;->f$3:I

    invoke-static {v0, v1, v2, p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->$r8$lambda$nFKjl-mtoqxMCyQpYNz2Q-4Hv_A(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/String;[BI)V

    return-void
.end method
