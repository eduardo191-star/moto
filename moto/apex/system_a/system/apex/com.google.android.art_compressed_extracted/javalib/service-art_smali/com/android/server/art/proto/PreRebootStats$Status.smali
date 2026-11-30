.class public final enum Lcom/android/server/art/proto/PreRebootStats$Status;
.super Ljava/lang/Enum;
.source "PreRebootStats.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/PreRebootStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/art/proto/PreRebootStats$Status;",
        ">;",
        "Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/art/proto/PreRebootStats$Status;

.field public static final enum STATUS_ABORTED_SYSTEM_REQUIREMENTS:Lcom/android/server/art/proto/PreRebootStats$Status;

.field public static final enum STATUS_CANCELLED:Lcom/android/server/art/proto/PreRebootStats$Status;

.field public static final enum STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

.field public static final enum STATUS_FINISHED:Lcom/android/server/art/proto/PreRebootStats$Status;

.field public static final enum STATUS_NOT_SCHEDULED_DISABLED:Lcom/android/server/art/proto/PreRebootStats$Status;

.field public static final enum STATUS_NOT_SCHEDULED_JOB_SCHEDULER:Lcom/android/server/art/proto/PreRebootStats$Status;

.field public static final enum STATUS_SCHEDULED:Lcom/android/server/art/proto/PreRebootStats$Status;

.field public static final enum STATUS_STARTED:Lcom/android/server/art/proto/PreRebootStats$Status;

.field public static final enum STATUS_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$Status;

.field public static final enum UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$Status;

.field private static final internalValueMap:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/art/proto/PreRebootStats$Status;
    .registers 10

    .line 31
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_SCHEDULED:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object v2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_STARTED:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object v3, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object v4, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FINISHED:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object v5, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_CANCELLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object v6, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_ABORTED_SYSTEM_REQUIREMENTS:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object v7, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_DISABLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object v8, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_JOB_SCHEDULER:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object v9, Lcom/android/server/art/proto/PreRebootStats$Status;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$Status;

    filled-new-array/range {v0 .. v9}, [Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 36
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    const-string v1, "STATUS_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 40
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    const-string v1, "STATUS_SCHEDULED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_SCHEDULED:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 44
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    const-string v1, "STATUS_STARTED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_STARTED:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 48
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    const-string v1, "STATUS_FAILED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 57
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    const-string v1, "STATUS_FINISHED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FINISHED:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 61
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    const-string v1, "STATUS_CANCELLED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_CANCELLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 70
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    const-string v1, "STATUS_ABORTED_SYSTEM_REQUIREMENTS"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_ABORTED_SYSTEM_REQUIREMENTS:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 74
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    const-string v1, "STATUS_NOT_SCHEDULED_DISABLED"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_DISABLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 78
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    const-string v1, "STATUS_NOT_SCHEDULED_JOB_SCHEDULER"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_JOB_SCHEDULER:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 79
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    const/16 v1, 0x9

    const/4 v2, -0x1

    const-string v3, "UNRECOGNIZED"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/art/proto/PreRebootStats$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 31
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats$Status;->$values()[Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->$VALUES:[Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 168
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$Status$1;

    invoke-direct {v0}, Lcom/android/server/art/proto/PreRebootStats$Status$1;-><init>()V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->internalValueMap:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 192
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 193
    iput p3, p0, Lcom/android/server/art/proto/PreRebootStats$Status;->value:I

    return-void
.end method

.method public static forNumber(I)Lcom/android/server/art/proto/PreRebootStats$Status;
    .registers 1

    packed-switch p0, :pswitch_data_20

    const/4 p0, 0x0

    return-object p0

    .line 158
    :pswitch_5
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_JOB_SCHEDULER:Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0

    .line 157
    :pswitch_8
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_DISABLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0

    .line 156
    :pswitch_b
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_ABORTED_SYSTEM_REQUIREMENTS:Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0

    .line 155
    :pswitch_e
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_CANCELLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0

    .line 154
    :pswitch_11
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FINISHED:Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0

    .line 153
    :pswitch_14
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0

    .line 152
    :pswitch_17
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_STARTED:Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0

    .line 151
    :pswitch_1a
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_SCHEDULED:Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0

    .line 150
    :pswitch_1d
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1d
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

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/art/proto/PreRebootStats$Status;
    .registers 2

    .line 31
    const-class v0, Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0
.end method

.method public static values()[Lcom/android/server/art/proto/PreRebootStats$Status;
    .registers 1

    .line 31
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->$VALUES:[Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v0}, [Lcom/android/server/art/proto/PreRebootStats$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 2

    .line 131
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-eq p0, v0, :cond_7

    .line 135
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats$Status;->value:I

    return p0

    .line 132
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can\'t get the number of an unknown enum value."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
