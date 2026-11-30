.class public Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;
.super Ljava/lang/Object;
.source "OpTelephonyCustomizationUtils.java"


# static fields
.field static volatile blacklist sFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

.field private static final blacklist sOperatorFactoryInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 9

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->sOperatorFactoryInfoList:Ljava/util/List;

    .line 60
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->sFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    .line 63
    sget-object v1, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->sOperatorFactoryInfoList:Ljava/util/List;

    new-instance v2, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;

    const-string v3, "com.mediatek.op01.telephony.Op01TelephonyCustomizationFactory"

    const-string v4, "OP01"

    const-string v5, "OP01Telephony.jar"

    invoke-direct {v2, v5, v3, v0, v4}, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    sget-object v1, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->sOperatorFactoryInfoList:Ljava/util/List;

    new-instance v8, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;

    const-string v6, "OP09"

    const-string v7, "SEGC"

    const-string v3, "OP09CTelephony.jar"

    const-string v4, "com.mediatek.op09c.telephony.Op09CTelephonyCustomizationFactory"

    const/4 v5, 0x0

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    sget-object v1, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->sOperatorFactoryInfoList:Ljava/util/List;

    new-instance v2, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;

    const-string v3, "com.mediatek.op12.telephony.Op12TelephonyCustomizationFactory"

    const-string v4, "OP12"

    const-string v5, "OP12Telephony.jar"

    invoke-direct {v2, v5, v3, v0, v4}, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getOpFactory(Landroid/content/Context;)Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 84
    const-class v0, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    monitor-enter v0

    .line 85
    :try_start_3
    sget-object v1, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->sOperatorFactoryInfoList:Ljava/util/List;

    .line 87
    invoke-static {p0, v1}, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader;->loadFactory(Landroid/content/Context;Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    sput-object v1, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->sFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    .line 88
    sget-object v1, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->sFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    if-nez v1, :cond_18

    .line 89
    new-instance v1, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;-><init>()V

    sput-object v1, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->sFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    .line 91
    :cond_18
    sget-object v1, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->sFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    monitor-exit v0

    return-object v1

    .line 92
    :catchall_1c
    move-exception v1

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1c

    throw v1
.end method
