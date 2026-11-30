.class public Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;
.super Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams;
.source "GenericSpecificationParams.java"


# instance fields
.field private final mAliroSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

.field private final mAntennaModeCapabilities:Ljava/util/EnumSet;

.field private final mCccSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

.field private mFiraSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

.field private final mHasPowerStatsSupport:Z

.field private final mMaxSupportedSessionCount:I

.field private final mRadarSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)V
    .registers 3

    .line 66
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams;-><init>()V

    .line 67
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mFiraSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->access$000(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mFiraSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    .line 68
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mCccSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->access$100(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mCccSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    .line 69
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mAliroSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->access$200(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mAliroSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    .line 70
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mRadarSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->access$300(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mRadarSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    .line 71
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mHasPowerStatsSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->access$400(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mHasPowerStatsSupport:Z

    .line 72
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mAntennaModeCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->access$500(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mAntennaModeCapabilities:Ljava/util/EnumSet;

    .line 73
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->mMaxSupportedSessionCount:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->access$600(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mMaxSupportedSessionCount:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$1;)V
    .registers 3

    .line 44
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;
    .registers 3

    .line 145
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    .line 147
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object p0

    return-object p0

    .line 150
    :cond_c
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;
    .registers 4

    .line 155
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;-><init>()V

    const-string v1, "supported_antenna_modes"

    const/4 v2, 0x0

    .line 157
    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 158
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams$AntennaModeCapabilityFlag;

    move-result-object v2

    .line 156
    invoke-static {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setAntennaModeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;

    move-result-object v0

    const-string v1, "max_supported_session_count"

    .line 159
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setMaxSupportedSessionCount(I)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;

    move-result-object v0

    const-string v1, "power_stats_query"

    .line 160
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->hasPowerStatsSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;

    move-result-object v0

    .line 162
    const-string v1, "fira"

    .line 164
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getPersistableBundle(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v1

    .line 163
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v1

    .line 162
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setFiraSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;

    move-result-object v0

    .line 166
    const-string v1, "ccc"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getPersistableBundle(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v1

    if-eqz v1, :cond_4a

    .line 169
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    move-result-object v1

    .line 168
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setCccSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;

    move-result-object v0

    .line 172
    :cond_4a
    const-string v1, "aliro"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getPersistableBundle(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v1

    if-eqz v1, :cond_5a

    .line 175
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    move-result-object v1

    .line 174
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setAliroSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;

    move-result-object v0

    .line 178
    :cond_5a
    const-string v1, "radar"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getPersistableBundle(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    if-eqz p0, :cond_6a

    .line 182
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    move-result-object p0

    .line 181
    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->setRadarSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;

    move-result-object v0

    .line 184
    :cond_6a
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAliroSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;
    .registers 1

    .line 93
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mAliroSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    return-object p0
.end method

.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getCccSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;
    .registers 1

    .line 88
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mCccSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    return-object p0
.end method

.method public getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;
    .registers 1

    .line 83
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mFiraSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    return-object p0
.end method

.method public getMaxSupportedSessionCount()I
    .registers 1

    .line 114
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mMaxSupportedSessionCount:I

    return p0
.end method

.method public hasPowerStatsSupport()Z
    .registers 1

    .line 105
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mHasPowerStatsSupport:Z

    return p0
.end method

.method public setFiraSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)V
    .registers 2

    .line 118
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mFiraSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    return-void
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 123
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 124
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mFiraSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    .line 125
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v1

    .line 124
    const-string v2, "fira"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putPersistableBundle(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    .line 126
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mAliroSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    if-eqz v1, :cond_1c

    .line 127
    const-string v2, "aliro"

    .line 128
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v1

    .line 127
    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putPersistableBundle(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    .line 130
    :cond_1c
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mCccSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    if-eqz v1, :cond_29

    .line 131
    const-string v2, "ccc"

    .line 132
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v1

    .line 131
    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putPersistableBundle(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    .line 134
    :cond_29
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mRadarSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    if-eqz v1, :cond_36

    .line 135
    const-string v2, "radar"

    .line 136
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v1

    .line 135
    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putPersistableBundle(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    .line 138
    :cond_36
    const-string v1, "power_stats_query"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mHasPowerStatsSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 139
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mAntennaModeCapabilities:Ljava/util/EnumSet;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    const-string v2, "supported_antenna_modes"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 140
    const-string v1, "max_supported_session_count"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->mMaxSupportedSessionCount:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
