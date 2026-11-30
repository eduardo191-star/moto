.class public Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
.super Ljava/lang/Object;
.source "GenericSpecificationParams.java"


# instance fields
.field private mAliroSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

.field private mAntennaModeCapabilities:Ljava/util/EnumSet;

.field private mCccSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

.field private mFiraSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

.field private mHasPowerStatsSupport:Z

.field private mMaxSupportedSessionCount:I

.field private mRadarSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 189
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mFiraSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    .line 190
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mCccSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    .line 191
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mAliroSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    .line 192
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mRadarSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    const/4 v0, 0x0

    .line 194
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mHasPowerStatsSupport:Z

    .line 195
    const-class v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    .line 196
    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mAntennaModeCapabilities:Ljava/util/EnumSet;

    const/4 v0, 0x5

    .line 197
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mMaxSupportedSessionCount:I

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;
    .registers 1

    .line 188
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mFiraSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;
    .registers 1

    .line 188
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mCccSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;
    .registers 1

    .line 188
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mAliroSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;
    .registers 1

    .line 188
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mRadarSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Z
    .registers 1

    .line 188
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mHasPowerStatsSupport:Z

    return p0
.end method

.method static synthetic access$500(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Ljava/util/EnumSet;
    .registers 1

    .line 188
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mAntennaModeCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$600(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)I
    .registers 1

    .line 188
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mMaxSupportedSessionCount:I

    return p0
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;
    .registers 3

    .line 264
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$1;)V

    return-object v0
.end method

.method public hasPowerStatsSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    .registers 2

    .line 239
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mHasPowerStatsSupport:Z

    return-object p0
.end method

.method public setAliroSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    .registers 2

    .line 222
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mAliroSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    return-object p0
.end method

.method public setAntennaModeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    .registers 3

    .line 248
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mAntennaModeCapabilities:Ljava/util/EnumSet;

    invoke-virtual {v0, p1}, Ljava/util/EnumSet;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public setCccSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    .registers 2

    .line 213
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mCccSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    return-object p0
.end method

.method public setFiraSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    .registers 2

    .line 204
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mFiraSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    return-object p0
.end method

.method public setMaxSupportedSessionCount(I)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    .registers 2

    .line 256
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mMaxSupportedSessionCount:I

    return-object p0
.end method

.method public setRadarSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;
    .registers 2

    .line 231
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mRadarSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    return-object p0
.end method
