.class public final Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "MlModelParams.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

.field public static final LEFT_CHILD_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final POSITIVE_PROBABILITY_FIELD_NUMBER:I = 0x3

.field public static final RIGHT_CHILD_FIELD_NUMBER:I = 0x2

.field public static final SPLIT_FEATURE_FIELD_NUMBER:I = 0x4

.field public static final SPLIT_THRESHOLD_FIELD_NUMBER:I = 0x5


# instance fields
.field private bitField0_:I

.field private leftChild_:I

.field private positiveProbability_:D

.field private rightChild_:I

.field private splitFeature_:I

.field private splitThreshold_:D


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 855
    new-instance v0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    invoke-direct {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;-><init>()V

    .line 858
    sput-object v0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    .line 859
    const-class v1, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 801
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 848
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 841
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 826
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 828
    const-class p1, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    monitor-enter p1

    .line 829
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 831
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 834
    sput-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 836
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

    .line 823
    :pswitch_30
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    return-object p0

    .line 809
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "leftChild_"

    const-string v2, "rightChild_"

    const-string v3, "positiveProbability_"

    const-string v4, "splitFeature_"

    const-string v5, "splitThreshold_"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 817
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u1000\u0002\u0004\u1004\u0003\u0005\u1000\u0004"

    .line 820
    sget-object p2, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 806
    :pswitch_4c
    new-instance p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node$Builder;-><init>(Lcom/android/server/wifi/ml_connected_scorer/MlModelParams-IA;)V

    return-object p0

    .line 803
    :pswitch_52
    new-instance p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    invoke-direct {p0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;-><init>()V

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

.method public getLeftChild()I
    .registers 1

    .line 199
    iget p0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->leftChild_:I

    return p0
.end method

.method public getPositiveProbability()D
    .registers 3

    .line 299
    iget-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->positiveProbability_:D

    return-wide v0
.end method

.method public getRightChild()I
    .registers 1

    .line 249
    iget p0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->rightChild_:I

    return p0
.end method

.method public getSplitFeature()I
    .registers 1

    .line 349
    iget p0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->splitFeature_:I

    return p0
.end method

.method public getSplitThreshold()D
    .registers 3

    .line 401
    iget-wide v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;->splitThreshold_:D

    return-wide v0
.end method
