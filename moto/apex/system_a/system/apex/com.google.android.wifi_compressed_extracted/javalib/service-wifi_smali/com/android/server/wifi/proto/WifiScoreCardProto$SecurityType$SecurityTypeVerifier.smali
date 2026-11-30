.class final Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType$SecurityTypeVerifier;
.super Ljava/lang/Object;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/Internal$EnumVerifier;


# static fields
.field static final INSTANCE:Lcom/android/wifi/x/com/google/protobuf/Internal$EnumVerifier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 180
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType$SecurityTypeVerifier;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType$SecurityTypeVerifier;-><init>()V

    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType$SecurityTypeVerifier;->INSTANCE:Lcom/android/wifi/x/com/google/protobuf/Internal$EnumVerifier;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isInRange(I)Z
    .registers 2

    .line 183
    invoke-static {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->forNumber(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
