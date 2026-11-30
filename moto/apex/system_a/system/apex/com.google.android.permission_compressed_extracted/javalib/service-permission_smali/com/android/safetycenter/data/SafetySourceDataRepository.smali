.class final Lcom/android/safetycenter/data/SafetySourceDataRepository;
.super Ljava/lang/Object;
.source "SafetySourceDataRepository.java"


# instance fields
.field private final mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

.field private final mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

.field private final mSafetySourceData:Landroid/util/ArrayMap;

.field private final mSafetySourceErrors:Landroid/util/ArraySet;

.field private final mSafetySourceLastUpdated:Landroid/util/ArrayMap;

.field private final mSourceStates:Landroid/util/ArrayMap;


# direct methods
.method constructor <init>(Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;)V
    .registers 4

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    .line 62
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    .line 63
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceLastUpdated:Landroid/util/ArrayMap;

    .line 64
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    .line 73
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    .line 74
    iput-object p2, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    return-void
.end method

.method private static dumpArrayMap(Ljava/io/PrintWriter;Landroid/util/ArrayMap;Ljava/lang/String;)V
    .registers 6

    .line 347
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 348
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " ("

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p2, 0x0

    :goto_21
    if-ge p2, v0, :cond_4f

    .line 350
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\t["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_21

    .line 352
    :cond_4f
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method private setLastUpdatedNow(Lcom/android/safetycenter/SafetySourceKey;)V
    .registers 4

    .line 278
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceLastUpdated:Landroid/util/ArrayMap;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private setSafetySourceDataInternal(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;)V
    .registers 6

    .line 106
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 111
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    if-nez p2, :cond_17

    .line 108
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    iget-object p2, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_43

    .line 111
    :cond_17
    invoke-virtual {v1, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    .line 112
    :goto_1b
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_39

    .line 113
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetySourceIssue;

    invoke-virtual {v2}, Landroid/safetycenter/SafetySourceIssue;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 115
    :cond_39
    iget-object p2, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    :goto_43
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    .line 118
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result p1

    .line 117
    invoke-virtual {p0, v0, p2, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->updateIssuesForSource(Landroid/util/ArraySet;Ljava/lang/String;I)V

    return-void
.end method

.method private setSafetySourceError(Lcom/android/safetycenter/SafetySourceKey;)Z
    .registers 5

    .line 201
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->setLastUpdatedNow(Lcom/android/safetycenter/SafetySourceKey;)V

    .line 202
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    .line 203
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_f

    move v0, v2

    goto :goto_10

    :cond_f
    move v0, v1

    .line 204
    :goto_10
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    .line 205
    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    move-result p0

    if-nez v0, :cond_1c

    if-eqz p0, :cond_1b

    goto :goto_1c

    :cond_1b
    return v1

    :cond_1c
    :goto_1c
    return v2
.end method


# virtual methods
.method clear()V
    .registers 2

    .line 297
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 298
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->clear()V

    .line 299
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceLastUpdated:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 300
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->clear()V

    return-void
.end method

.method clearForUser(I)V
    .registers 4

    .line 306
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_20

    .line 307
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/SafetySourceKey;

    .line 308
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result v1

    if-ne v1, p1, :cond_1d

    .line 309
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    :cond_1d
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 312
    :cond_20
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_28
    if-ltz v0, :cond_40

    .line 313
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    invoke-virtual {v1, v0}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/SafetySourceKey;

    .line 314
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result v1

    if-ne v1, p1, :cond_3d

    .line 315
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    invoke-virtual {v1, v0}, Landroid/util/ArraySet;->removeAt(I)Ljava/lang/Object;

    :cond_3d
    add-int/lit8 v0, v0, -0x1

    goto :goto_28

    .line 318
    :cond_40
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceLastUpdated:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_48
    if-ltz v0, :cond_60

    .line 319
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceLastUpdated:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/SafetySourceKey;

    .line 320
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result v1

    if-ne v1, p1, :cond_5d

    .line 321
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceLastUpdated:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    :cond_5d
    add-int/lit8 v0, v0, -0x1

    goto :goto_48

    .line 324
    :cond_60
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_68
    if-ltz v0, :cond_80

    .line 325
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/SafetySourceKey;

    .line 326
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result v1

    if-ne v1, p1, :cond_7d

    .line 327
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    :cond_7d
    add-int/lit8 v0, v0, -0x1

    goto :goto_68

    :cond_80
    return-void
.end method

.method dump(Ljava/io/PrintWriter;)V
    .registers 7

    .line 334
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    const-string v1, "SOURCE DATA"

    invoke-static {p1, v0, v1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->dumpArrayMap(Ljava/io/PrintWriter;Landroid/util/ArrayMap;Ljava/lang/String;)V

    .line 335
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v0

    .line 336
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SOURCE ERRORS ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_24
    if-ge v1, v0, :cond_4a

    .line 338
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    invoke-virtual {v2, v1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/safetycenter/SafetySourceKey;

    .line 339
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\t["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 341
    :cond_4a
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 342
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceLastUpdated:Landroid/util/ArrayMap;

    const-string v1, "LAST UPDATED"

    invoke-static {p1, v0, v1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->dumpArrayMap(Ljava/io/PrintWriter;Landroid/util/ArrayMap;Ljava/lang/String;)V

    .line 343
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    const-string v0, "SOURCE STATES"

    invoke-static {p1, p0, v0}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->dumpArrayMap(Ljava/io/PrintWriter;Landroid/util/ArrayMap;Ljava/lang/String;)V

    return-void
.end method

.method getSafetySourceData(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;
    .registers 2

    .line 134
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/safetycenter/SafetySourceData;

    return-object p0
.end method

.method getSafetySourceIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetySourceIssue;
    .registers 7

    .line 219
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v1

    .line 218
    invoke-static {v0, v1}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object v0

    .line 220
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/safetycenter/SafetySourceData;

    const/4 v0, 0x0

    if-nez p0, :cond_18

    return-object v0

    .line 224
    :cond_18
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    .line 227
    :goto_1d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3b

    .line 228
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetySourceIssue;

    .line 230
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceIssueId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Landroid/safetycenter/SafetySourceIssue;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    return-object v2

    :cond_38
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_3b
    return-object v0
.end method

.method getSafetySourceIssueAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Landroid/safetycenter/SafetySourceIssue$Action;
    .registers 3

    .line 251
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->getSafetySourceIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 257
    :cond_c
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    invoke-virtual {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->getSafetySourceIssueAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Landroid/safetycenter/SafetySourceIssue;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object p0

    return-object p0
.end method

.method getSafetySourceLastUpdated(Lcom/android/safetycenter/SafetySourceKey;)J
    .registers 2

    .line 269
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceLastUpdated:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    if-eqz p0, :cond_f

    .line 271
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0

    :cond_f
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method getSourceState(Lcom/android/safetycenter/SafetySourceKey;)I
    .registers 2

    .line 287
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_f

    .line 289
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x2

    return p0
.end method

.method markSafetySourceRefreshTimedOut(Lcom/android/safetycenter/SafetySourceKey;Z)Z
    .registers 5

    .line 189
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p2, :cond_e

    const/4 p0, 0x0

    return p0

    .line 193
    :cond_e
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->setSafetySourceError(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result p0

    return p0
.end method

.method reportSafetySourceError(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceErrorDetails;)Z
    .registers 5

    .line 166
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceErrorDetails;->getSafetyEvent()Landroid/safetycenter/SafetyEvent;

    move-result-object p2

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error reported from source: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", for event: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SafetySourceDataRepo"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    invoke-virtual {p2}, Landroid/safetycenter/SafetyEvent;->getType()I

    move-result p2

    const/16 v0, 0x190

    if-eq p2, v0, :cond_3b

    const/16 v0, 0x12c

    if-ne p2, v0, :cond_2c

    goto :goto_3b

    .line 177
    :cond_2c
    iget-object p2, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSourceStates:Landroid/util/ArrayMap;

    const/4 v0, 0x5

    .line 178
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 177
    invoke-virtual {p2, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->setSafetySourceError(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result p0

    return p0

    :cond_3b
    :goto_3b
    const/4 p0, 0x0

    return p0
.end method

.method setSafetySourceData(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;)Z
    .registers 5

    .line 93
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    .line 94
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 95
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-nez v0, :cond_15

    .line 98
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->setSafetySourceDataInternal(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;)V

    .line 101
    :cond_15
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->setLastUpdatedNow(Lcom/android/safetycenter/SafetySourceKey;)V

    if-eqz v0, :cond_1f

    if-eqz v1, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method sourceHasData(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;)Z
    .registers 4

    .line 148
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 153
    :cond_a
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceData:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method sourceHasError(Lcom/android/safetycenter/SafetySourceKey;)Z
    .registers 2

    .line 139
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceDataRepository;->mSafetySourceErrors:Landroid/util/ArraySet;

    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
