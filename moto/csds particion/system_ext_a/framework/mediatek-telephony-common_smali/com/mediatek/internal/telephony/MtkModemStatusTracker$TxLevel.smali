.class public final enum Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;
.super Ljava/lang/Enum;
.source "MtkModemStatusTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkModemStatusTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TxLevel"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

.field public static final enum blacklist TX_LEVEL_BELOW_MINUS_FIVE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

.field public static final enum blacklist TX_LEVEL_FIFTEEN_TO_TWENTY:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

.field public static final enum blacklist TX_LEVEL_FIVE_TO_TEN:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

.field public static final enum blacklist TX_LEVEL_MINUS_FIVE_TO_ONE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

.field public static final enum blacklist TX_LEVEL_ONE_TO_FIVE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

.field public static final enum blacklist TX_LEVEL_TEN_TO_FIFTEEN:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

.field public static final enum blacklist TX_LEVEL_TWENTY_THREE_TO_TWENTY_SIX:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

.field public static final enum blacklist TX_LEVEL_TWENTY_TO_TWENTY_THREE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;


# direct methods
.method private static synthetic blacklist $values()[Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;
    .registers 8

    .line 78
    sget-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_BELOW_MINUS_FIVE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    sget-object v1, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_MINUS_FIVE_TO_ONE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    sget-object v2, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_ONE_TO_FIVE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    sget-object v3, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_FIVE_TO_TEN:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    sget-object v4, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_TEN_TO_FIFTEEN:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    sget-object v5, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_FIFTEEN_TO_TWENTY:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    sget-object v6, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_TWENTY_TO_TWENTY_THREE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    sget-object v7, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_TWENTY_THREE_TO_TWENTY_SIX:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    filled-new-array/range {v0 .. v7}, [Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 79
    new-instance v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    const-string v1, "TX_LEVEL_BELOW_MINUS_FIVE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_BELOW_MINUS_FIVE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    .line 80
    new-instance v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    const-string v1, "TX_LEVEL_MINUS_FIVE_TO_ONE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_MINUS_FIVE_TO_ONE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    .line 81
    new-instance v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    const-string v1, "TX_LEVEL_ONE_TO_FIVE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_ONE_TO_FIVE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    .line 82
    new-instance v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    const-string v1, "TX_LEVEL_FIVE_TO_TEN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_FIVE_TO_TEN:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    .line 83
    new-instance v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    const-string v1, "TX_LEVEL_TEN_TO_FIFTEEN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_TEN_TO_FIFTEEN:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    .line 84
    new-instance v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    const-string v1, "TX_LEVEL_FIFTEEN_TO_TWENTY"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_FIFTEEN_TO_TWENTY:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    .line 85
    new-instance v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    const-string v1, "TX_LEVEL_TWENTY_TO_TWENTY_THREE"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_TWENTY_TO_TWENTY_THREE:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    .line 86
    new-instance v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    const-string v1, "TX_LEVEL_TWENTY_THREE_TO_TWENTY_SIX"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->TX_LEVEL_TWENTY_THREE_TO_TWENTY_SIX:Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    .line 78
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->$values()[Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->$VALUES:[Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 78
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 78
    const-class v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    return-object v0
.end method

.method public static blacklist values()[Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;
    .registers 1

    .line 78
    sget-object v0, Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->$VALUES:[Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    invoke-virtual {v0}, [Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mediatek/internal/telephony/MtkModemStatusTracker$TxLevel;

    return-object v0
.end method
