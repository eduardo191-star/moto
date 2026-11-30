.class public final enum Lcom/moto/wallpaper/OntimColorPaletteEnum;
.super Ljava/lang/Enum;
.source "OntimColorPaletteEnum.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/moto/wallpaper/OntimColorPaletteEnum;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/moto/wallpaper/OntimColorPaletteEnum;

.field public static final enum blacklist ARABESQUE:Lcom/moto/wallpaper/OntimColorPaletteEnum;

.field private static blacklist DEVICE_LAGOS:Ljava/lang/String;

.field private static blacklist DEVICE_LAGOSPOWER:Ljava/lang/String;

.field public static final enum blacklist LAURELOAK:Lcom/moto/wallpaper/OntimColorPaletteEnum;

.field public static final enum blacklist LAURELOAK_POWER:Lcom/moto/wallpaper/OntimColorPaletteEnum;

.field public static final enum blacklist TAPESTRY:Lcom/moto/wallpaper/OntimColorPaletteEnum;

.field public static final enum blacklist TAPESTRY_POWER:Lcom/moto/wallpaper/OntimColorPaletteEnum;

.field public static final enum blacklist TENDRIL:Lcom/moto/wallpaper/OntimColorPaletteEnum;

.field public static final enum blacklist TENDRIL_POWER:Lcom/moto/wallpaper/OntimColorPaletteEnum;


# instance fields
.field private blacklist colorName:Ljava/lang/String;

.field private blacklist colorType:I

.field private blacklist colorValue:Ljava/lang/String;

.field private blacklist position:I


# direct methods
.method private static synthetic blacklist $values()[Lcom/moto/wallpaper/OntimColorPaletteEnum;
    .registers 7

    .line 5
    sget-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TAPESTRY:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    sget-object v1, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TENDRIL:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    sget-object v2, Lcom/moto/wallpaper/OntimColorPaletteEnum;->ARABESQUE:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    sget-object v3, Lcom/moto/wallpaper/OntimColorPaletteEnum;->LAURELOAK:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    sget-object v4, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TAPESTRY_POWER:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    sget-object v5, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TENDRIL_POWER:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    sget-object v6, Lcom/moto/wallpaper/OntimColorPaletteEnum;->LAURELOAK_POWER:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    filled-new-array/range {v0 .. v6}, [Lcom/moto/wallpaper/OntimColorPaletteEnum;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 15

    .line 17
    new-instance v7, Lcom/moto/wallpaper/OntimColorPaletteEnum;

    const-string v5, "#436573"

    const/4 v6, 0x1

    const-string v1, "TAPESTRY"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "tapestry"

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/moto/wallpaper/OntimColorPaletteEnum;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;I)V

    sput-object v7, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TAPESTRY:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    .line 18
    new-instance v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;

    const-string v13, "#89A06B"

    const/4 v14, 0x1

    const-string v9, "TENDRIL"

    const/4 v10, 0x1

    const/4 v11, 0x2

    const-string v12, "tendril"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/moto/wallpaper/OntimColorPaletteEnum;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TENDRIL:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    .line 19
    new-instance v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;

    const-string v6, "#D16F52"

    const/4 v7, 0x1

    const-string v2, "ARABESQUE"

    const/4 v3, 0x2

    const/4 v4, 0x3

    const-string v5, "arabesque"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/moto/wallpaper/OntimColorPaletteEnum;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->ARABESQUE:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    .line 20
    new-instance v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;

    const-string v13, "#918C7E"

    const-string v9, "LAURELOAK"

    const/4 v10, 0x3

    const/4 v11, 0x5

    const-string v12, "laureloak"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/moto/wallpaper/OntimColorPaletteEnum;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->LAURELOAK:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    .line 21
    new-instance v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;

    const-string v6, "#436573"

    const/4 v7, 0x5

    const-string v2, "TAPESTRY_POWER"

    const/4 v3, 0x4

    const/4 v4, 0x4

    const-string v5, "tapestry"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/moto/wallpaper/OntimColorPaletteEnum;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TAPESTRY_POWER:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    .line 22
    new-instance v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;

    const-string v13, "#89A06B"

    const/4 v14, 0x5

    const-string v9, "TENDRIL_POWER"

    const/4 v10, 0x5

    const/4 v11, 0x2

    const-string v12, "tendril"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/moto/wallpaper/OntimColorPaletteEnum;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TENDRIL_POWER:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    .line 23
    new-instance v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;

    const-string v6, "#918C7E"

    const-string v2, "LAURELOAK_POWER"

    const/4 v3, 0x6

    const/4 v4, 0x5

    const-string v5, "laureloak"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/moto/wallpaper/OntimColorPaletteEnum;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->LAURELOAK_POWER:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    .line 5
    invoke-static {}, Lcom/moto/wallpaper/OntimColorPaletteEnum;->$values()[Lcom/moto/wallpaper/OntimColorPaletteEnum;

    move-result-object v0

    sput-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->$VALUES:[Lcom/moto/wallpaper/OntimColorPaletteEnum;

    .line 25
    const-string v0, "Lagos/"

    sput-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->DEVICE_LAGOS:Ljava/lang/String;

    .line 26
    const-string v0, "LagosPower/"

    sput-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->DEVICE_LAGOSPOWER:Ljava/lang/String;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;I)V
    .registers 7
    .param p3, "position"    # I
    .param p4, "colorName"    # Ljava/lang/String;
    .param p5, "colorValue"    # Ljava/lang/String;
    .param p6, "colorType"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 34
    iput p3, p0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->position:I

    .line 35
    iput-object p5, p0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->colorValue:Ljava/lang/String;

    .line 36
    iput-object p4, p0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->colorName:Ljava/lang/String;

    .line 37
    iput p6, p0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->colorType:I

    .line 38
    return-void
.end method

.method public static blacklist getColorPosFromColorName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p0, "productDevice"    # Ljava/lang/String;
    .param p1, "colorName"    # Ljava/lang/String;

    .line 58
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_59

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_59

    .line 61
    :cond_e
    sget-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TAPESTRY:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    invoke-virtual {v0}, Lcom/moto/wallpaper/OntimColorPaletteEnum;->getColorName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 62
    sget-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->DEVICE_LAGOS:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 63
    sget-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TAPESTRY:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    invoke-virtual {v0}, Lcom/moto/wallpaper/OntimColorPaletteEnum;->getPosition()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 65
    :cond_2d
    sget-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->TAPESTRY_POWER:Lcom/moto/wallpaper/OntimColorPaletteEnum;

    invoke-virtual {v0}, Lcom/moto/wallpaper/OntimColorPaletteEnum;->getPosition()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 68
    :cond_38
    invoke-static {}, Lcom/moto/wallpaper/OntimColorPaletteEnum;->values()[Lcom/moto/wallpaper/OntimColorPaletteEnum;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_3e
    if-ge v3, v2, :cond_58

    aget-object v4, v0, v3

    .line 69
    .local v4, "cpe":Lcom/moto/wallpaper/OntimColorPaletteEnum;
    invoke-virtual {v4}, Lcom/moto/wallpaper/OntimColorPaletteEnum;->getColorName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_55

    .line 70
    invoke-virtual {v4}, Lcom/moto/wallpaper/OntimColorPaletteEnum;->getPosition()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 68
    .end local v4    # "cpe":Lcom/moto/wallpaper/OntimColorPaletteEnum;
    :cond_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_3e

    .line 73
    :cond_58
    return-object v1

    .line 59
    :cond_59
    :goto_59
    return-object v1
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/moto/wallpaper/OntimColorPaletteEnum;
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

    .line 5
    const-class v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;

    return-object v0
.end method

.method public static blacklist values()[Lcom/moto/wallpaper/OntimColorPaletteEnum;
    .registers 1

    .line 5
    sget-object v0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->$VALUES:[Lcom/moto/wallpaper/OntimColorPaletteEnum;

    invoke-virtual {v0}, [Lcom/moto/wallpaper/OntimColorPaletteEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/moto/wallpaper/OntimColorPaletteEnum;

    return-object v0
.end method


# virtual methods
.method public blacklist getColorName()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->colorName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getColorType()I
    .registers 2

    .line 49
    iget v0, p0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->colorType:I

    return v0
.end method

.method public blacklist getColorValue()Ljava/lang/String;
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->colorValue:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPosition()I
    .registers 2

    .line 41
    iget v0, p0, Lcom/moto/wallpaper/OntimColorPaletteEnum;->position:I

    return v0
.end method
