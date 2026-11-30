.class public final enum Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;
.super Ljava/lang/Enum;
.source "LogHandlerUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/log/handler/LogHandlerUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ICSFWLogLevel"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

.field public static final enum DISABLE:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

.field public static final enum MAC_ICS:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

.field public static final enum PHY_ICS:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;


# instance fields
.field private mID:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;
    .registers 3

    .line 376
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->DISABLE:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    sget-object v1, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->MAC_ICS:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    sget-object v2, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->PHY_ICS:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    filled-new-array {v0, v1, v2}, [Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 377
    new-instance v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    const/4 v1, 0x0

    const-string v2, "0"

    const-string v3, "DISABLE"

    invoke-direct {v0, v3, v1, v2}, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->DISABLE:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    new-instance v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    const/4 v1, 0x1

    const-string v2, "1"

    const-string v3, "MAC_ICS"

    invoke-direct {v0, v3, v1, v2}, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->MAC_ICS:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    new-instance v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    const/4 v1, 0x2

    const-string v2, "2"

    const-string v3, "PHY_ICS"

    invoke-direct {v0, v3, v1, v2}, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->PHY_ICS:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    .line 376
    invoke-static {}, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->$values()[Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    move-result-object v0

    sput-object v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->$VALUES:[Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .param p3, "logLevel"    # Ljava/lang/String;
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
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 379
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 380
    iput-object p3, p0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->mID:Ljava/lang/String;

    .line 381
    return-void
.end method

.method public static getICSFWLogLevelByID(Ljava/lang/String;)Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;
    .registers 2
    .param p0, "id"    # Ljava/lang/String;

    .line 389
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    packed-switch v0, :pswitch_data_36

    :cond_7
    goto :goto_26

    :pswitch_8
    const-string v0, "2"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    goto :goto_27

    :pswitch_12
    const-string v0, "1"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_27

    :pswitch_1c
    const-string v0, "0"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_27

    :goto_26
    const/4 v0, -0x1

    :goto_27
    packed-switch v0, :pswitch_data_40

    .line 397
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->DISABLE:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    return-object v0

    .line 395
    :pswitch_2d
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->PHY_ICS:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    return-object v0

    .line 393
    :pswitch_30
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->MAC_ICS:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    return-object v0

    .line 391
    :pswitch_33
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->DISABLE:Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    return-object v0

    :pswitch_data_36
    .packed-switch 0x30
        :pswitch_1c
        :pswitch_12
        :pswitch_8
    .end packed-switch

    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_33
        :pswitch_30
        :pswitch_2d
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;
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

    .line 376
    const-class v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    return-object v0
.end method

.method public static values()[Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;
    .registers 1

    .line 376
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->$VALUES:[Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    invoke-virtual {v0}, [Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    .line 403
    iget-object v0, p0, Lcom/log/handler/LogHandlerUtils$ICSFWLogLevel;->mID:Ljava/lang/String;

    return-object v0
.end method
