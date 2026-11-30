.class final Lperfetto/protos/AndroidLogConstants$AndroidLogId$AndroidLogIdVerifier;
.super Ljava/lang/Object;
.source "AndroidLogConstants.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumVerifier;


# static fields
.field static final INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 145
    new-instance v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId$AndroidLogIdVerifier;

    invoke-direct {v0}, Lperfetto/protos/AndroidLogConstants$AndroidLogId$AndroidLogIdVerifier;-><init>()V

    sput-object v0, Lperfetto/protos/AndroidLogConstants$AndroidLogId$AndroidLogIdVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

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

    .line 148
    invoke-static {p1}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->forNumber(I)Lperfetto/protos/AndroidLogConstants$AndroidLogId;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method
