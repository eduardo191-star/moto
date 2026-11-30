.class public final Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "MlModelParams.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final DECISION_TREES_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

.field public static final FEATURE_NORM_MEANS_FIELD_NUMBER:I = 0x3

.field public static final FEATURE_NORM_STDS_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final WIFI_SCORER_MODEL_VERSION_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private decisionTrees_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

.field private featureNormMeans_:Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;

.field private featureNormStds_:Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;

.field private wifiScorerModelVersion_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2411
    new-instance v0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    invoke-direct {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;-><init>()V

    .line 2414
    sput-object v0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    .line 2415
    const-class v1, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1460
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 1461
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->decisionTrees_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    .line 1462
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->emptyDoubleList()Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->featureNormMeans_:Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;

    .line 1463
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->emptyDoubleList()Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->featureNormStds_:Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;

    return-void
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;
    .registers 2

    .line 1893
    sget-object v0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    invoke-static {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    return-object p0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 2357
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 2404
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 2397
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 2382
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 2384
    const-class p1, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    monitor-enter p1

    .line 2385
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 2387
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 2390
    sput-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 2392
    :cond_2b
    :goto_2b
    monitor-exit p1

    return-object p0

    :goto_2d
    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_28

    throw p0

    :cond_2f
    return-object p0

    .line 2379
    :pswitch_30
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    return-object p0

    .line 2365
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "decisionTrees_"

    const-class v2, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    const-string v3, "wifiScorerModelVersion_"

    const-string v4, "featureNormMeans_"

    const-string v5, "featureNormStds_"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 2373
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0003\u0000\u0001\u001b\u0002\u1004\u0000\u0003\u0012\u0004\u0012"

    .line 2376
    sget-object p2, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2362
    :pswitch_4c
    new-instance p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel$Builder;-><init>(Lcom/android/server/wifi/ml_connected_scorer/MlModelParams-IA;)V

    return-object p0

    .line 2359
    :pswitch_52
    new-instance p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;

    invoke-direct {p0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;-><init>()V

    return-object p0

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_52
        :pswitch_4c
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getDecisionTreesList()Ljava/util/List;
    .registers 1

    .line 1477
    iget-object p0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->decisionTrees_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getFeatureNormMeansList()Ljava/util/List;
    .registers 1

    .line 1670
    iget-object p0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->featureNormMeans_:Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;

    return-object p0
.end method

.method public getFeatureNormStdsList()Ljava/util/List;
    .registers 1

    .line 1768
    iget-object p0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$RandomForestModel;->featureNormStds_:Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;

    return-object p0
.end method
