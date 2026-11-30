.class public final Landroid/os/profiling/RateLimiter$CollectionEntry;
.super Ljava/lang/Object;
.source "RateLimiter.java"


# instance fields
.field public final mCost:I

.field public final mTimestamp:Ljava/lang/Long;

.field public final mUid:I


# direct methods
.method constructor <init>(IILjava/lang/Long;)V
    .registers 4

    .line 707
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 708
    iput p1, p0, Landroid/os/profiling/RateLimiter$CollectionEntry;->mUid:I

    .line 709
    iput p2, p0, Landroid/os/profiling/RateLimiter$CollectionEntry;->mCost:I

    .line 710
    iput-object p3, p0, Landroid/os/profiling/RateLimiter$CollectionEntry;->mTimestamp:Ljava/lang/Long;

    return-void
.end method


# virtual methods
.method toProto()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;
    .registers 4

    .line 714
    invoke-static {}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->newBuilder()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;

    move-result-object v0

    iget v1, p0, Landroid/os/profiling/RateLimiter$CollectionEntry;->mUid:I

    .line 715
    invoke-virtual {v0, v1}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;->setUid(I)Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;

    move-result-object v0

    iget v1, p0, Landroid/os/profiling/RateLimiter$CollectionEntry;->mCost:I

    .line 716
    invoke-virtual {v0, v1}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;->setCost(I)Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;

    move-result-object v0

    iget-object p0, p0, Landroid/os/profiling/RateLimiter$CollectionEntry;->mTimestamp:Ljava/lang/Long;

    .line 717
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;->setTimestamp(J)Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;

    move-result-object p0

    .line 718
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    return-object p0
.end method
