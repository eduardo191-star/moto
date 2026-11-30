.class public final enum Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;
.super Ljava/lang/Enum;
.source "AndroidLogConstants.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

.field public static final enum PRIO_DEBUG:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

.field public static final enum PRIO_ERROR:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

.field public static final enum PRIO_FATAL:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

.field public static final enum PRIO_INFO:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

.field public static final enum PRIO_UNSPECIFIED:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

.field public static final enum PRIO_UNUSED:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

.field public static final enum PRIO_VERBOSE:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

.field public static final enum PRIO_WARN:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;
    .registers 8

    .line 164
    sget-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_UNSPECIFIED:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    sget-object v1, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_UNUSED:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    sget-object v2, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_VERBOSE:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    sget-object v3, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_DEBUG:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    sget-object v4, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_INFO:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    sget-object v5, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_WARN:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    sget-object v6, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_ERROR:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    sget-object v7, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_FATAL:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    filled-new-array/range {v0 .. v7}, [Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 169
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    const-string v1, "PRIO_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_UNSPECIFIED:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    .line 177
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    const-string v1, "PRIO_UNUSED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_UNUSED:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    .line 181
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    const-string v1, "PRIO_VERBOSE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_VERBOSE:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    .line 185
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    const-string v1, "PRIO_DEBUG"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_DEBUG:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    .line 189
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    const-string v1, "PRIO_INFO"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_INFO:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    .line 193
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    const-string v1, "PRIO_WARN"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_WARN:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    .line 197
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    const-string v1, "PRIO_ERROR"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_ERROR:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    .line 201
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    const-string v1, "PRIO_FATAL"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_FATAL:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    .line 164
    invoke-static {}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->$values()[Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    move-result-object v0

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->$VALUES:[Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    .line 276
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority$1;

    invoke-direct {v0}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority$1;-><init>()V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 300
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 301
    iput p3, p0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;
    .registers 1

    packed-switch p0, :pswitch_data_1e

    const/4 p0, 0x0

    return-object p0

    .line 266
    :pswitch_5
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_FATAL:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    return-object p0

    .line 265
    :pswitch_8
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_ERROR:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    return-object p0

    .line 264
    :pswitch_b
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_WARN:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    return-object p0

    .line 263
    :pswitch_e
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_INFO:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    return-object p0

    .line 262
    :pswitch_11
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_DEBUG:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    return-object p0

    .line 261
    :pswitch_14
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_VERBOSE:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    return-object p0

    .line 260
    :pswitch_17
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_UNUSED:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    return-object p0

    .line 259
    :pswitch_1a
    sget-object p0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->PRIO_UNSPECIFIED:Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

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

    .line 286
    sget-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority$AndroidLogPriorityVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;
    .registers 2

    .line 164
    const-class v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;
    .registers 1

    .line 164
    sget-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->$VALUES:[Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    invoke-virtual {v0}, [Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;

    return-object v0
.end method
