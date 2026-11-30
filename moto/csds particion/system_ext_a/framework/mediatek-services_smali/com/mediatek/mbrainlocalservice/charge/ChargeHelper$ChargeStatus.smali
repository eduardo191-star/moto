.class final enum Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;
.super Ljava/lang/Enum;
.source "ChargeHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ChargeStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

.field public static final enum CHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

.field public static final enum DISCHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

.field public static final enum FULL:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

.field public static final enum NOT_CHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

.field public static final enum UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;


# instance fields
.field private value:I


# direct methods
.method private static synthetic $values()[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;
    .registers 5

    .line 121
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->NOT_CHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    sget-object v1, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->CHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    sget-object v2, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->DISCHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    sget-object v3, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->FULL:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    sget-object v4, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 122
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    const-string v1, "NOT_CHARGE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->NOT_CHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 123
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    const-string v1, "CHARGE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->CHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 124
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    const-string v1, "DISCHARGE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->DISCHARGE:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 125
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    const-string v1, "FULL"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->FULL:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 126
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    .line 121
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->$values()[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    move-result-object v0

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->$VALUES:[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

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

    .line 129
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 130
    iput p3, p0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->value:I

    .line 131
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;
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

    .line 121
    const-class v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    return-object v0
.end method

.method public static values()[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;
    .registers 1

    .line 121
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->$VALUES:[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    invoke-virtual {v0}, [Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 2

    .line 134
    iget v0, p0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeStatus;->value:I

    return v0
.end method
