.class public final enum Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;
.super Ljava/lang/Enum;
.source "LogHandlerUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/log/handler/LogHandlerUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BTFWLogLevel"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

.field public static final enum DEBUG:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

.field public static final enum LOW_POWER:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

.field public static final enum OFF:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

.field public static final enum SQC:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;


# instance fields
.field private mID:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;
    .registers 4

    .line 339
    sget-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->OFF:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    sget-object v1, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->LOW_POWER:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    sget-object v2, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->SQC:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    sget-object v3, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->DEBUG:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    filled-new-array {v0, v1, v2, v3}, [Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 340
    new-instance v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    const/4 v1, 0x0

    const-string v2, "0"

    const-string v3, "OFF"

    invoke-direct {v0, v3, v1, v2}, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->OFF:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    new-instance v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    const/4 v1, 0x1

    const-string v2, "1"

    const-string v3, "LOW_POWER"

    invoke-direct {v0, v3, v1, v2}, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->LOW_POWER:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    new-instance v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    const/4 v1, 0x2

    const-string v2, "2"

    const-string v3, "SQC"

    invoke-direct {v0, v3, v1, v2}, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->SQC:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    new-instance v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    const/4 v1, 0x3

    const-string v2, "3"

    const-string v3, "DEBUG"

    invoke-direct {v0, v3, v1, v2}, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->DEBUG:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    .line 339
    invoke-static {}, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->$values()[Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    move-result-object v0

    sput-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->$VALUES:[Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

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

    .line 343
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 344
    iput-object p3, p0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->mID:Ljava/lang/String;

    .line 345
    return-void
.end method

.method public static getBTFWLogLevelByID(Ljava/lang/String;)Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;
    .registers 2
    .param p0, "id"    # Ljava/lang/String;

    .line 353
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    packed-switch v0, :pswitch_data_44

    :cond_7
    goto :goto_30

    :pswitch_8
    const-string v0, "3"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x3

    goto :goto_31

    :pswitch_12
    const-string v0, "2"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    goto :goto_31

    :pswitch_1c
    const-string v0, "1"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_31

    :pswitch_26
    const-string v0, "0"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_31

    :goto_30
    const/4 v0, -0x1

    :goto_31
    packed-switch v0, :pswitch_data_50

    .line 363
    sget-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->SQC:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    return-object v0

    .line 361
    :pswitch_37
    sget-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->DEBUG:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    return-object v0

    .line 359
    :pswitch_3a
    sget-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->SQC:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    return-object v0

    .line 357
    :pswitch_3d
    sget-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->LOW_POWER:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    return-object v0

    .line 355
    :pswitch_40
    sget-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->OFF:Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    return-object v0

    nop

    :pswitch_data_44
    .packed-switch 0x30
        :pswitch_26
        :pswitch_1c
        :pswitch_12
        :pswitch_8
    .end packed-switch

    :pswitch_data_50
    .packed-switch 0x0
        :pswitch_40
        :pswitch_3d
        :pswitch_3a
        :pswitch_37
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;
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

    .line 339
    const-class v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    return-object v0
.end method

.method public static values()[Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;
    .registers 1

    .line 339
    sget-object v0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->$VALUES:[Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    invoke-virtual {v0}, [Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    .line 369
    iget-object v0, p0, Lcom/log/handler/LogHandlerUtils$BTFWLogLevel;->mID:Ljava/lang/String;

    return-object v0
.end method
