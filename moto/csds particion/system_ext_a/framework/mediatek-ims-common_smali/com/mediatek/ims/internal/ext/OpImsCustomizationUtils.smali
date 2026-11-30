.class public Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;
.super Ljava/lang/Object;
.source "OpImsCustomizationUtils.java"


# static fields
.field static blacklist sFactory:Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;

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
    .registers 6

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->sOperatorFactoryInfoList:Ljava/util/List;

    .line 19
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->sFactory:Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;

    .line 23
    sget-object v1, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->sOperatorFactoryInfoList:Ljava/util/List;

    new-instance v2, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;

    const-string v3, "com.mediatek.op18.ims.Op18ImsCustomizationFactory"

    const-string v4, "OP18"

    const-string v5, "OP18Ims.jar"

    invoke-direct {v2, v5, v3, v0, v4}, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 28
    sget-object v1, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->sOperatorFactoryInfoList:Ljava/util/List;

    new-instance v2, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;

    const-string v3, "com.mediatek.op15.ims.Op15ImsCustomizationFactory"

    const-string v4, "OP15"

    const-string v5, "OP15Ims.jar"

    invoke-direct {v2, v5, v3, v0, v4}, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 33
    sget-object v1, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->sOperatorFactoryInfoList:Ljava/util/List;

    new-instance v2, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;

    const-string v3, "com.mediatek.op236.ims.Op236ImsCustomizationFactory"

    const-string v4, "OP236"

    const-string v5, "OP236Ims.jar"

    invoke-direct {v2, v5, v3, v0, v4}, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader$OperatorFactoryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized blacklist getOpFactory(Landroid/content/Context;)Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;

    monitor-enter v0

    .line 46
    :try_start_3
    sget-object v1, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->sOperatorFactoryInfoList:Ljava/util/List;

    .line 47
    invoke-static {p0, v1}, Lcom/mediatek/common/util/OperatorCustomizationFactoryLoader;->loadFactory(Landroid/content/Context;Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;

    sput-object v1, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->sFactory:Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;

    .line 48
    sget-object v1, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->sFactory:Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;

    if-nez v1, :cond_18

    .line 49
    new-instance v1, Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;

    invoke-direct {v1}, Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;-><init>()V

    sput-object v1, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->sFactory:Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;

    .line 51
    :cond_18
    sget-object v1, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->sFactory:Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_1c

    monitor-exit v0

    return-object v1

    .line 45
    .end local p0    # "context":Landroid/content/Context;
    :catchall_1c
    move-exception p0

    monitor-exit v0

    throw p0
.end method
