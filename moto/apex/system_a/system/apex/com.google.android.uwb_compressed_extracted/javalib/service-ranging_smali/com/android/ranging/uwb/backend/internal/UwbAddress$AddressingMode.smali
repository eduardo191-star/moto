.class public final enum Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;
.super Ljava/lang/Enum;
.source "UwbAddress.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

.field public static final enum EXTENDED:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

.field public static final enum SHORT:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;


# direct methods
.method private static synthetic $values()[Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;
    .registers 2

    .line 40
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;->SHORT:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    sget-object v1, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;->EXTENDED:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    filled-new-array {v0, v1}, [Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 41
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    const-string v1, "SHORT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;->SHORT:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    .line 42
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    const-string v1, "EXTENDED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;->EXTENDED:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    .line 40
    invoke-static {}, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;->$values()[Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    move-result-object v0

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;->$VALUES:[Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 40
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;
    .registers 2

    .line 40
    const-class v0, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    return-object p0
.end method

.method public static values()[Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;
    .registers 1

    .line 40
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;->$VALUES:[Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    invoke-virtual {v0}, [Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    return-object v0
.end method
