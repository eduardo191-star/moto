.class public final enum Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;
.super Ljava/lang/Enum;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum CONNECTION_ATTEMPT:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum CONNECTION_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum DISCONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum FIRST_POLL_AFTER_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum IP_CONFIGURATION_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum IP_REACHABILITY_LOST:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum LAST_POLL_BEFORE_ROAM:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum LAST_POLL_BEFORE_SWITCH:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum ROAM_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum ROAM_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum SCAN_BEFORE_FAILED_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum SCAN_BEFORE_SUCCESSFUL_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum SIGNAL_POLL:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum VALIDATION_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum VALIDATION_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public static final enum WIFI_DISABLED:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field private static final internalValueMap:Lcom/android/wifi/x/com/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;
    .registers 17

    .line 203
    sget-object v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SIGNAL_POLL:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SCAN_BEFORE_SUCCESSFUL_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v3, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->FIRST_POLL_AFTER_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v4, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->IP_CONFIGURATION_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v5, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SCAN_BEFORE_FAILED_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v6, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->CONNECTION_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v7, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->IP_REACHABILITY_LOST:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v8, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->LAST_POLL_BEFORE_ROAM:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v9, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->ROAM_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v10, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->WIFI_DISABLED:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v11, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->ROAM_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v12, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->LAST_POLL_BEFORE_SWITCH:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v13, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->VALIDATION_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v14, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->DISCONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v15, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->CONNECTION_ATTEMPT:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    sget-object v16, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->VALIDATION_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    filled-new-array/range {v1 .. v16}, [Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 208
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "SIGNAL_POLL"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SIGNAL_POLL:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 212
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "SCAN_BEFORE_SUCCESSFUL_CONNECTION"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SCAN_BEFORE_SUCCESSFUL_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 216
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "FIRST_POLL_AFTER_CONNECTION"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->FIRST_POLL_AFTER_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 220
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "IP_CONFIGURATION_SUCCESS"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->IP_CONFIGURATION_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 224
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "SCAN_BEFORE_FAILED_CONNECTION"

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SCAN_BEFORE_FAILED_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 228
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "CONNECTION_FAILURE"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->CONNECTION_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 232
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "IP_REACHABILITY_LOST"

    const/4 v3, 0x7

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->IP_REACHABILITY_LOST:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 236
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "LAST_POLL_BEFORE_ROAM"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->LAST_POLL_BEFORE_ROAM:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 240
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "ROAM_SUCCESS"

    const/16 v3, 0x9

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->ROAM_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 244
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "WIFI_DISABLED"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->WIFI_DISABLED:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 248
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "ROAM_FAILURE"

    const/16 v3, 0xb

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->ROAM_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 252
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "LAST_POLL_BEFORE_SWITCH"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->LAST_POLL_BEFORE_SWITCH:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 256
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "VALIDATION_SUCCESS"

    const/16 v3, 0xd

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->VALIDATION_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 260
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "DISCONNECTION"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->DISCONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 264
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "CONNECTION_ATTEMPT"

    const/16 v3, 0xf

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->CONNECTION_ATTEMPT:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 268
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const-string v1, "VALIDATION_FAILURE"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->VALIDATION_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 203
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->$values()[Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->$VALUES:[Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 379
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event$1;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event$1;-><init>()V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->internalValueMap:Lcom/android/wifi/x/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 404
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 405
    iput p3, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->value:I

    return-void
.end method

.method public static forNumber(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;
    .registers 1

    packed-switch p0, :pswitch_data_36

    const/4 p0, 0x0

    return-object p0

    .line 369
    :pswitch_5
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->VALIDATION_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 368
    :pswitch_8
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->CONNECTION_ATTEMPT:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 367
    :pswitch_b
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->DISCONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 366
    :pswitch_e
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->VALIDATION_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 365
    :pswitch_11
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->LAST_POLL_BEFORE_SWITCH:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 364
    :pswitch_14
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->ROAM_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 363
    :pswitch_17
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->WIFI_DISABLED:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 362
    :pswitch_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->ROAM_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 361
    :pswitch_1d
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->LAST_POLL_BEFORE_ROAM:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 360
    :pswitch_20
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->IP_REACHABILITY_LOST:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 359
    :pswitch_23
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->CONNECTION_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 358
    :pswitch_26
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SCAN_BEFORE_FAILED_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 357
    :pswitch_29
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->IP_CONFIGURATION_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 356
    :pswitch_2c
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->FIRST_POLL_AFTER_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 355
    :pswitch_2f
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SCAN_BEFORE_SUCCESSFUL_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    .line 354
    :pswitch_32
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SIGNAL_POLL:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0

    nop

    :pswitch_data_36
    .packed-switch 0x1
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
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

.method public static internalGetVerifier()Lcom/android/wifi/x/com/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 389
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event$EventVerifier;->INSTANCE:Lcom/android/wifi/x/com/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;
    .registers 2

    .line 203
    const-class v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;
    .registers 1

    .line 203
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->$VALUES:[Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-virtual {v0}, [Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 339
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->value:I

    return p0
.end method
