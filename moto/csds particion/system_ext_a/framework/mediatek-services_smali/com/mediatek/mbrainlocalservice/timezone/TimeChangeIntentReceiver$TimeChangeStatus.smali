.class final enum Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;
.super Ljava/lang/Enum;
.source "TimeChangeIntentReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "TimeChangeStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

.field public static final enum TIME:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

.field public static final enum TIMEZONE:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

.field public static final enum UNKNOWN:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;


# instance fields
.field private value:I


# direct methods
.method private static synthetic $values()[Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;
    .registers 3

    .line 63
    sget-object v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->TIMEZONE:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    sget-object v1, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->TIME:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    sget-object v2, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    filled-new-array {v0, v1, v2}, [Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 64
    new-instance v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    const-string v1, "TIMEZONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->TIMEZONE:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    .line 65
    new-instance v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    const-string v1, "TIME"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->TIME:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    .line 66
    new-instance v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    .line 63
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->$values()[Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    move-result-object v0

    sput-object v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->$VALUES:[Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .param p3, "value"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 69
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 70
    iput p3, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->value:I

    .line 71
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 63
    const-class v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    return-object v0
.end method

.method public static values()[Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;
    .registers 1

    .line 63
    sget-object v0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->$VALUES:[Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    invoke-virtual {v0}, [Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 2

    .line 74
    iget v0, p0, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver$TimeChangeStatus;->value:I

    return v0
.end method
