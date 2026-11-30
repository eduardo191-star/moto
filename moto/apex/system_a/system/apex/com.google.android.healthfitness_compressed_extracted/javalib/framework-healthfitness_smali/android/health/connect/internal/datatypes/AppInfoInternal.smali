.class public final Landroid/health/connect/internal/datatypes/AppInfoInternal;
.super Ljava/lang/Object;
.source "AppInfoInternal.java"


# instance fields
.field private final blacklist mDeviceInfoId:Ljava/lang/Long;

.field private final blacklist mIcon:[B

.field private blacklist mId:J

.field private final blacklist mName:Ljava/lang/String;

.field private final blacklist mPackageName:Ljava/lang/String;

.field private blacklist mRecordTypesUsed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(JLjava/lang/String;Ljava/lang/String;[BLjava/util/Set;Ljava/lang/Long;)V
    .registers 8
    .param p1, "id"    # J
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "name"    # Ljava/lang/String;
    .param p5, "icon"    # [B
    .param p7, "deviceInfoId"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/Long;",
            ")V"
        }
    .end annotation

    .line 44
    .local p6, "recordTypesUsed":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mId:J

    .line 46
    iput-object p3, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mPackageName:Ljava/lang/String;

    .line 47
    iput-object p4, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mName:Ljava/lang/String;

    .line 48
    iput-object p5, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mIcon:[B

    .line 49
    iput-object p6, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mRecordTypesUsed:Ljava/util/Set;

    .line 50
    iput-object p7, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mDeviceInfoId:Ljava/lang/Long;

    .line 51
    return-void
.end method


# virtual methods
.method public blacklist getDeviceInfoId()Ljava/lang/Long;
    .registers 2

    .line 92
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mDeviceInfoId:Ljava/lang/Long;

    return-object v0
.end method

.method public blacklist getIcon()[B
    .registers 2

    .line 82
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mIcon:[B

    return-object v0
.end method

.method public blacklist getId()J
    .registers 3

    .line 55
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mId:J

    return-wide v0
.end method

.method public blacklist getName()Ljava/lang/String;
    .registers 2

    .line 77
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 2

    .line 72
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getRecordTypesUsed()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mRecordTypesUsed:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist setId(J)Landroid/health/connect/internal/datatypes/AppInfoInternal;
    .registers 3
    .param p1, "id"    # J

    .line 61
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mId:J

    .line 62
    return-object p0
.end method

.method public blacklist setRecordTypesUsed(Ljava/util/Set;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 67
    .local p1, "recordTypesUsed":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mRecordTypesUsed:Ljava/util/Set;

    .line 68
    return-void
.end method

.method public blacklist toExternal()Landroid/health/connect/datatypes/AppInfo;
    .registers 5

    .line 99
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mIcon:[B

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_10

    :cond_6
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mIcon:[B

    iget-object v1, p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;->mIcon:[B

    array-length v1, v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 100
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    :goto_10
    new-instance v1, Landroid/health/connect/datatypes/AppInfo$Builder;

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3, v0}, Landroid/health/connect/datatypes/AppInfo$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1}, Landroid/health/connect/datatypes/AppInfo$Builder;->build()Landroid/health/connect/datatypes/AppInfo;

    move-result-object v1

    return-object v1
.end method
