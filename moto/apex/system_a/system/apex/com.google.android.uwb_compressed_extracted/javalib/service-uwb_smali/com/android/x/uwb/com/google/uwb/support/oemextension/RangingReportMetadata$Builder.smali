.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;
.super Ljava/lang/Object;
.source "RangingReportMetadata.java"


# instance fields
.field private mRawNtfData:[B

.field private mSessionId:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;
    .registers 5

    .line 122
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;

    iget-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;->mSessionId:J

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;->mRawNtfData:[B

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p0, v3}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;-><init>(J[BLcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$1;)V

    return-object v0
.end method

.method public setRawNtfData([B)Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;
    .registers 2

    .line 117
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;->mRawNtfData:[B

    return-object p0
.end method

.method public setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;
    .registers 3

    .line 112
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;->mSessionId:J

    return-object p0
.end method
