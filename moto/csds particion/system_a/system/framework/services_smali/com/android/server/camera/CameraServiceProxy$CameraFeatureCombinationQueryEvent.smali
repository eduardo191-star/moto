.class Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;
.super Ljava/lang/Object;
.source "CameraServiceProxy.java"

# interfaces
.implements Lcom/android/server/camera/CameraServiceProxy$CameraEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/camera/CameraServiceProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CameraFeatureCombinationQueryEvent"
.end annotation


# instance fields
.field private mFeatureCombinationStats:Landroid/hardware/CameraFeatureCombinationStats;


# direct methods
.method constructor <init>(Landroid/hardware/CameraFeatureCombinationStats;)V
    .registers 2
    .param p1, "featureCombinationStats"    # Landroid/hardware/CameraFeatureCombinationStats;

    .line 502
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 503
    iput-object p1, p0, Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;->mFeatureCombinationStats:Landroid/hardware/CameraFeatureCombinationStats;

    .line 504
    return-void
.end method


# virtual methods
.method public logSelf()V
    .registers 9

    .line 507
    const/4 v0, -0x1

    .line 508
    .local v0, "statusCode":I
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;->mFeatureCombinationStats:Landroid/hardware/CameraFeatureCombinationStats;

    iget v1, v1, Landroid/hardware/CameraFeatureCombinationStats;->mStatus:I

    sparse-switch v1, :sswitch_data_46

    goto :goto_10

    .line 516
    :sswitch_9
    const/16 v0, 0xa

    .line 517
    goto :goto_10

    .line 513
    :sswitch_c
    const/4 v0, 0x3

    .line 514
    goto :goto_10

    .line 510
    :sswitch_e
    const/4 v0, 0x0

    .line 511
    nop

    .line 521
    :goto_10
    const/4 v1, -0x1

    if-ne v0, v1, :cond_2e

    .line 522
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown feature combination query status code: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;->mFeatureCombinationStats:Landroid/hardware/CameraFeatureCombinationStats;

    iget v2, v2, Landroid/hardware/CameraFeatureCombinationStats;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CameraService_proxy"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    return-void

    .line 535
    :cond_2e
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;->mFeatureCombinationStats:Landroid/hardware/CameraFeatureCombinationStats;

    iget v2, v1, Landroid/hardware/CameraFeatureCombinationStats;->mUid:I

    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;->mFeatureCombinationStats:Landroid/hardware/CameraFeatureCombinationStats;

    iget-object v3, v1, Landroid/hardware/CameraFeatureCombinationStats;->mCameraId:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;->mFeatureCombinationStats:Landroid/hardware/CameraFeatureCombinationStats;

    iget v4, v1, Landroid/hardware/CameraFeatureCombinationStats;->mQueryType:I

    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;->mFeatureCombinationStats:Landroid/hardware/CameraFeatureCombinationStats;

    iget-wide v5, v1, Landroid/hardware/CameraFeatureCombinationStats;->mFeatureCombination:J

    const/16 v1, 0x384

    move v7, v0

    invoke-static/range {v1 .. v7}, Lcom/android/internal/util/FrameworkStatsLog;->write(IILjava/lang/String;IJI)V

    .line 541
    return-void

    nop

    :sswitch_data_46
    .sparse-switch
        0x0 -> :sswitch_e
        0x3 -> :sswitch_c
        0xa -> :sswitch_9
    .end sparse-switch
.end method
