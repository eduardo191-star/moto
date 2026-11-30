.class public final enum Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;
.super Ljava/lang/Enum;
.source "FpcSensorConfigError.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/util/FpcSensorConfigError;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Error"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

.field public static final enum CONFIG_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

.field public static final enum CONFIG_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

.field public static final enum CONFIG_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;


# instance fields
.field private final mErrorCode:I


# direct methods
.method private static synthetic $values()[Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;
    .registers 3

    .line 18
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->CONFIG_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    sget-object v1, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->CONFIG_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    sget-object v2, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->CONFIG_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    filled-new-array {v0, v1, v2}, [Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 19
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    const-string v1, "CONFIG_ERROR_NOT_SET"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->CONFIG_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    .line 20
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    const-string v1, "CONFIG_ERROR_NOT_SUPPORTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->CONFIG_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    .line 21
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    const/4 v1, 0x2

    const/16 v2, -0x3e8

    const-string v3, "CONFIG_ERROR_UNDEFINED"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->CONFIG_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    .line 18
    invoke-static {}, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->$values()[Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->$VALUES:[Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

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

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 26
    iput p3, p0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->mErrorCode:I

    .line 27
    return-void
.end method

.method public static fromInteger(I)Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;
    .registers 6
    .param p0, "errorCode"    # I

    .line 30
    invoke-static {}, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->values()[Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    .line 31
    .local v3, "error":Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;
    iget v4, v3, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->mErrorCode:I

    if-ne v4, p0, :cond_f

    .line 32
    return-object v3

    .line 30
    .end local v3    # "error":Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;
    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 35
    :cond_12
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->CONFIG_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 18
    const-class v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    return-object v0
.end method

.method public static values()[Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;
    .registers 1

    .line 18
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->$VALUES:[Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    invoke-virtual {v0}, [Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    return-object v0
.end method
