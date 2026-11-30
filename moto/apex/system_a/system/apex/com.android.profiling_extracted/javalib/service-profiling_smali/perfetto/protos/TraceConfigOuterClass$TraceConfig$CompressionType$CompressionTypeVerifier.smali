.class final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType$CompressionTypeVerifier;
.super Ljava/lang/Object;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumVerifier;


# static fields
.field static final INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 977
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType$CompressionTypeVerifier;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType$CompressionTypeVerifier;-><init>()V

    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType$CompressionTypeVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isInRange(I)Z
    .registers 2

    .line 980
    invoke-static {p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->forNumber(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method
