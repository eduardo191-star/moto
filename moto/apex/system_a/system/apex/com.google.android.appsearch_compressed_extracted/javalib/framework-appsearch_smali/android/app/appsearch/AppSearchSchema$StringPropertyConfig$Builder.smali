.class public final Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mCardinality:I

.field private blacklist mDeletePropagationType:I

.field private blacklist mDescription:Ljava/lang/String;

.field private blacklist mIndexingType:I

.field private blacklist mJoinableValueType:I

.field private final blacklist mPropertyName:Ljava/lang/String;

.field private blacklist mTokenizerType:I


# direct methods
.method public constructor whitelist <init>(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mDescription:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v0, 0x2

    .line 9
    iput v0, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mCardinality:I

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput v0, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mIndexingType:I

    .line 13
    .line 14
    iput v0, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mTokenizerType:I

    .line 15
    .line 16
    iput v0, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mJoinableValueType:I

    .line 17
    .line 18
    iput v0, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mDeletePropagationType:I

    .line 19
    .line 20
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    iput-object p1, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mPropertyName:Ljava/lang/String;

    .line 24
    .line 25
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;
    .registers 6

    .line 1
    iget v0, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mTokenizerType:I

    .line 2
    .line 3
    iget v1, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mIndexingType:I

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    if-nez v0, :cond_13

    .line 8
    .line 9
    if-nez v1, :cond_c

    .line 10
    .line 11
    move v0, v3

    .line 12
    goto :goto_d

    .line 13
    :cond_c
    move v0, v2

    .line 14
    :goto_d
    const-string v1, "Cannot set TOKENIZER_TYPE_NONE with an indexing type other than INDEXING_TYPE_NONE."

    .line 15
    .line 16
    invoke-static {v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 17
    .line 18
    .line 19
    goto :goto_1d

    .line 20
    :cond_13
    if-eqz v1, :cond_17

    .line 21
    .line 22
    move v0, v3

    .line 23
    goto :goto_18

    .line 24
    :cond_17
    move v0, v2

    .line 25
    :goto_18
    const-string v1, "Cannot set TOKENIZER_TYPE_PLAIN with INDEXING_TYPE_NONE."

    .line 26
    .line 27
    invoke-static {v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 28
    .line 29
    .line 30
    :goto_1d
    iget v0, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mDeletePropagationType:I

    .line 31
    .line 32
    if-eqz v0, :cond_2b

    .line 33
    .line 34
    iget v0, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mJoinableValueType:I

    .line 35
    .line 36
    if-ne v0, v3, :cond_26

    .line 37
    .line 38
    move v2, v3

    .line 39
    :cond_26
    const-string v0, "Cannot set delete propagation without setting JOINABLE_VALUE_TYPE_QUALIFIED_ID."

    .line 40
    .line 41
    invoke-static {v2, v0}, Landroid/app/appsearch/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 42
    .line 43
    .line 44
    :cond_2b
    new-instance v0, Landroid/app/appsearch/safeparcel/PropertyConfigParcel$StringIndexingConfigParcel;

    .line 45
    .line 46
    iget v1, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mIndexingType:I

    .line 47
    .line 48
    iget v2, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mTokenizerType:I

    .line 49
    .line 50
    invoke-direct {v0, v1, v2}, Landroid/app/appsearch/safeparcel/PropertyConfigParcel$StringIndexingConfigParcel;-><init>(II)V

    .line 51
    .line 52
    .line 53
    new-instance v1, Landroid/app/appsearch/safeparcel/PropertyConfigParcel$JoinableConfigParcel;

    .line 54
    .line 55
    iget v2, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mJoinableValueType:I

    .line 56
    .line 57
    iget v3, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mDeletePropagationType:I

    .line 58
    .line 59
    invoke-direct {v1, v2, v3}, Landroid/app/appsearch/safeparcel/PropertyConfigParcel$JoinableConfigParcel;-><init>(II)V

    .line 60
    .line 61
    .line 62
    new-instance v2, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 63
    .line 64
    iget-object v3, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mPropertyName:Ljava/lang/String;

    .line 65
    .line 66
    iget-object v4, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mDescription:Ljava/lang/String;

    .line 67
    .line 68
    iget p0, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mCardinality:I

    .line 69
    .line 70
    invoke-static {v3, v4, p0, v0, v1}, Landroid/app/appsearch/safeparcel/PropertyConfigParcel;->createForString(Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/safeparcel/PropertyConfigParcel$StringIndexingConfigParcel;Landroid/app/appsearch/safeparcel/PropertyConfigParcel$JoinableConfigParcel;)Landroid/app/appsearch/safeparcel/PropertyConfigParcel;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    invoke-direct {v2, p0}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;-><init>(Landroid/app/appsearch/safeparcel/PropertyConfigParcel;)V

    .line 75
    .line 76
    .line 77
    return-object v2
.end method

.method public whitelist setCardinality(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;
    .registers 5

    .line 1
    const/4 v0, 0x3

    .line 2
    const-string v1, "cardinality"

    .line 3
    .line 4
    const/4 v2, 0x1

    .line 5
    invoke-static {p1, v2, v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkArgumentInRange(IIILjava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iput p1, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mCardinality:I

    .line 9
    .line 10
    return-object p0
.end method

.method public blacklist setDeletePropagationType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;
    .registers 5

    .line 1
    const/4 v0, 0x1

    .line 2
    const-string v1, "deletePropagationType"

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-static {p1, v2, v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkArgumentInRange(IIILjava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iput p1, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mDeletePropagationType:I

    .line 9
    .line 10
    return-object p0
.end method

.method public whitelist setDescription(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;
    .registers 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mDescription:Ljava/lang/String;

    .line 5
    .line 6
    return-object p0
.end method

.method public whitelist setIndexingType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;
    .registers 5

    .line 1
    const/4 v0, 0x2

    .line 2
    const-string v1, "indexingType"

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-static {p1, v2, v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkArgumentInRange(IIILjava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iput p1, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mIndexingType:I

    .line 9
    .line 10
    return-object p0
.end method

.method public whitelist setJoinableValueType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;
    .registers 5

    .line 1
    const/4 v0, 0x1

    .line 2
    const-string v1, "joinableValueType"

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-static {p1, v2, v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkArgumentInRange(IIILjava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iput p1, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mJoinableValueType:I

    .line 9
    .line 10
    return-object p0
.end method

.method public whitelist setTokenizerType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;
    .registers 5

    .line 1
    const/4 v0, 0x3

    .line 2
    const-string v1, "tokenizerType"

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-static {p1, v2, v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkArgumentInRange(IIILjava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iput p1, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->mTokenizerType:I

    .line 9
    .line 10
    return-object p0
.end method
