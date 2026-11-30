.class public Lcom/android/server/wifi/AfcLocationUtil;
.super Ljava/lang/Object;
.source "AfcLocationUtil.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkLocation(Lcom/android/server/wifi/AfcLocation;Landroid/location/Location;)Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;
    .registers 3

    .line 53
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/AfcLocation;->checkLocation(Landroid/location/Location;)Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    move-result-object p0

    return-object p0
.end method

.method public createAfcLocation(Landroid/location/Location;)Lcom/android/server/wifi/AfcLocation;
    .registers 11

    .line 40
    new-instance v0, Lcom/android/server/wifi/AfcEllipseLocation;

    new-instance v7, Ljava/util/Random;

    invoke-direct {v7}, Ljava/util/Random;-><init>()V

    const/16 v1, 0x1f4

    const/16 v2, 0x1f4

    const-wide v3, 0x4056800000000000L    # 90.0

    const-wide v5, 0x3f50624dd2f1a9fcL    # 0.001

    move-object v8, p1

    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/AfcEllipseLocation;-><init>(IIDDLjava/util/Random;Landroid/location/Location;)V

    return-object v0
.end method
