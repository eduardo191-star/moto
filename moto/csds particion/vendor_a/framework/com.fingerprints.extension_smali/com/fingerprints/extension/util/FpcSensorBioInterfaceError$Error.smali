.class public final enum Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;
.super Ljava/lang/Enum;
.source "FpcSensorBioInterfaceError.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Error"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

.field public static final enum BIO_INTERFACE_ERROR_BIO:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

.field public static final enum BIO_INTERFACE_ERROR_BUFFER:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

.field public static final enum BIO_INTERFACE_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

.field public static final enum BIO_INTERFACE_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

.field public static final enum BIO_INTERFACE_ERROR_OUT_OF_RANGE:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

.field public static final enum BIO_INTERFACE_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;


# instance fields
.field private final mErrorCode:I


# direct methods
.method private static synthetic $values()[Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;
    .registers 6

    .line 18
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    sget-object v1, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    sget-object v2, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_BUFFER:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    sget-object v3, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_OUT_OF_RANGE:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    sget-object v4, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_BIO:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    sget-object v5, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    filled-new-array/range {v0 .. v5}, [Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 19
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    const-string v1, "BIO_INTERFACE_ERROR_NOT_SET"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    .line 20
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    const-string v1, "BIO_INTERFACE_ERROR_NOT_SUPPORTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    .line 21
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    const-string v1, "BIO_INTERFACE_ERROR_BUFFER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_BUFFER:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    .line 22
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    const-string v1, "BIO_INTERFACE_ERROR_OUT_OF_RANGE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_OUT_OF_RANGE:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    .line 23
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    const/4 v1, 0x4

    const/16 v2, 0x3f

    const-string v3, "BIO_INTERFACE_ERROR_BIO"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_BIO:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    .line 24
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    const/4 v1, 0x5

    const/16 v2, -0x3e8

    const-string v3, "BIO_INTERFACE_ERROR_UNDEFINED"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    .line 18
    invoke-static {}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->$values()[Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->$VALUES:[Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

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

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 29
    iput p3, p0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->mErrorCode:I

    .line 30
    return-void
.end method

.method public static fromInteger(I)Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;
    .registers 6
    .param p0, "errorCode"    # I

    .line 33
    invoke-static {}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->values()[Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    .line 34
    .local v3, "error":Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;
    iget v4, v3, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->mErrorCode:I

    if-ne v4, p0, :cond_f

    .line 35
    return-object v3

    .line 33
    .end local v3    # "error":Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;
    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 38
    :cond_12
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->BIO_INTERFACE_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 18
    const-class v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    return-object v0
.end method

.method public static values()[Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;
    .registers 1

    .line 18
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->$VALUES:[Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    invoke-virtual {v0}, [Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    return-object v0
.end method
