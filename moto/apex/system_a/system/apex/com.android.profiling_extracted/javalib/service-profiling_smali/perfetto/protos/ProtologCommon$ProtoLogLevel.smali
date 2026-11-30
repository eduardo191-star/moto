.class public final enum Lperfetto/protos/ProtologCommon$ProtoLogLevel;
.super Ljava/lang/Enum;
.source "ProtologCommon.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/ProtologCommon$ProtoLogLevel;

.field public static final enum PROTOLOG_LEVEL_DEBUG:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

.field public static final enum PROTOLOG_LEVEL_ERROR:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

.field public static final enum PROTOLOG_LEVEL_INFO:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

.field public static final enum PROTOLOG_LEVEL_UNDEFINED:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

.field public static final enum PROTOLOG_LEVEL_VERBOSE:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

.field public static final enum PROTOLOG_LEVEL_WARN:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

.field public static final enum PROTOLOG_LEVEL_WTF:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/ProtologCommon$ProtoLogLevel;
    .registers 7

    .line 14
    sget-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_UNDEFINED:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    sget-object v1, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_DEBUG:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    sget-object v2, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_VERBOSE:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    sget-object v3, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_INFO:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    sget-object v4, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_WARN:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    sget-object v5, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_ERROR:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    sget-object v6, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_WTF:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    filled-new-array/range {v0 .. v6}, [Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 19
    new-instance v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    const-string v1, "PROTOLOG_LEVEL_UNDEFINED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProtologCommon$ProtoLogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_UNDEFINED:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    .line 23
    new-instance v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    const-string v1, "PROTOLOG_LEVEL_DEBUG"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProtologCommon$ProtoLogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_DEBUG:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    .line 27
    new-instance v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    const-string v1, "PROTOLOG_LEVEL_VERBOSE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProtologCommon$ProtoLogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_VERBOSE:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    .line 31
    new-instance v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    const-string v1, "PROTOLOG_LEVEL_INFO"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProtologCommon$ProtoLogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_INFO:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    .line 35
    new-instance v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    const-string v1, "PROTOLOG_LEVEL_WARN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProtologCommon$ProtoLogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_WARN:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    .line 39
    new-instance v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    const-string v1, "PROTOLOG_LEVEL_ERROR"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProtologCommon$ProtoLogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_ERROR:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    .line 43
    new-instance v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    const-string v1, "PROTOLOG_LEVEL_WTF"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProtologCommon$ProtoLogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_WTF:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    .line 14
    invoke-static {}, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->$values()[Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    move-result-object v0

    sput-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->$VALUES:[Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    .line 109
    new-instance v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel$1;

    invoke-direct {v0}, Lperfetto/protos/ProtologCommon$ProtoLogLevel$1;-><init>()V

    sput-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 133
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 134
    iput p3, p0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/ProtologCommon$ProtoLogLevel;
    .registers 1

    packed-switch p0, :pswitch_data_1a

    const/4 p0, 0x0

    return-object p0

    .line 99
    :pswitch_5
    sget-object p0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_WTF:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    return-object p0

    .line 98
    :pswitch_8
    sget-object p0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_ERROR:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    return-object p0

    .line 97
    :pswitch_b
    sget-object p0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_WARN:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    return-object p0

    .line 96
    :pswitch_e
    sget-object p0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_INFO:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    return-object p0

    .line 95
    :pswitch_11
    sget-object p0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_VERBOSE:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    return-object p0

    .line 94
    :pswitch_14
    sget-object p0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_DEBUG:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    return-object p0

    .line 93
    :pswitch_17
    sget-object p0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->PROTOLOG_LEVEL_UNDEFINED:Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    return-object p0

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 119
    sget-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel$ProtoLogLevelVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/ProtologCommon$ProtoLogLevel;
    .registers 2

    .line 14
    const-class v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/ProtologCommon$ProtoLogLevel;
    .registers 1

    .line 14
    sget-object v0, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->$VALUES:[Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    invoke-virtual {v0}, [Lperfetto/protos/ProtologCommon$ProtoLogLevel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/ProtologCommon$ProtoLogLevel;

    return-object v0
.end method
