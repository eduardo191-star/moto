.class public final enum Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;
.super Ljava/lang/Enum;
.source "FpcSensorAccessError.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/util/FpcSensorAccessError;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Error"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_ADAPT_INSERT:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_ADDR:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_BUFFER:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_BUFFER_SIZE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_CMD_SYNC:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_CRC_READ:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_CRC_WRITE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_CTX:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_DATA:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_POLL_IDLE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_POLL_IRQ:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_READ_CAPT_SIZE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_READ_HW_ID:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_READ_IMG:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_REG_COUNT:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_REG_SIZE_ZERO:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_REG_TOO_LONG:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_SPI_PAL:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_UNKNOWN_HW_ID:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

.field public static final enum ACCESS_ERROR_WAIT_IRQ:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;


# instance fields
.field private final mErrorCode:I


# direct methods
.method private static synthetic $values()[Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;
    .registers 23

    .line 18
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v1, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v2, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_POLL_IRQ:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v3, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_POLL_IDLE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v4, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_READ_HW_ID:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v5, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_READ_CAPT_SIZE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v6, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_READ_IMG:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v7, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_UNKNOWN_HW_ID:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v8, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_CMD_SYNC:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v9, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_CTX:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v10, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_ADDR:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v11, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_BUFFER:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v12, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_BUFFER_SIZE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v13, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_REG_COUNT:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v14, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_SPI_PAL:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v15, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_DATA:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v16, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_ADAPT_INSERT:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v17, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_REG_TOO_LONG:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v18, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_CRC_READ:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v19, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_CRC_WRITE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v20, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_WAIT_IRQ:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v21, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_REG_SIZE_ZERO:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    sget-object v22, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    filled-new-array/range {v0 .. v22}, [Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 19
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_NOT_SET"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_NOT_SET:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 20
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_NOT_SUPPORTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_NOT_SUPPORTED:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 21
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_POLL_IRQ"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_POLL_IRQ:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 22
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_POLL_IDLE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_POLL_IDLE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 23
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_READ_HW_ID"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_READ_HW_ID:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 24
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_READ_CAPT_SIZE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_READ_CAPT_SIZE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 25
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_READ_IMG"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_READ_IMG:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 26
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_UNKNOWN_HW_ID"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_UNKNOWN_HW_ID:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 27
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_CMD_SYNC"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_CMD_SYNC:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 28
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_CTX"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_CTX:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 29
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_ADDR"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_ADDR:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 30
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_BUFFER"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_BUFFER:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 31
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_BUFFER_SIZE"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_BUFFER_SIZE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 32
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_REG_COUNT"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_REG_COUNT:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 33
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_SPI_PAL"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_SPI_PAL:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 34
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_DATA"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_DATA:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 35
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_ADAPT_INSERT"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_ADAPT_INSERT:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 36
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_REG_TOO_LONG"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_REG_TOO_LONG:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 37
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_CRC_READ"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_CRC_READ:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 38
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_CRC_WRITE"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_CRC_WRITE:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 39
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_WAIT_IRQ"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_WAIT_IRQ:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 40
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const-string v1, "ACCESS_ERROR_REG_SIZE_ZERO"

    const/16 v2, 0x15

    invoke-direct {v0, v1, v2, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_REG_SIZE_ZERO:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 41
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    const/16 v1, 0x16

    const/16 v2, -0x3e8

    const-string v3, "ACCESS_ERROR_UNDEFINED"

    invoke-direct {v0, v3, v1, v2}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 18
    invoke-static {}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->$values()[Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->$VALUES:[Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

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

    .line 45
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 46
    iput p3, p0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->mErrorCode:I

    .line 47
    return-void
.end method

.method public static fromInteger(I)Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;
    .registers 6
    .param p0, "errorCode"    # I

    .line 50
    invoke-static {}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->values()[Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    .line 51
    .local v3, "error":Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;
    iget v4, v3, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->mErrorCode:I

    if-ne v4, p0, :cond_f

    .line 52
    return-object v3

    .line 50
    .end local v3    # "error":Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;
    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 55
    :cond_12
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_UNDEFINED:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 18
    const-class v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    return-object v0
.end method

.method public static values()[Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;
    .registers 1

    .line 18
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->$VALUES:[Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    invoke-virtual {v0}, [Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    return-object v0
.end method
