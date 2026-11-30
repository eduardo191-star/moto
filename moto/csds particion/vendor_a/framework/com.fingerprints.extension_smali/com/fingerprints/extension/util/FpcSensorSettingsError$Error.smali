.class public final enum Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;
.super Ljava/lang/Enum;
.source "FpcSensorSettingsError.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/util/FpcSensorSettingsError;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Error"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_DESCRIPTOR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INSUFFICIENT_MEMORY:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_ARGUMENT:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_COATING:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_COMPANION:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_COMPANION_FAB:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_COMPANION_REV:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_GROUP:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_LIMITS_GROUP:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_LIMITS_VALUE:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_REGISTER:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_SENSOR:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_INVALID_SETTINGS_SRC:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_NO_LIMITS_DATA:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_NULL_ARGUMENT:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

.field public static final enum SETTINGS_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;


# instance fields
.field private final mErrorCode:I


# direct methods
.method private static synthetic $values()[Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;
    .registers 18

    .line 18
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v1, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v2, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_ARGUMENT:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v3, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_NULL_ARGUMENT:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v4, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INSUFFICIENT_MEMORY:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v5, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_SENSOR:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v6, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_COMPANION:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v7, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_COMPANION_FAB:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v8, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_COMPANION_REV:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v9, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_COATING:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v10, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_DESCRIPTOR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v11, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_SETTINGS_SRC:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v12, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_GROUP:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v13, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_REGISTER:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v14, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_NO_LIMITS_DATA:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v15, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_LIMITS_GROUP:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v16, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_LIMITS_VALUE:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    sget-object v17, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    filled-new-array/range {v0 .. v17}, [Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 19
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_NOT_SET"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 20
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_NOT_SUPPORTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 21
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_ARGUMENT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_ARGUMENT:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 22
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_NULL_ARGUMENT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_NULL_ARGUMENT:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 23
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INSUFFICIENT_MEMORY"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INSUFFICIENT_MEMORY:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 24
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_SENSOR"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_SENSOR:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 25
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_COMPANION"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_COMPANION:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 26
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_COMPANION_FAB"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_COMPANION_FAB:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 27
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_COMPANION_REV"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_COMPANION_REV:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 28
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_COATING"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_COATING:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 29
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_DESCRIPTOR_NOT_SUPPORTED"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_DESCRIPTOR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 30
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_SETTINGS_SRC"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_SETTINGS_SRC:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 31
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_GROUP"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_GROUP:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 32
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_REGISTER"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_REGISTER:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 33
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_NO_LIMITS_DATA"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_NO_LIMITS_DATA:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 34
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_LIMITS_GROUP"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_LIMITS_GROUP:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 35
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const-string v1, "SETTINGS_ERROR_INVALID_LIMITS_VALUE"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_INVALID_LIMITS_VALUE:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 36
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    const/16 v1, 0x11

    const/16 v2, -0x3e8

    const-string v3, "SETTINGS_ERROR_UNDEFINED"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    .line 18
    invoke-static {}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->$values()[Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->$VALUES:[Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .param p3, "errorCode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 41
    iput p3, p0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->mErrorCode:I

    .line 42
    return-void
.end method

.method public static fromInteger(I)Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;
    .registers 6
    .param p0, "errorCode"    # I

    .line 45
    invoke-static {}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->values()[Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    .line 46
    .local v3, "error":Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;
    iget v4, v3, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->mErrorCode:I

    if-ne v4, p0, :cond_f

    .line 47
    return-object v3

    .line 45
    .end local v3    # "error":Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;
    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 50
    :cond_12
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->SETTINGS_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 18
    const-class v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    return-object v0
.end method

.method public static values()[Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;
    .registers 1

    .line 18
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->$VALUES:[Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    invoke-virtual {v0}, [Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    return-object v0
.end method
