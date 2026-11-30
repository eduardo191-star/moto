.class final enum Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;
.super Ljava/lang/Enum;
.source "FiRaSecureChannel.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

.field public static final enum ADF_NOT_MATCHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

.field public static final enum DISPATCH:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

.field public static final enum INIT:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

.field public static final enum INITIATE_TRANSACTION:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

.field public static final enum OPEN_SE_CHANNEL:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

.field public static final enum SELECT_ADF:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

.field public static final enum SWAP_IN_ADF:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;
    .registers 7

    .line 71
    sget-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->INIT:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    sget-object v1, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->SELECT_ADF:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    sget-object v2, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->SWAP_IN_ADF:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    sget-object v3, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->INITIATE_TRANSACTION:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    sget-object v4, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->OPEN_SE_CHANNEL:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    sget-object v5, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->DISPATCH:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    sget-object v6, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->ADF_NOT_MATCHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    filled-new-array/range {v0 .. v6}, [Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 72
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    const-string v1, "INIT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->INIT:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    .line 73
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    const-string v1, "SELECT_ADF"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->SELECT_ADF:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    .line 74
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    const-string v1, "SWAP_IN_ADF"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->SWAP_IN_ADF:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    .line 75
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    const-string v1, "INITIATE_TRANSACTION"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->INITIATE_TRANSACTION:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    .line 76
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    const-string v1, "OPEN_SE_CHANNEL"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->OPEN_SE_CHANNEL:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    .line 77
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    const-string v1, "DISPATCH"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->DISPATCH:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    .line 78
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    const-string v1, "ADF_NOT_MATCHED"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->ADF_NOT_MATCHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    .line 71
    invoke-static {}, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->$values()[Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->$VALUES:[Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 71
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;
    .registers 2

    .line 71
    const-class v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;
    .registers 1

    .line 71
    sget-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->$VALUES:[Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    invoke-virtual {v0}, [Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/secure/FiRaSecureChannel$SetupError;

    return-object v0
.end method
