.class final enum Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;
.super Ljava/lang/Enum;
.source "FiRaSecureChannel.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

.field public static final enum ABNORMAL:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

.field public static final enum ADF_SELECTED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

.field public static final enum CHANNEL_OPENED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

.field public static final enum ESTABLISHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

.field public static final enum INITIALIZED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

.field public static final enum TERMINATED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

.field public static final enum UNINITIALIZED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;
    .registers 7

    .line 81
    sget-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->UNINITIALIZED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v1, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->INITIALIZED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v2, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->CHANNEL_OPENED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v3, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ADF_SELECTED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v4, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ESTABLISHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v5, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->TERMINATED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    sget-object v6, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ABNORMAL:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    filled-new-array/range {v0 .. v6}, [Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 82
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    const-string v1, "UNINITIALIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->UNINITIALIZED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 83
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    const-string v1, "INITIALIZED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->INITIALIZED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 84
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    const-string v1, "CHANNEL_OPENED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->CHANNEL_OPENED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 85
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    const-string v1, "ADF_SELECTED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ADF_SELECTED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 86
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    const-string v1, "ESTABLISHED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ESTABLISHED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 87
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    const-string v1, "TERMINATED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->TERMINATED:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 88
    new-instance v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    const-string v1, "ABNORMAL"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->ABNORMAL:Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    .line 81
    invoke-static {}, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->$values()[Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->$VALUES:[Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 81
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;
    .registers 2

    .line 81
    const-class v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;
    .registers 1

    .line 81
    sget-object v0, Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->$VALUES:[Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    invoke-virtual {v0}, [Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/secure/FiRaSecureChannel$Status;

    return-object v0
.end method
