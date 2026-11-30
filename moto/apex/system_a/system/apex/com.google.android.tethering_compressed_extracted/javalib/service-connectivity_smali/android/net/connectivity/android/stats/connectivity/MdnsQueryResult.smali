.class public final enum Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;
.super Ljava/lang/Enum;
.source "MdnsQueryResult.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult$MdnsQueryResultVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;",
        ">;",
        "Landroid/net/connectivity/com/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_DISCOVERY_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_DISCOVERY_STARTED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_DISCOVERY_STOP:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_INFO_CALLBACK_REGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_INFO_CALLBACK_REGISTRATION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_INFO_CALLBACK_UNREGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_REGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_REGISTRATION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_RESOLUTION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_RESOLUTION_STOP:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_RESOLVED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_SERVICE_UNREGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field public static final enum MQR_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

.field private static final internalValueMap:Landroid/net/connectivity/com/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;
    .registers 13

    .line 11
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v1, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_REGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v2, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_UNREGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v3, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_REGISTRATION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v4, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_STARTED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v5, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v6, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_STOP:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v7, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLVED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v8, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLUTION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v9, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLUTION_STOP:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v10, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_REGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v11, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_REGISTRATION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    sget-object v12, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_UNREGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    filled-new-array/range {v0 .. v12}, [Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 17
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 21
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_REGISTERED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_REGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 25
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_UNREGISTERED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_UNREGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 29
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_REGISTRATION_FAILED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_REGISTRATION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 33
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_DISCOVERY_STARTED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_STARTED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 37
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_DISCOVERY_FAILED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 41
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_DISCOVERY_STOP"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_STOP:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 45
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_RESOLVED"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLVED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 49
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_RESOLUTION_FAILED"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLUTION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 53
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_RESOLUTION_STOP"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLUTION_STOP:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 57
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_INFO_CALLBACK_REGISTERED"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_REGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 61
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_INFO_CALLBACK_REGISTRATION_FAILED"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_REGISTRATION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 65
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    const-string v1, "MQR_SERVICE_INFO_CALLBACK_UNREGISTERED"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_UNREGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 11
    invoke-static {}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->$values()[Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->$VALUES:[Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    .line 161
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->internalValueMap:Landroid/net/connectivity/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 186
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 187
    iput p3, p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->value:I

    return-void
.end method

.method public static forNumber(I)Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;
    .registers 1

    packed-switch p0, :pswitch_data_2c

    const/4 p0, 0x0

    return-object p0

    .line 151
    :pswitch_5
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_UNREGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 150
    :pswitch_8
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_REGISTRATION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 149
    :pswitch_b
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_INFO_CALLBACK_REGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 148
    :pswitch_e
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLUTION_STOP:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 147
    :pswitch_11
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLUTION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 146
    :pswitch_14
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_RESOLVED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 145
    :pswitch_17
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_STOP:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 144
    :pswitch_1a
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 143
    :pswitch_1d
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_DISCOVERY_STARTED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 142
    :pswitch_20
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_REGISTRATION_FAILED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 141
    :pswitch_23
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_UNREGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 140
    :pswitch_26
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_SERVICE_REGISTERED:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    .line 139
    :pswitch_29
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->MQR_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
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

.method public static internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 171
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult$MdnsQueryResultVerifier;->INSTANCE:Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;
    .registers 2

    .line 11
    const-class v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;
    .registers 1

    .line 11
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->$VALUES:[Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    invoke-virtual {v0}, [Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 124
    iget p0, p0, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->value:I

    return p0
.end method
