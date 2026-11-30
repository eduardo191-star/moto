.class final Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup$EventGroupVerifier;
.super Ljava/lang/Object;
.source "PixelModemConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumVerifier;


# static fields
.field static final INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 197
    new-instance v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup$EventGroupVerifier;

    invoke-direct {v0}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup$EventGroupVerifier;-><init>()V

    sput-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup$EventGroupVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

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

    .line 200
    invoke-static {p1}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->forNumber(I)Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method
