.class public Lcom/android/server/adservices/BlockedTopicsManager;
.super Ljava/lang/Object;
.source "BlockedTopicsManager.java"


# instance fields
.field private final mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;

.field private final mUserIdentifier:I


# direct methods
.method public static synthetic $r8$lambda$SW55hN_MLLrSssEcLJ5guvROfqc(Lcom/android/server/adservices/BlockedTopicsManager;Landroid/app/adservices/topics/TopicParcel;)Landroid/adservices/topics/Topic;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/BlockedTopicsManager;->convertTopicParcelToTopic(Landroid/app/adservices/topics/TopicParcel;)Landroid/adservices/topics/Topic;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/server/adservices/data/topics/TopicsDao;I)V
    .registers 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    iput-object p1, p0, Lcom/android/server/adservices/BlockedTopicsManager;->mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;

    .line 44
    iput p2, p0, Lcom/android/server/adservices/BlockedTopicsManager;->mUserIdentifier:I

    return-void
.end method

.method private convertTopicParcelToTopic(Landroid/app/adservices/topics/TopicParcel;)Landroid/adservices/topics/Topic;
    .registers 8

    .line 95
    new-instance v0, Landroid/adservices/topics/Topic;

    .line 96
    invoke-virtual {p1}, Landroid/app/adservices/topics/TopicParcel;->getTaxonomyVersion()J

    move-result-wide v1

    .line 97
    invoke-virtual {p1}, Landroid/app/adservices/topics/TopicParcel;->getModelVersion()J

    move-result-wide v3

    .line 98
    invoke-virtual {p1}, Landroid/app/adservices/topics/TopicParcel;->getTopicId()I

    move-result v5

    invoke-direct/range {v0 .. v5}, Landroid/adservices/topics/Topic;-><init>(JJI)V

    return-object v0
.end method


# virtual methods
.method public clearAllBlockedTopics()V
    .registers 2

    .line 91
    iget-object v0, p0, Lcom/android/server/adservices/BlockedTopicsManager;->mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;

    iget p0, p0, Lcom/android/server/adservices/BlockedTopicsManager;->mUserIdentifier:I

    invoke-virtual {v0, p0}, Lcom/android/server/adservices/data/topics/TopicsDao;->clearAllBlockedTopicsOfUser(I)V

    return-void
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 5

    .line 103
    const-string v0, "%sBlockedTopicsManager:\n"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "  "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 109
    invoke-virtual {p0}, Lcom/android/server/adservices/BlockedTopicsManager;->retrieveAllBlockedTopics()Ljava/util/List;

    move-result-object p0

    .line 110
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    .line 111
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p2, "%s%d blocked topics\n"

    invoke-virtual {p1, p2, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return-void
.end method

.method public recordBlockedTopic(Ljava/util/List;)V
    .registers 3

    .line 54
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/adservices/BlockedTopicsManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/adservices/BlockedTopicsManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/adservices/BlockedTopicsManager;)V

    .line 55
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 56
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 57
    iget-object v0, p0, Lcom/android/server/adservices/BlockedTopicsManager;->mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;

    iget p0, p0, Lcom/android/server/adservices/BlockedTopicsManager;->mUserIdentifier:I

    invoke-virtual {v0, p1, p0}, Lcom/android/server/adservices/data/topics/TopicsDao;->recordBlockedTopic(Ljava/util/List;I)V

    return-void
.end method

.method public removeBlockedTopic(Landroid/app/adservices/topics/TopicParcel;)V
    .registers 3

    .line 66
    invoke-direct {p0, p1}, Lcom/android/server/adservices/BlockedTopicsManager;->convertTopicParcelToTopic(Landroid/app/adservices/topics/TopicParcel;)Landroid/adservices/topics/Topic;

    move-result-object p1

    .line 67
    iget-object v0, p0, Lcom/android/server/adservices/BlockedTopicsManager;->mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;

    iget p0, p0, Lcom/android/server/adservices/BlockedTopicsManager;->mUserIdentifier:I

    invoke-virtual {v0, p1, p0}, Lcom/android/server/adservices/data/topics/TopicsDao;->removeBlockedTopic(Landroid/adservices/topics/Topic;I)V

    return-void
.end method

.method public retrieveAllBlockedTopics()Ljava/util/List;
    .registers 6

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 77
    iget-object v1, p0, Lcom/android/server/adservices/BlockedTopicsManager;->mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;

    iget p0, p0, Lcom/android/server/adservices/BlockedTopicsManager;->mUserIdentifier:I

    invoke-virtual {v1, p0}, Lcom/android/server/adservices/data/topics/TopicsDao;->retrieveAllBlockedTopics(I)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/adservices/topics/Topic;

    .line 78
    new-instance v2, Landroid/app/adservices/topics/TopicParcel$Builder;

    invoke-direct {v2}, Landroid/app/adservices/topics/TopicParcel$Builder;-><init>()V

    .line 80
    invoke-virtual {v1}, Landroid/adservices/topics/Topic;->getModelVersion()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/app/adservices/topics/TopicParcel$Builder;->setModelVersion(J)Landroid/app/adservices/topics/TopicParcel$Builder;

    move-result-object v2

    .line 81
    invoke-virtual {v1}, Landroid/adservices/topics/Topic;->getTaxonomyVersion()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/app/adservices/topics/TopicParcel$Builder;->setTaxonomyVersion(J)Landroid/app/adservices/topics/TopicParcel$Builder;

    move-result-object v2

    .line 82
    invoke-virtual {v1}, Landroid/adservices/topics/Topic;->getTopicId()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/app/adservices/topics/TopicParcel$Builder;->setTopicId(I)Landroid/app/adservices/topics/TopicParcel$Builder;

    move-result-object v1

    .line 83
    invoke-virtual {v1}, Landroid/app/adservices/topics/TopicParcel$Builder;->build()Landroid/app/adservices/topics/TopicParcel;

    move-result-object v1

    .line 78
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_42
    return-object v0
.end method
