.class public final enum Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;
.super Ljava/lang/Enum;
.source "ChromeConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

.field public static final enum BACKGROUND:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

.field public static final enum UNKNOWN:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

.field public static final enum USER_INITIATED:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;
    .registers 3

    .line 145
    sget-object v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->UNKNOWN:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    sget-object v1, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->BACKGROUND:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    sget-object v2, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->USER_INITIATED:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    filled-new-array {v0, v1, v2}, [Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 150
    new-instance v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->UNKNOWN:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    .line 154
    new-instance v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    const-string v1, "BACKGROUND"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->BACKGROUND:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    .line 158
    new-instance v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    const-string v1, "USER_INITIATED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->USER_INITIATED:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    .line 145
    invoke-static {}, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->$values()[Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    move-result-object v0

    sput-object v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->$VALUES:[Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    .line 204
    new-instance v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority$1;

    invoke-direct {v0}, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority$1;-><init>()V

    sput-object v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 228
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 229
    iput p3, p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 194
    :cond_a
    sget-object p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->USER_INITIATED:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    return-object p0

    .line 193
    :cond_d
    sget-object p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->BACKGROUND:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    return-object p0

    .line 192
    :cond_10
    sget-object p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->UNKNOWN:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 214
    sget-object v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority$ClientPriorityVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;
    .registers 2

    .line 145
    const-class v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;
    .registers 1

    .line 145
    sget-object v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->$VALUES:[Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    invoke-virtual {v0}, [Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;

    return-object v0
.end method
