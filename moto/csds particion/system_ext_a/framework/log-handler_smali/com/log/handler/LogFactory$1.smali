.class synthetic Lcom/log/handler/LogFactory$1;
.super Ljava/lang/Object;
.source "LogFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/log/handler/LogFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$log$handler$LogHandlerUtils$LogType:[I

.field static final synthetic $SwitchMap$com$log$handler$LogHandlerUtils$OnlyCfgLogType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 65
    invoke-static {}, Lcom/log/handler/LogHandlerUtils$OnlyCfgLogType;->values()[Lcom/log/handler/LogHandlerUtils$OnlyCfgLogType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/log/handler/LogFactory$1;->$SwitchMap$com$log$handler$LogHandlerUtils$OnlyCfgLogType:[I

    .line 30
    invoke-static {}, Lcom/log/handler/LogHandlerUtils$LogType;->values()[Lcom/log/handler/LogHandlerUtils$LogType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/log/handler/LogFactory$1;->$SwitchMap$com$log$handler$LogHandlerUtils$LogType:[I

    :try_start_12
    sget-object v0, Lcom/log/handler/LogFactory$1;->$SwitchMap$com$log$handler$LogHandlerUtils$LogType:[I

    sget-object v1, Lcom/log/handler/LogHandlerUtils$LogType;->MOBILE_LOG:Lcom/log/handler/LogHandlerUtils$LogType;

    invoke-virtual {v1}, Lcom/log/handler/LogHandlerUtils$LogType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1e

    goto :goto_1f

    :catch_1e
    move-exception v0

    :goto_1f
    :try_start_1f
    sget-object v0, Lcom/log/handler/LogFactory$1;->$SwitchMap$com$log$handler$LogHandlerUtils$LogType:[I

    sget-object v1, Lcom/log/handler/LogHandlerUtils$LogType;->MODEM_LOG:Lcom/log/handler/LogHandlerUtils$LogType;

    invoke-virtual {v1}, Lcom/log/handler/LogHandlerUtils$LogType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_2a} :catch_2b

    goto :goto_2c

    :catch_2b
    move-exception v0

    :goto_2c
    :try_start_2c
    sget-object v0, Lcom/log/handler/LogFactory$1;->$SwitchMap$com$log$handler$LogHandlerUtils$LogType:[I

    sget-object v1, Lcom/log/handler/LogHandlerUtils$LogType;->NETWORK_LOG:Lcom/log/handler/LogHandlerUtils$LogType;

    invoke-virtual {v1}, Lcom/log/handler/LogHandlerUtils$LogType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_37
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2c .. :try_end_37} :catch_38

    goto :goto_39

    :catch_38
    move-exception v0

    :goto_39
    :try_start_39
    sget-object v0, Lcom/log/handler/LogFactory$1;->$SwitchMap$com$log$handler$LogHandlerUtils$LogType:[I

    sget-object v1, Lcom/log/handler/LogHandlerUtils$LogType;->CONNSYSFW_LOG:Lcom/log/handler/LogHandlerUtils$LogType;

    invoke-virtual {v1}, Lcom/log/handler/LogHandlerUtils$LogType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_44} :catch_45

    goto :goto_46

    :catch_45
    move-exception v0

    :goto_46
    :try_start_46
    sget-object v0, Lcom/log/handler/LogFactory$1;->$SwitchMap$com$log$handler$LogHandlerUtils$LogType:[I

    sget-object v1, Lcom/log/handler/LogHandlerUtils$LogType;->GPSHOST_LOG:Lcom/log/handler/LogHandlerUtils$LogType;

    invoke-virtual {v1}, Lcom/log/handler/LogHandlerUtils$LogType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_51
    .catch Ljava/lang/NoSuchFieldError; {:try_start_46 .. :try_end_51} :catch_52

    goto :goto_53

    :catch_52
    move-exception v0

    :goto_53
    :try_start_53
    sget-object v0, Lcom/log/handler/LogFactory$1;->$SwitchMap$com$log$handler$LogHandlerUtils$LogType:[I

    sget-object v1, Lcom/log/handler/LogHandlerUtils$LogType;->BTHOST_LOG:Lcom/log/handler/LogHandlerUtils$LogType;

    invoke-virtual {v1}, Lcom/log/handler/LogHandlerUtils$LogType;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_53 .. :try_end_5e} :catch_5f

    goto :goto_60

    :catch_5f
    move-exception v0

    :goto_60
    return-void
.end method
