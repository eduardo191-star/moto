.class final enum Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;
.super Ljava/lang/Enum;
.source "AppStateHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "AppState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

.field public static final enum ADDED:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

.field public static final enum REMOVED:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

.field public static final enum REPLACE:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;


# instance fields
.field private value:I


# direct methods
.method private static synthetic $values()[Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;
    .registers 3

    .line 50
    sget-object v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->REMOVED:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    sget-object v1, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->ADDED:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    sget-object v2, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->REPLACE:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    filled-new-array {v0, v1, v2}, [Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 51
    new-instance v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    const-string v1, "REMOVED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->REMOVED:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    .line 52
    new-instance v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    const-string v1, "ADDED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->ADDED:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    .line 53
    new-instance v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    const-string v1, "REPLACE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->REPLACE:Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    .line 50
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->$values()[Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    move-result-object v0

    sput-object v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->$VALUES:[Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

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

    .line 56
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 57
    iput p3, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->value:I

    .line 58
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;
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

    .line 50
    const-class v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    return-object v0
.end method

.method public static values()[Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;
    .registers 1

    .line 50
    sget-object v0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->$VALUES:[Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    invoke-virtual {v0}, [Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 2

    .line 61
    iget v0, p0, Lcom/mediatek/mbrainlocalservice/appstate/AppStateHelper$AppState;->value:I

    return v0
.end method
