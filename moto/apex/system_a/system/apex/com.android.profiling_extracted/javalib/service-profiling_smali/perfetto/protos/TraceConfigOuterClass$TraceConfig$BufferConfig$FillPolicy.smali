.class public final enum Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;
.super Ljava/lang/Enum;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

.field public static final enum DISCARD:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

.field public static final enum RING_BUFFER:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

.field public static final enum UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;
    .registers 3

    .line 1181
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    sget-object v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->RING_BUFFER:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    sget-object v2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->DISCARD:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    filled-new-array {v0, v1, v2}, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 1186
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    const-string v1, "UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    .line 1197
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    const-string v1, "RING_BUFFER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->RING_BUFFER:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    .line 1207
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    const-string v1, "DISCARD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->DISCARD:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    .line 1181
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->$values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    move-result-object v0

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->$VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    .line 1266
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy$1;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy$1;-><init>()V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1290
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1291
    iput p3, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 1256
    :cond_a
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->DISCARD:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    return-object p0

    .line 1255
    :cond_d
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->RING_BUFFER:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    return-object p0

    .line 1254
    :cond_10
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 1276
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy$FillPolicyVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;
    .registers 2

    .line 1181
    const-class v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;
    .registers 1

    .line 1181
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->$VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    invoke-virtual {v0}, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 1239
    iget p0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->value:I

    return p0
.end method
