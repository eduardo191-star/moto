.class Lcom/android/server/wifi/ml_connected_scorer/DecisionTreeClassifier;
.super Ljava/lang/Object;
.source "DecisionTreeClassifier.java"


# instance fields
.field private final mParams:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;)V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/DecisionTreeClassifier;->mParams:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    return-void
.end method


# virtual methods
.method public predictProbability([D)D
    .registers 7

    .line 34
    iget-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/DecisionTreeClassifier;->mParams:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->getNodes(I)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    move-result-object v0

    .line 36
    :goto_7
    invoke-virtual {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->getLeftChild()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_13

    .line 37
    invoke-virtual {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->getPositiveProbability()D

    move-result-wide p0

    return-wide p0

    .line 39
    :cond_13
    invoke-virtual {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->getSplitFeature()I

    move-result v1

    aget-wide v1, p1, v1

    invoke-virtual {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->getSplitThreshold()D

    move-result-wide v3

    cmpg-double v1, v1, v3

    .line 42
    iget-object v2, p0, Lcom/android/server/wifi/ml_connected_scorer/DecisionTreeClassifier;->mParams:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    if-gtz v1, :cond_2c

    .line 40
    invoke-virtual {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->getLeftChild()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->getNodes(I)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    move-result-object v0

    goto :goto_7

    .line 42
    :cond_2c
    invoke-virtual {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->getRightChild()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->getNodes(I)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    move-result-object v0

    goto :goto_7
.end method
