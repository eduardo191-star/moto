.class public final enum Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
.super Ljava/lang/Enum;
.source "SensorTestResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/sensortest/SensorTestResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ResultCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

.field public static final enum CANCELLED:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

.field public static final enum ERROR:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

.field public static final enum FAIL:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

.field public static final enum NOT_SUPPORTED:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

.field public static final enum PASS:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;


# instance fields
.field private mString:Ljava/lang/String;

.field private mValue:I


# direct methods
.method private static synthetic $values()[Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
    .registers 5

    .line 20
    sget-object v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->PASS:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    sget-object v1, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->FAIL:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    sget-object v2, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->CANCELLED:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    sget-object v3, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->NOT_SUPPORTED:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    sget-object v4, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->ERROR:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 21
    new-instance v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    const-string v1, "PASS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v1}, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->PASS:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    .line 22
    new-instance v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    const-string v1, "FAIL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v1}, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->FAIL:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    .line 23
    new-instance v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    const-string v1, "CANCELLED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v1}, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->CANCELLED:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    .line 24
    new-instance v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    const/4 v1, 0x3

    const-string v2, "NOT SUPPORTED"

    const-string v3, "NOT_SUPPORTED"

    invoke-direct {v0, v3, v1, v1, v2}, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->NOT_SUPPORTED:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    .line 25
    new-instance v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    const-string v1, "ERROR"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2, v1}, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->ERROR:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    .line 20
    invoke-static {}, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->$values()[Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->$VALUES:[Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .registers 5
    .param p3, "value"    # I
    .param p4, "string"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 31
    iput p3, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->mValue:I

    .line 32
    iput-object p4, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->mString:Ljava/lang/String;

    .line 33
    return-void
.end method

.method public static fromInt(I)Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
    .registers 6
    .param p0, "i"    # I

    .line 44
    invoke-static {}, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->values()[Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_14

    aget-object v3, v0, v2

    .line 45
    .local v3, "r":Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
    invoke-virtual {v3}, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->getValue()I

    move-result v4

    if-ne v4, p0, :cond_11

    .line 46
    return-object v3

    .line 44
    .end local v3    # "r":Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 49
    :cond_14
    sget-object v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->ERROR:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 20
    const-class v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    return-object v0
.end method

.method public static values()[Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
    .registers 1

    .line 20
    sget-object v0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->$VALUES:[Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    invoke-virtual {v0}, [Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    return-object v0
.end method


# virtual methods
.method public getString()Ljava/lang/String;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->mString:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()I
    .registers 2

    .line 36
    iget v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->mValue:I

    return v0
.end method
