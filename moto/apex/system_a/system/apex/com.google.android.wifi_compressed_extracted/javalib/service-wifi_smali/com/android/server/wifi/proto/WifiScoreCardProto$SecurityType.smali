.class public final enum Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;
.super Ljava/lang/Enum;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

.field public static final enum EAP:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

.field public static final enum EAP_SUITE_B:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

.field public static final enum OPEN:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

.field public static final enum OWE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

.field public static final enum PSK:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

.field public static final enum SAE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

.field public static final enum WEP:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

.field private static final internalValueMap:Lcom/android/wifi/x/com/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;
    .registers 7

    .line 21
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->OPEN:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    sget-object v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->WEP:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    sget-object v2, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->PSK:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    sget-object v3, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->EAP:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    sget-object v4, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->SAE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    sget-object v5, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->EAP_SUITE_B:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    sget-object v6, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->OWE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    filled-new-array/range {v0 .. v6}, [Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 30
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    const-string v1, "OPEN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->OPEN:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    .line 38
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    const-string v1, "WEP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->WEP:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    .line 46
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    const-string v1, "PSK"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->PSK:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    .line 54
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    const-string v1, "EAP"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->EAP:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    .line 62
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    const-string v1, "SAE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->SAE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    .line 66
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    const-string v1, "EAP_SUITE_B"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->EAP_SUITE_B:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    .line 74
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    const-string v1, "OWE"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->OWE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    .line 21
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->$values()[Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->$VALUES:[Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    .line 164
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType$1;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType$1;-><init>()V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->internalValueMap:Lcom/android/wifi/x/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 189
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 190
    iput p3, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->value:I

    return-void
.end method

.method public static forNumber(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;
    .registers 1

    packed-switch p0, :pswitch_data_1a

    const/4 p0, 0x0

    return-object p0

    .line 154
    :pswitch_5
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->OWE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    return-object p0

    .line 153
    :pswitch_8
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->EAP_SUITE_B:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    return-object p0

    .line 152
    :pswitch_b
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->SAE:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    return-object p0

    .line 151
    :pswitch_e
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->EAP:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    return-object p0

    .line 150
    :pswitch_11
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->PSK:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    return-object p0

    .line 149
    :pswitch_14
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->WEP:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    return-object p0

    .line 148
    :pswitch_17
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->OPEN:Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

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

.method public static internalGetVerifier()Lcom/android/wifi/x/com/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 174
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType$SecurityTypeVerifier;->INSTANCE:Lcom/android/wifi/x/com/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;
    .registers 2

    .line 21
    const-class v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;
    .registers 1

    .line 21
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->$VALUES:[Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    invoke-virtual {v0}, [Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 133
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->value:I

    return p0
.end method
