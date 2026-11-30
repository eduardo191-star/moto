.class public final enum Lperfetto/protos/AndroidLogConstants$AndroidLogId;
.super Ljava/lang/Enum;
.source "AndroidLogConstants.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/AndroidLogConstants$AndroidLogId;

.field public static final enum LID_CRASH:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

.field public static final enum LID_DEFAULT:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

.field public static final enum LID_EVENTS:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

.field public static final enum LID_KERNEL:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

.field public static final enum LID_RADIO:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

.field public static final enum LID_SECURITY:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

.field public static final enum LID_STATS:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

.field public static final enum LID_SYSTEM:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/AndroidLogConstants$AndroidLogId;
    .registers 8

    .line 18
    sget-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_DEFAULT:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    sget-object v1, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_RADIO:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    sget-object v2, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_EVENTS:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    sget-object v3, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_SYSTEM:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    sget-object v4, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_CRASH:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    sget-object v5, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_STATS:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    sget-object v6, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_SECURITY:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    sget-object v7, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_KERNEL:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    filled-new-array/range {v0 .. v7}, [Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 27
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    const-string v1, "LID_DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_DEFAULT:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    .line 31
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    const-string v1, "LID_RADIO"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_RADIO:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    .line 35
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    const-string v1, "LID_EVENTS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_EVENTS:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    .line 39
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    const-string v1, "LID_SYSTEM"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_SYSTEM:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    .line 43
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    const-string v1, "LID_CRASH"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_CRASH:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    .line 47
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    const-string v1, "LID_STATS"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_STATS:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    .line 51
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    const-string v1, "LID_SECURITY"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_SECURITY:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    .line 55
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    const-string v1, "LID_KERNEL"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_KERNEL:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    .line 18
    invoke-static {}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->$values()[Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    move-result-object v0

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->$VALUES:[Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    .line 130
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId$1;

    invoke-direct {v0}, Lperfetto/protos/AndroidLogConstants$AndroidLogId$1;-><init>()V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 154
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 155
    iput p3, p0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/AndroidLogConstants$AndroidLogId;
    .registers 1

    packed-switch p0, :pswitch_data_1e

    const/4 p0, 0x0

    return-object p0

    .line 120
    :pswitch_5
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_KERNEL:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    return-object p0

    .line 119
    :pswitch_8
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_SECURITY:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    return-object p0

    .line 118
    :pswitch_b
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_STATS:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    return-object p0

    .line 117
    :pswitch_e
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_CRASH:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    return-object p0

    .line 116
    :pswitch_11
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_SYSTEM:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    return-object p0

    .line 115
    :pswitch_14
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_EVENTS:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    return-object p0

    .line 114
    :pswitch_17
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_RADIO:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    return-object p0

    .line 113
    :pswitch_1a
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->LID_DEFAULT:Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    return-object p0

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_1a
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

    .line 140
    sget-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId$AndroidLogIdVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/AndroidLogConstants$AndroidLogId;
    .registers 2

    .line 18
    const-class v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/AndroidLogConstants$AndroidLogId;
    .registers 1

    .line 18
    sget-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->$VALUES:[Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    invoke-virtual {v0}, [Lperfetto/protos/AndroidLogConstants$AndroidLogId;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    return-object v0
.end method
