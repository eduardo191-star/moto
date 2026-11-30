.class final enum Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;
.super Ljava/lang/Enum;
.source "ChargeHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ChargeApporach"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

.field public static final enum AC:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

.field public static final enum BATTERY:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

.field public static final enum DOCKER:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

.field public static final enum UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

.field public static final enum USB:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

.field public static final enum WIRELESS:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;


# instance fields
.field private value:I


# direct methods
.method private static synthetic $values()[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;
    .registers 6

    .line 138
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->USB:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    sget-object v1, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->AC:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    sget-object v2, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->WIRELESS:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    sget-object v3, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->DOCKER:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    sget-object v4, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    sget-object v5, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->BATTERY:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    filled-new-array/range {v0 .. v5}, [Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 139
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    const-string v1, "USB"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->USB:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 140
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    const-string v1, "AC"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->AC:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 141
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    const-string v1, "WIRELESS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->WIRELESS:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 142
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    const-string v1, "DOCKER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->DOCKER:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 143
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 144
    new-instance v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    const-string v1, "BATTERY"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->BATTERY:Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    .line 138
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->$values()[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    move-result-object v0

    sput-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->$VALUES:[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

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

    .line 147
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 148
    iput p3, p0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->value:I

    .line 149
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;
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

    .line 138
    const-class v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    return-object v0
.end method

.method public static values()[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;
    .registers 1

    .line 138
    sget-object v0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->$VALUES:[Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    invoke-virtual {v0}, [Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 2

    .line 152
    iget v0, p0, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper$ChargeApporach;->value:I

    return v0
.end method
