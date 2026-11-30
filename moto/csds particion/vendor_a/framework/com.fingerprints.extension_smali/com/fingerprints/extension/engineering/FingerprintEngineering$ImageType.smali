.class public final enum Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;
.super Ljava/lang/Enum;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ImageType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

.field public static final enum PREPROCESSED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

.field public static final enum RAW:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;


# direct methods
.method private static synthetic $values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;
    .registers 2

    .line 41
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;->RAW:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    sget-object v1, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;->PREPROCESSED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    filled-new-array {v0, v1}, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 45
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    const-string v1, "RAW"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;->RAW:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    .line 49
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    const-string v1, "PREPROCESSED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;->PREPROCESSED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    .line 41
    invoke-static {}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;->$values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;->$VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 41
    const-class v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    return-object v0
.end method

.method public static values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;
    .registers 1

    .line 41
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;->$VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    invoke-virtual {v0}, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;

    return-object v0
.end method
