.class public final enum Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;
.super Ljava/lang/Enum;
.source "A11nInfo.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

.field public static final enum BYOD:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

.field public static final enum COPE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

.field public static final enum DO:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

.field public static final enum NONE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;


# direct methods
.method private static synthetic $values()[Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;
    .registers 4

    .line 40
    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->NONE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    sget-object v1, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->DO:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    sget-object v2, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->COPE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    sget-object v3, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->BYOD:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    filled-new-array {v0, v1, v2, v3}, [Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 41
    new-instance v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->NONE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 42
    new-instance v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    const-string v1, "DO"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->DO:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 43
    new-instance v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    const-string v1, "COPE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->COPE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 44
    new-instance v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    const-string v1, "BYOD"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->BYOD:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 40
    invoke-static {}, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->$values()[Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->$VALUES:[Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 40
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;
    .registers 2

    .line 40
    const-class v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    return-object p0
.end method

.method public static values()[Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;
    .registers 1

    .line 40
    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->$VALUES:[Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    invoke-virtual {v0}, [Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    return-object v0
.end method
