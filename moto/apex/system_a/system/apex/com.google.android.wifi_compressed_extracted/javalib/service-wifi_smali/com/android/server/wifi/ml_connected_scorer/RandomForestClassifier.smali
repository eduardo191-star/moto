.class final Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;
.super Ljava/lang/Object;
.source "RandomForestClassifier.java"

# interfaces
.implements Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifier;


# instance fields
.field private final mModelId:I

.field private mTrees:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;I)V
    .registers 5

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p2, p0, Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;->mModelId:I

    .line 34
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;->mTrees:Ljava/util/List;

    .line 35
    invoke-virtual {p1}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->getDecisionTreesList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    .line 36
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;->mTrees:Ljava/util/List;

    new-instance v1, Lcom/android/server/wifi/ml_connected_scorer/DecisionTreeClassifier;

    invoke-direct {v1, p2}, Lcom/android/server/wifi/ml_connected_scorer/DecisionTreeClassifier;-><init>(Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_2b
    return-void
.end method

.method private predictProbability([D)D
    .registers 7

    .line 52
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;->mTrees:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/ml_connected_scorer/DecisionTreeClassifier;

    .line 53
    invoke-virtual {v3, p1}, Lcom/android/server/wifi/ml_connected_scorer/DecisionTreeClassifier;->predictProbability([D)D

    move-result-wide v3

    add-double/2addr v1, v3

    goto :goto_8

    .line 55
    :cond_1a
    iget-object p0, p0, Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;->mTrees:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    int-to-double p0, p0

    div-double/2addr v1, p0

    return-wide v1
.end method


# virtual methods
.method public calculateScore(Ljava/util/Deque;)D
    .registers 4

    .line 46
    invoke-static {p1}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->extractFeatures(Ljava/util/Deque;)[D

    move-result-object p1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 47
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;->predictProbability([D)D

    move-result-wide p0

    sub-double/2addr v0, p0

    const-wide/high16 p0, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, p0

    return-wide v0
.end method
