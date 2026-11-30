.class public Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;
.super Ljava/lang/Object;
.source "RandomForestModule.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static loadModel(Landroid/net/wifi/WifiContext;I)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;
    .registers 2

    .line 47
    invoke-static {p0, p1}, Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;->parsePrebuiltModel(Landroid/net/wifi/WifiContext;I)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    move-result-object p0

    if-eqz p0, :cond_14

    .line 49
    invoke-virtual {p0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->getFeatureNormMeansList()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->setNormMeans(Ljava/util/List;)V

    .line 50
    invoke-virtual {p0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->getFeatureNormStdsList()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->setNormStds(Ljava/util/List;)V

    :cond_14
    return-object p0
.end method

.method private static parsePrebuiltModel(Landroid/net/wifi/WifiContext;I)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;
    .registers 2

    .line 38
    :try_start_0
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_1e

    .line 39
    :try_start_8
    invoke-static {p0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->parseFrom(Ljava/io/InputStream;)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_12

    if-eqz p0, :cond_11

    .line 40
    :try_start_e
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_11} :catch_1e

    :cond_11
    return-object p1

    :catchall_12
    move-exception p1

    if-eqz p0, :cond_1d

    .line 38
    :try_start_15
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    goto :goto_1d

    :catchall_19
    move-exception p0

    :try_start_1a
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d
    :goto_1d
    throw p1
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1e} :catch_1e

    .line 41
    :catch_1e
    const-string p0, "RandomForestModule"

    const-string p1, "Could not load prebuilt model resource"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method getRandomForestParams(Landroid/net/wifi/WifiContext;)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;
    .registers 2

    const/high16 p0, 0x7f070000

    .line 33
    invoke-static {p1, p0}, Lcom/android/server/wifi/ml_connected_scorer/RandomForestModule;->loadModel(Landroid/net/wifi/WifiContext;I)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    move-result-object p0

    return-object p0
.end method
