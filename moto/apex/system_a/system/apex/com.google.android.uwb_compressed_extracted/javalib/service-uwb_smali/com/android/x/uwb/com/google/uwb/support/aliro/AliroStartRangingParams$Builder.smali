.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;
.super Ljava/lang/Object;
.source "AliroStartRangingParams.java"


# instance fields
.field private mAbsoluteInitiationTimeUs:J

.field private mInitiationTimeMs:J

.field private mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mStsIndex:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 130
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const-wide/16 v0, 0x0

    .line 131
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mInitiationTimeMs:J

    .line 132
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    const/4 v0, 0x0

    .line 133
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mStsIndex:I

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 128
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 128
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)J
    .registers 3

    .line 128
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mInitiationTimeMs:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)J
    .registers 3

    .line 128
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)I
    .registers 1

    .line 128
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mStsIndex:I

    return p0
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;
    .registers 3

    .line 168
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$1;)V

    return-object v0
.end method

.method public setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;
    .registers 3

    .line 163
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    return-object p0
.end method

.method public setInitiationTimeMs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;
    .registers 3

    .line 147
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mInitiationTimeMs:J

    return-object p0
.end method

.method public setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;
    .registers 3

    .line 141
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;
    .registers 3

    .line 136
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;
    .registers 2

    .line 152
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mStsIndex:I

    return-object p0
.end method
