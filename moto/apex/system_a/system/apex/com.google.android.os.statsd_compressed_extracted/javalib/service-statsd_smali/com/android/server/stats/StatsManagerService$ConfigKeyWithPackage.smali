.class Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;
.super Ljava/lang/Object;
.source "StatsManagerService.java"


# instance fields
.field private final mConfigId:J

.field private final mConfigPackage:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;J)V
    .registers 4

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    iput-object p1, p0, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->mConfigPackage:Ljava/lang/String;

    .line 125
    iput-wide p2, p0, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->mConfigId:J

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 143
    instance-of v0, p1, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    .line 144
    check-cast p1, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;

    .line 145
    iget-object v0, p0, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->mConfigPackage:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->getConfigPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-wide v2, p0, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->mConfigId:J

    .line 146
    invoke-virtual {p1}, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->getConfigId()J

    move-result-wide p0

    cmp-long p0, v2, p0

    if-nez p0, :cond_1f

    const/4 p0, 0x1

    return p0

    :cond_1f
    return v1
.end method

.method public getConfigId()J
    .registers 3

    .line 133
    iget-wide v0, p0, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->mConfigId:J

    return-wide v0
.end method

.method public getConfigPackage()Ljava/lang/String;
    .registers 1

    .line 129
    iget-object p0, p0, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->mConfigPackage:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 138
    iget-object v0, p0, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->mConfigPackage:Ljava/lang/String;

    iget-wide v1, p0, Lcom/android/server/stats/StatsManagerService$ConfigKeyWithPackage;->mConfigId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
