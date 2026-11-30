.class public final enum Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;
.super Ljava/lang/Enum;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

.field public static final enum COMPRESSION_TYPE_DEFLATE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

.field public static final enum COMPRESSION_TYPE_UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;
    .registers 2

    .line 912
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->COMPRESSION_TYPE_UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    sget-object v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->COMPRESSION_TYPE_DEFLATE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    filled-new-array {v0, v1}, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 917
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    const-string v1, "COMPRESSION_TYPE_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->COMPRESSION_TYPE_UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    .line 921
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    const-string v1, "COMPRESSION_TYPE_DEFLATE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->COMPRESSION_TYPE_DEFLATE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    .line 912
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->$values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    move-result-object v0

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->$VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    .line 962
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType$1;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType$1;-><init>()V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 986
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 987
    iput p3, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;
    .registers 2

    if-eqz p0, :cond_a

    const/4 v0, 0x1

    if-eq p0, v0, :cond_7

    const/4 p0, 0x0

    return-object p0

    .line 952
    :cond_7
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->COMPRESSION_TYPE_DEFLATE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    return-object p0

    .line 951
    :cond_a
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->COMPRESSION_TYPE_UNSPECIFIED:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 972
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType$CompressionTypeVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;
    .registers 2

    .line 912
    const-class v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;
    .registers 1

    .line 912
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->$VALUES:[Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    invoke-virtual {v0}, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    return-object v0
.end method
