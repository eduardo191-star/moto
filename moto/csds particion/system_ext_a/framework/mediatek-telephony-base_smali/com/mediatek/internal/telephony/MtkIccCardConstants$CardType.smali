.class public final enum Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
.super Ljava/lang/Enum;
.source "MtkIccCardConstants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkIccCardConstants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CardType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;",
        ">;"
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist CARD_NOT_INSERTED:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist CT_3G_UIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist CT_4G_UICC_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist CT_EXCEL_GG_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist CT_UIM_SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist LOCKED_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist NOT_CT_UICC_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist PIN_LOCK_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist UIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist UIM_SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

.field public static final enum blacklist UNKNOW_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;


# instance fields
.field private blacklist mValue:I


# direct methods
.method private static synthetic blacklist $values()[Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    .registers 12

    .line 246
    sget-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->UIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v1, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v2, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->UIM_SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v3, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->UNKNOW_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v4, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_3G_UIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v5, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_UIM_SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v6, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->PIN_LOCK_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v7, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_4G_UICC_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v8, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->NOT_CT_UICC_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v9, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_EXCEL_GG_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v10, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->LOCKED_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    sget-object v11, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CARD_NOT_INSERTED:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    filled-new-array/range {v0 .. v11}, [Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 248
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "UIM_CARD"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->UIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 249
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "SIM_CARD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 250
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "UIM_SIM_CARD"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->UIM_SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 251
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "UNKNOW_CARD"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v3, v2}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->UNKNOW_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 252
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "CT_3G_UIM_CARD"

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_3G_UIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 253
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "CT_UIM_SIM_CARD"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v3, v2}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_UIM_SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 254
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "PIN_LOCK_CARD"

    const/4 v3, 0x7

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->PIN_LOCK_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 255
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "CT_4G_UICC_CARD"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v3, v2}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_4G_UICC_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 256
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "NOT_CT_UICC_CARD"

    const/16 v3, 0x9

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->NOT_CT_UICC_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 257
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "CT_EXCEL_GG_CARD"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v3, v2}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_EXCEL_GG_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 258
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const-string v1, "LOCKED_CARD"

    const/16 v3, 0x12

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->LOCKED_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 259
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    const/16 v1, 0xb

    const/16 v2, 0xff

    const-string v3, "CARD_NOT_INSERTED"

    invoke-direct {v0, v3, v1, v2}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CARD_NOT_INSERTED:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 246
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->$values()[Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->$VALUES:[Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;II)V
    .registers 4
    .param p3, "value"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 295
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 296
    iput p3, p0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->mValue:I

    .line 297
    return-void
.end method

.method public static blacklist getCardTypeFromInt(I)Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    .registers 5
    .param p0, "cardTypeInt"    # I

    .line 274
    sget-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->UNKNOW_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    .line 275
    .local v0, "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->values()[Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    move-result-object v1

    .line 276
    .local v1, "cardTypes":[Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    if-eqz v1, :cond_1a

    .line 277
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    array-length v3, v1

    if-ge v2, v3, :cond_1a

    .line 278
    aget-object v3, v1, v2

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->getValue()I

    move-result v3

    if-ne v3, p0, :cond_17

    .line 279
    aget-object v0, v1, v2

    .line 280
    goto :goto_1a

    .line 277
    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 284
    .end local v2    # "i":I
    :cond_1a
    :goto_1a
    return-object v0
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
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

    .line 246
    const-class v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    return-object v0
.end method

.method public static blacklist values()[Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    .registers 1

    .line 246
    sget-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->$VALUES:[Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    invoke-virtual {v0}, [Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    return-object v0
.end method


# virtual methods
.method public blacklist getValue()I
    .registers 2

    .line 264
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->mValue:I

    return v0
.end method

.method public blacklist is4GCard()Z
    .registers 2

    .line 292
    sget-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_4G_UICC_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    if-eq p0, v0, :cond_b

    sget-object v0, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->NOT_CT_UICC_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    if-ne p0, v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method
