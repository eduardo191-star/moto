.class public final Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;
.super Ljava/lang/Object;
.source "AliroRangingStartedParams.java"


# instance fields
.field private mHopModeKey:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mStartingStsIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mUwbTime0:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mStartingStsIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 127
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mUwbTime0:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 128
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mHopModeKey:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 129
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 130
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 125
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mStartingStsIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 125
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mUwbTime0:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 125
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mHopModeKey:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 125
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 125
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;
    .registers 3

    .line 158
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$1;)V

    return-object v0
.end method

.method public setHopModeKey(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;
    .registers 3

    .line 143
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mHopModeKey:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;
    .registers 3

    .line 153
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setStartingStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;
    .registers 3

    .line 133
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mStartingStsIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;
    .registers 3

    .line 148
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setUwbTime0(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;
    .registers 4

    .line 138
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mUwbTime0:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
