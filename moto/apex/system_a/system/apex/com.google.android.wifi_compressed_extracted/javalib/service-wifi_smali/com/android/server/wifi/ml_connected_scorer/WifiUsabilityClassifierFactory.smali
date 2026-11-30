.class public Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;
.super Ljava/lang/Object;
.source "WifiUsabilityClassifierFactory.java"


# instance fields
.field mRandomForestClassifier:Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;

.field mRandomForestModule:Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;

.field mWifiContext:Landroid/net/wifi/WifiContext;


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;)V
    .registers 3

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;->mWifiContext:Landroid/net/wifi/WifiContext;

    .line 34
    iput-object p2, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;->mRandomForestModule:Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;

    return-void
.end method


# virtual methods
.method public getClassifier(I)Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifier;
    .registers 4

    const/4 v0, 0x7

    if-eq p1, v0, :cond_18

    .line 56
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Failed to find model id: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MlConnectedScorer"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 45
    :cond_18
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;->mRandomForestClassifier:Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;

    if-nez p1, :cond_2d

    .line 46
    iget-object p1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;->mRandomForestModule:Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;

    iget-object v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;->mWifiContext:Landroid/net/wifi/WifiContext;

    .line 47
    invoke-virtual {p1, v1}, Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;->getRandomForestParams(Landroid/net/wifi/WifiContext;)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    move-result-object p1

    if-eqz p1, :cond_2d

    .line 49
    new-instance v1, Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;

    invoke-direct {v1, p1, v0}, Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;-><init>(Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;I)V

    iput-object v1, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;->mRandomForestClassifier:Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;

    .line 53
    :cond_2d
    iget-object p0, p0, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityClassifierFactory;->mRandomForestClassifier:Lcom/android/server/wifi/ml_connected_scorer/RandomForestClassifier;

    return-object p0
.end method
