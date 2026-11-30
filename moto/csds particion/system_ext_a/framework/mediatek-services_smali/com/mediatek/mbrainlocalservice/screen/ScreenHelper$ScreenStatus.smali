.class final enum Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;
.super Ljava/lang/Enum;
.source "ScreenHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ScreenStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

.field public static final enum OFF:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

.field public static final enum ON:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

.field public static final enum UNKNOWN:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

.field public static final enum USER_UNLOCK:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;


# instance fields
.field private value:I


# direct methods
.method private static synthetic $values()[Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;
    .registers 4

    .line 47
    sget-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->OFF:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    sget-object v1, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->ON:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    sget-object v2, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->USER_UNLOCK:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    sget-object v3, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    filled-new-array {v0, v1, v2, v3}, [Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 48
    new-instance v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    const-string v1, "OFF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->OFF:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    .line 49
    new-instance v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    const-string v1, "ON"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->ON:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    .line 50
    new-instance v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    const-string v1, "USER_UNLOCK"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->USER_UNLOCK:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    .line 51
    new-instance v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    .line 47
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->$values()[Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    move-result-object v0

    sput-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->$VALUES:[Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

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

    .line 54
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 55
    iput p3, p0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->value:I

    .line 56
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;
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

    .line 47
    const-class v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    return-object v0
.end method

.method public static values()[Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;
    .registers 1

    .line 47
    sget-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->$VALUES:[Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    invoke-virtual {v0}, [Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 2

    .line 59
    iget v0, p0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->value:I

    return v0
.end method
