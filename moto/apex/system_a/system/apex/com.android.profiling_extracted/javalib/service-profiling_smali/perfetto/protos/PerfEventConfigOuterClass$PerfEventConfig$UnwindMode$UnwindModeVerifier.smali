.class final Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode$UnwindModeVerifier;
.super Ljava/lang/Object;
.source "PerfEventConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumVerifier;


# static fields
.field static final INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 537
    new-instance v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode$UnwindModeVerifier;

    invoke-direct {v0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode$UnwindModeVerifier;-><init>()V

    sput-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode$UnwindModeVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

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

    .line 540
    invoke-static {p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->forNumber(I)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method
