.class public final Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "MlModelParams.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

.field public static final NODES_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;


# instance fields
.field private nodes_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1322
    new-instance v0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    invoke-direct {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;-><init>()V

    .line 1325
    sput-object v0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    .line 1326
    const-class v1, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 56
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 57
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->nodes_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1273
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_50

    .line 1315
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 1308
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1293
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 1295
    const-class p1, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    monitor-enter p1

    .line 1296
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 1298
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 1301
    sput-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 1303
    :cond_2a
    :goto_2a
    monitor-exit p1

    return-object p0

    :goto_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_28

    throw p0

    :cond_2e
    return-object p0

    .line 1290
    :pswitch_2f
    sget-object p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    return-object p0

    .line 1281
    :pswitch_32
    const-string p0, "nodes_"

    const-class p1, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 1285
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 1287
    sget-object p2, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->DEFAULT_INSTANCE:Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1278
    :pswitch_43
    new-instance p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Builder;-><init>(Lcom/android/server/wifi/ml_connected_scorer/MlModelParams-IA;)V

    return-object p0

    .line 1275
    :pswitch_49
    new-instance p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;

    invoke-direct {p0}, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;-><init>()V

    return-object p0

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_49
        :pswitch_43
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getNodes(I)Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;
    .registers 2

    .line 918
    iget-object p0, p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel;->nodes_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/ml_connected_scorer/MlModelParams$DecisionTreeModel$Node;

    return-object p0
.end method
