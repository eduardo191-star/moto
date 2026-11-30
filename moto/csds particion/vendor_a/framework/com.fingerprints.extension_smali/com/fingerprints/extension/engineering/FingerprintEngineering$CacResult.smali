.class public final enum Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;
.super Ljava/lang/Enum;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CacResult"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_CALIBRATION:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_CAL_MAX_ATTEMPTS:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_DB_MAX_ATTEMPTS:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_FIFO_UNDERFLOW:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_FINGER_NOT_STABLE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_FINGER_POOR_COVERAGE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_FINGER_QUERY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_FINGER_UP_TOO_EARLY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_GENERAL:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_HISTO_SATURATED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_IMAGE_BAD_QUALITY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_IMAGE_CAPTURE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_MEMORY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_METADATA:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_NOT_A_FINGER:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_NO_FINGER:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_PARAMETER:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_UNKNOWN:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_ERROR_UNSUPPORTED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field public static final enum CAC_SUCCESS:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;


# instance fields
.field private final mCacResult:I


# direct methods
.method private static synthetic $values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;
    .registers 20

    .line 58
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_SUCCESS:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v1, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_GENERAL:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_FINGER_POOR_COVERAGE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v3, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_FINGER_UP_TOO_EARLY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v4, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_CALIBRATION:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v5, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_CAL_MAX_ATTEMPTS:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v6, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_FINGER_NOT_STABLE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v7, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_NO_FINGER:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v8, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_DB_MAX_ATTEMPTS:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v9, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_IMAGE_CAPTURE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v10, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_IMAGE_BAD_QUALITY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v11, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_FIFO_UNDERFLOW:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v12, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_NOT_A_FINGER:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v13, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_MEMORY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v14, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_METADATA:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v15, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_HISTO_SATURATED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v16, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_UNSUPPORTED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v17, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_PARAMETER:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v18, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_FINGER_QUERY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    sget-object v19, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_UNKNOWN:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    filled-new-array/range {v0 .. v19}, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 59
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const-string v1, "CAC_SUCCESS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_SUCCESS:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 60
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/4 v1, 0x1

    const/16 v2, 0x3e8

    const-string v3, "CAC_ERROR_GENERAL"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_GENERAL:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 61
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/4 v1, 0x2

    const/16 v2, 0x3e9

    const-string v3, "CAC_ERROR_FINGER_POOR_COVERAGE"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_FINGER_POOR_COVERAGE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 62
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/4 v1, 0x3

    const/16 v2, 0x3ea

    const-string v3, "CAC_ERROR_FINGER_UP_TOO_EARLY"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_FINGER_UP_TOO_EARLY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 63
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/4 v1, 0x4

    const/16 v2, 0x3eb

    const-string v3, "CAC_ERROR_CALIBRATION"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_CALIBRATION:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 64
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/4 v1, 0x5

    const/16 v2, 0x3ec

    const-string v3, "CAC_ERROR_CAL_MAX_ATTEMPTS"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_CAL_MAX_ATTEMPTS:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 65
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/4 v1, 0x6

    const/16 v2, 0x3ed

    const-string v3, "CAC_ERROR_FINGER_NOT_STABLE"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_FINGER_NOT_STABLE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 66
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/4 v1, 0x7

    const/16 v2, 0x3ee

    const-string v3, "CAC_ERROR_NO_FINGER"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_NO_FINGER:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 67
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0x8

    const/16 v2, 0x3ef

    const-string v3, "CAC_ERROR_DB_MAX_ATTEMPTS"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_DB_MAX_ATTEMPTS:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 68
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0x9

    const/16 v2, 0x3f0

    const-string v3, "CAC_ERROR_IMAGE_CAPTURE"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_IMAGE_CAPTURE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 69
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0xa

    const/16 v2, 0x3f1

    const-string v3, "CAC_ERROR_IMAGE_BAD_QUALITY"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_IMAGE_BAD_QUALITY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 70
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0xb

    const/16 v2, 0x3f2

    const-string v3, "CAC_ERROR_FIFO_UNDERFLOW"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_FIFO_UNDERFLOW:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 71
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0xc

    const/16 v2, 0x3f3

    const-string v3, "CAC_ERROR_NOT_A_FINGER"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_NOT_A_FINGER:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 72
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0xd

    const/16 v2, 0x3f4

    const-string v3, "CAC_ERROR_MEMORY"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_MEMORY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 73
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0xe

    const/16 v2, 0x3f5

    const-string v3, "CAC_ERROR_METADATA"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_METADATA:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 74
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0xf

    const/16 v2, 0x3f6

    const-string v3, "CAC_ERROR_HISTO_SATURATED"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_HISTO_SATURATED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 75
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0x10

    const/16 v2, 0x3f7

    const-string v3, "CAC_ERROR_UNSUPPORTED"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_UNSUPPORTED:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 76
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0x11

    const/16 v2, 0x3f8

    const-string v3, "CAC_ERROR_PARAMETER"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_PARAMETER:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 77
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0x12

    const/16 v2, 0x3f9

    const-string v3, "CAC_ERROR_FINGER_QUERY"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_FINGER_QUERY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 79
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    const/16 v1, 0x13

    const/4 v2, -0x1

    const-string v3, "CAC_ERROR_UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_UNKNOWN:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 58
    invoke-static {}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->$values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->$VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .param p3, "cacResult"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 83
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 84
    iput p3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->mCacResult:I

    .line 85
    return-void
.end method

.method public static fromInteger(I)Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;
    .registers 6
    .param p0, "cacValue"    # I

    .line 88
    invoke-static {}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    .line 89
    .local v3, "cacResult":Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;
    iget v4, v3, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->mCacResult:I

    if-ne v4, p0, :cond_f

    .line 90
    return-object v3

    .line 88
    .end local v3    # "cacResult":Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;
    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 93
    :cond_12
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_ERROR_UNKNOWN:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 58
    const-class v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    return-object v0
.end method

.method public static values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;
    .registers 1

    .line 58
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->$VALUES:[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    invoke-virtual {v0}, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    return-object v0
.end method


# virtual methods
.method public isFailure()Z
    .registers 2

    .line 97
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->CAC_SUCCESS:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    if-eq v0, p0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
