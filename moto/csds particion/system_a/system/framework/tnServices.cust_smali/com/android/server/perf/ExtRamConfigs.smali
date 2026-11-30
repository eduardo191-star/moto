.class public Lcom/android/server/perf/ExtRamConfigs;
.super Ljava/lang/Object;
.source "ExtRamConfigs.java"


# static fields
.field public static final DEFAULT_MEMCG_CONFIGS:Ljava/lang/String; = "4 600 600 80 50 0 400 400 80 20 0 200 200 80 0 0 100 100 0 0 0"

.field public static final DEFAULT_WATERMARK:Ljava/lang/String; = "0 1000 1100 100"

.field public static final MOTO_SWAP_CONFIG_FOR_12GB:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOTO_SWAP_CONFIG_FOR_16GB:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOTO_SWAP_CONFIG_FOR_24GB:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOTO_SWAP_CONFIG_FOR_2GB:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOTO_SWAP_CONFIG_FOR_3GB:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOTO_SWAP_CONFIG_FOR_4GB:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOTO_SWAP_CONFIG_FOR_6GB:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOTO_SWAP_CONFIG_FOR_8GB:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final QUOTA_10G:J = 0x280000000L

.field public static final QUOTA_1G:J = 0x40000000L

.field public static final ZRAM_WB_CONFIG_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final ZRAM_WB_SIZE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_2GB:Ljava/util/Map;

    .line 21
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_2GB:Ljava/util/Map;

    const-string v1, "1024M"

    const-string v2, "0 300 400 100,4 600 600 80 10 0 400 400 80 0 0 200 200 80 0 0 100 100 0 0 0"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_2GB:Ljava/util/Map;

    const-string v3, "2048M"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_2GB:Ljava/util/Map;

    const-string v4, "4096M"

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_3GB:Ljava/util/Map;

    .line 28
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_3GB:Ljava/util/Map;

    const-string v2, "0 1000 1100 100,4 600 600 80 50 0 400 400 80 20 0 200 200 80 0 0 100 100 0 0 0"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_3GB:Ljava/util/Map;

    const-string v5, "3096M"

    invoke-interface {v0, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_4GB:Ljava/util/Map;

    .line 34
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_4GB:Ljava/util/Map;

    const-string v5, "0 500 600 100,4 600 600 80 10 0 400 400 80 0 0 200 200 80 0 0 100 100 0 0 0"

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_4GB:Ljava/util/Map;

    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_4GB:Ljava/util/Map;

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_4GB:Ljava/util/Map;

    const-string v1, "8192M"

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_6GB:Ljava/util/Map;

    .line 42
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_6GB:Ljava/util/Map;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_6GB:Ljava/util/Map;

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_6GB:Ljava/util/Map;

    const-string v2, "0 1200 1300 100,4 600 600 80 50 0 400 400 80 20 0 200 200 80 0 0 100 100 0 0 0"

    const-string v5, "6144M"

    invoke-interface {v0, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_8GB:Ljava/util/Map;

    .line 49
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_8GB:Ljava/util/Map;

    const-string v2, "0 600 700 100,4 600 600 80 10 0 400 400 80 0 0 200 200 80 0 0 100 100 0 0 0"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_8GB:Ljava/util/Map;

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_8GB:Ljava/util/Map;

    invoke-interface {v0, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_8GB:Ljava/util/Map;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_8GB:Ljava/util/Map;

    const-string v3, "16384M"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_12GB:Ljava/util/Map;

    .line 58
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_12GB:Ljava/util/Map;

    const-string v2, "0 1500 1600 100,4 600 600 80 0 0 400 400 80 0 0 200 200 80 0 0 100 100 0 0 0"

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_12GB:Ljava/util/Map;

    invoke-interface {v0, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_12GB:Ljava/util/Map;

    const-string v5, "0 1500 1600 100,4 600 600 80 50 0 400 400 80 20 0 200 200 80 0 0 100 100 0 0 0"

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_12GB:Ljava/util/Map;

    const-string v6, "12288M"

    const-string v7, "0 2000 2100 100,4 600 600 80 50 0 400 400 80 20 0 200 200 80 0 0 100 100 0 0 0"

    invoke-interface {v0, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_16GB:Ljava/util/Map;

    .line 66
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_16GB:Ljava/util/Map;

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_16GB:Ljava/util/Map;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_16GB:Ljava/util/Map;

    invoke-interface {v0, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_16GB:Ljava/util/Map;

    invoke-interface {v0, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_24GB:Ljava/util/Map;

    .line 74
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_24GB:Ljava/util/Map;

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_24GB:Ljava/util/Map;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_24GB:Ljava/util/Map;

    invoke-interface {v0, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_24GB:Ljava/util/Map;

    const-string v1, "24576M"

    invoke-interface {v0, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    .line 82
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    sget-object v1, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_2GB:Ljava/util/Map;

    const-string v2, "2GB"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    sget-object v1, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_3GB:Ljava/util/Map;

    const-string v3, "3GB"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    sget-object v1, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_4GB:Ljava/util/Map;

    const-string v4, "4GB"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    sget-object v1, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_6GB:Ljava/util/Map;

    const-string v5, "6GB"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    sget-object v1, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_8GB:Ljava/util/Map;

    const-string v6, "8GB"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    sget-object v1, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_12GB:Ljava/util/Map;

    const-string v7, "12GB"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    sget-object v1, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_16GB:Ljava/util/Map;

    const-string v8, "16GB"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    sget-object v1, Lcom/android/server/perf/ExtRamConfigs;->MOTO_SWAP_CONFIG_FOR_24GB:Ljava/util/Map;

    const-string v9, "24GB"

    invoke-interface {v0, v9, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_SIZE_MAP:Ljava/util/Map;

    .line 94
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_SIZE_MAP:Ljava/util/Map;

    const-string v1, "1024M,2048M"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_SIZE_MAP:Ljava/util/Map;

    const-string v1, "1024M,3096M"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_SIZE_MAP:Ljava/util/Map;

    const-string v1, "1024M,2048M,4096M"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_SIZE_MAP:Ljava/util/Map;

    const-string v1, "2048M,4096M,6144M"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_SIZE_MAP:Ljava/util/Map;

    const-string v1, "2048M,4096M,6144M,8192M"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_SIZE_MAP:Ljava/util/Map;

    const-string v1, "4096M,6144M,8192M,12288M"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_SIZE_MAP:Ljava/util/Map;

    const-string v1, "4096M,8192M,12288M,16384M"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_SIZE_MAP:Ljava/util/Map;

    const-string v1, "4096M,8192M,12288M,24576M"

    invoke-interface {v0, v9, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAvailableZramWbSizes(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "ramSize"    # Ljava/lang/String;

    .line 131
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_SIZE_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public static getMotoSwapMemcgConfigs(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "ramSize"    # Ljava/lang/String;
    .param p1, "zramWbSize"    # Ljava/lang/String;

    .line 118
    if-eqz p0, :cond_20

    if-eqz p1, :cond_20

    .line 119
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 120
    .local v0, "configs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v0, :cond_20

    .line 121
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 122
    .local v1, "config":Ljava/lang/String;
    if-eqz v1, :cond_20

    .line 123
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v2, v2, v3

    return-object v2

    .line 127
    .end local v0    # "configs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v1    # "config":Ljava/lang/String;
    :cond_20
    const-string v0, "4 600 600 80 50 0 400 400 80 20 0 200 200 80 0 0 100 100 0 0 0"

    return-object v0
.end method

.method public static getMotoSwapWatermarks(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "ramSize"    # Ljava/lang/String;
    .param p1, "zramWbSize"    # Ljava/lang/String;

    .line 105
    if-eqz p0, :cond_20

    if-eqz p1, :cond_20

    .line 106
    sget-object v0, Lcom/android/server/perf/ExtRamConfigs;->ZRAM_WB_CONFIG_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 107
    .local v0, "configs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v0, :cond_20

    .line 108
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 109
    .local v1, "config":Ljava/lang/String;
    if-eqz v1, :cond_20

    .line 110
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    return-object v2

    .line 114
    .end local v0    # "configs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v1    # "config":Ljava/lang/String;
    :cond_20
    const-string v0, "0 1000 1100 100"

    return-object v0
.end method
