.class synthetic Lcom/log/handler/instance/MobileLog$1;
.super Ljava/lang/Object;
.source "MobileLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/log/handler/instance/MobileLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$log$handler$LogHandlerUtils$WiFiLogLevel:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 112
    invoke-static {}, Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;->values()[Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/log/handler/instance/MobileLog$1;->$SwitchMap$com$log$handler$LogHandlerUtils$WiFiLogLevel:[I

    :try_start_9
    sget-object v0, Lcom/log/handler/instance/MobileLog$1;->$SwitchMap$com$log$handler$LogHandlerUtils$WiFiLogLevel:[I

    sget-object v1, Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;->DEFAULT:Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;

    invoke-virtual {v1}, Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception v0

    :goto_16
    :try_start_16
    sget-object v0, Lcom/log/handler/instance/MobileLog$1;->$SwitchMap$com$log$handler$LogHandlerUtils$WiFiLogLevel:[I

    sget-object v1, Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;->MORE:Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;

    invoke-virtual {v1}, Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception v0

    :goto_23
    :try_start_23
    sget-object v0, Lcom/log/handler/instance/MobileLog$1;->$SwitchMap$com$log$handler$LogHandlerUtils$WiFiLogLevel:[I

    sget-object v1, Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;->EXTREME:Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;

    invoke-virtual {v1}, Lcom/log/handler/LogHandlerUtils$WiFiLogLevel;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_2e} :catch_2f

    goto :goto_30

    :catch_2f
    move-exception v0

    :goto_30
    return-void
.end method
