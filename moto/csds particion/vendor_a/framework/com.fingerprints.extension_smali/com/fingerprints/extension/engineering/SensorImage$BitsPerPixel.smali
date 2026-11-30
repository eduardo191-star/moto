.class public final enum Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;
.super Ljava/lang/Enum;
.source "SensorImage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/SensorImage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BitsPerPixel"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

.field public static final enum BPP_8:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;


# direct methods
.method private static synthetic $values()[Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;
    .registers 1

    .line 19
    sget-object v0, Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;->BPP_8:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    filled-new-array {v0}, [Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 23
    new-instance v0, Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    const-string v1, "BPP_8"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;->BPP_8:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    .line 19
    invoke-static {}, Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;->$values()[Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;->$VALUES:[Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 19
    const-class v0, Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    return-object v0
.end method

.method public static values()[Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;
    .registers 1

    .line 19
    sget-object v0, Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;->$VALUES:[Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    invoke-virtual {v0}, [Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    return-object v0
.end method
