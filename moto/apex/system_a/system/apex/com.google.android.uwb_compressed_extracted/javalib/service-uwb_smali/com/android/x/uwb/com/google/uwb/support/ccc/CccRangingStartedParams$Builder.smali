.class public final Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;
.super Ljava/lang/Object;
.source "CccRangingStartedParams.java"


# instance fields
.field private mHopModeKey:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mStartingStsIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mUwbTime0:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mStartingStsIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 124
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mUwbTime0:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 125
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mHopModeKey:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 126
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 127
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 122
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mStartingStsIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 122
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mUwbTime0:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 122
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mHopModeKey:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 122
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 122
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;
    .registers 3

    .line 155
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$1;)V

    return-object v0
.end method

.method public setHopModeKey(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;
    .registers 3

    .line 140
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mHopModeKey:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;
    .registers 3

    .line 150
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setStartingStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mStartingStsIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;
    .registers 3

    .line 145
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setUwbTime0(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;
    .registers 4

    .line 135
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mUwbTime0:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
