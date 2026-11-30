.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;
.super Ljava/lang/Object;
.source "RangingReportMetadata.java"


# instance fields
.field private final mRawNtfData:[B

.field private final mSessionId:J


# direct methods
.method private constructor <init>(J[B)V
    .registers 4

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;->mSessionId:J

    .line 55
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;->mRawNtfData:[B

    return-void
.end method

.method synthetic constructor <init>(J[BLcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$1;)V
    .registers 5

    .line 30
    invoke-direct {p0, p1, p2, p3}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;-><init>(J[B)V

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 63
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 65
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static getBundleVersion()I
    .registers 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 83
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 84
    const-string v1, "bundle_version"

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 85
    const-string v1, "session_id"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;->mSessionId:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 86
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;->mRawNtfData:[B

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "raw_ntf_data"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
