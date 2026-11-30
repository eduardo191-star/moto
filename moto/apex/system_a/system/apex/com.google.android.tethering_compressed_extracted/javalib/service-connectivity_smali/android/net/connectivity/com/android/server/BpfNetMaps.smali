.class public Landroid/net/connectivity/com/android/server/BpfNetMaps;
.super Ljava/lang/Object;
.source "BpfNetMaps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;
    }
.end annotation


# static fields
.field private static final PERMISSION_LIST:Ljava/util/List;

.field private static sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private static sCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private static final sCurrentStatsMapConfigLock:Ljava/lang/Object;

.field private static sDataSaverEnabledMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private static sIngressDiscardMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private static sInitialized:Z

.field private static sL4sEnabledMap:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

.field private static sLocalNetAccessMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private static sLocalNetBlockedUidMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private static sPermissionMapUidMigrationEnabled:Z

.field private static sPermissionPropagationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

.field private static sUidMigrationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

.field private static sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private static sUidPermissionChunkMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private static sUidPermissionMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private static final sUidRulesConfigBpfMapLock:Ljava/lang/Object;


# instance fields
.field private final mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

.field private final mInterfaceTracker:Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;


# direct methods
.method public static synthetic $r8$lambda$07HKRswS10DzGV6mk8aFtIUNuFE(JLjava/util/Set;Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/android/net/UidOwnerValue;)V
    .registers 7

    if-nez p4, :cond_a

    .line 924
    const-string p0, "BpfNetMaps"

    const-string p1, "sUidOwnerMap entry was deleted while holding a lock"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 926
    :cond_a
    iget-wide v0, p4, Landroid/net/connectivity/android/net/UidOwnerValue;->rule:J

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-eqz p0, :cond_1c

    .line 927
    iget p0, p3, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1c
    return-void
.end method

.method public static synthetic $r8$lambda$0i2q4CtW7Zx1m4vzQrlw-ZwWZms(Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 0
    return-object p1
.end method

.method public static synthetic $r8$lambda$6ELrw2P_-WmahwCouXoiPu5J8uc(Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 1261
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->getChunkId(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$DnokAaYN6JQQg0aokWlXg2Ls5SU(Ljava/util/Set;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 3

    .line 1819
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$FbXsRdfsh2gag3odOZd1FJz8ui0(Landroid/net/connectivity/com/android/server/BpfNetMaps;Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->lambda$dump$18(Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FydEO9BREcfEwM6Zd_uJfKFstf8(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;)V
    .registers 11

    const/4 v0, 0x0

    move v1, v0

    .line 1432
    :goto_2
    iget-object v2, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->val:[J

    array-length v3, v2

    if-ge v1, v3, :cond_33

    .line 1434
    aget-wide v2, v2, v1

    move v4, v0

    :goto_a
    const-wide/16 v5, 0x0

    cmp-long v5, v2, v5

    if-eqz v5, :cond_30

    const-wide/16 v5, 0x7

    and-long/2addr v5, v2

    long-to-int v5, v5

    if-lez v5, :cond_2b

    .line 1438
    iget v6, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    mul-int/lit16 v6, v6, 0xa80

    mul-int/lit8 v7, v1, 0x15

    add-int/2addr v6, v7

    div-int/lit8 v7, v4, 0x3

    add-int/2addr v6, v7

    .line 1440
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p0, v6, v5}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2b
    const/4 v5, 0x3

    ushr-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x3

    goto :goto_a

    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_33
    return-void
.end method

.method public static synthetic $r8$lambda$G8VWSEqu0yfjCPuiPoE1KnoD-R0(Landroid/net/connectivity/com/android/net/module/util/Struct$U32;Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;)Ljava/lang/String;
    .registers 4

    .line 2010
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;->val:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$IYhZxXA-vsVXUn6VTzFJhX30Sec(Ljava/util/function/Predicate;Landroid/util/SparseIntArray;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 4

    .line 1421
    invoke-interface {p0, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    .line 1422
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Landroid/util/SparseIntArray;->put(II)V

    :cond_e
    return-void
.end method

.method public static synthetic $r8$lambda$Ke63Ri-0SCW30HeoEpSlLd6gcbQ(Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 0
    return-object p0
.end method

.method public static synthetic $r8$lambda$LkGwPZsaztRzbc28h4U7Q0OCaFg(ILjava/lang/Integer;)Z
    .registers 3

    .line 1408
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v0, 0x186a0

    div-int/2addr p1, v0

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$T8_FtPErXz32wnJwbRxJD0kN3zg(Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 0
    return-object p0
.end method

.method public static synthetic $r8$lambda$TZs97hMM_UJOQ2gkrqbBEjg6hh0(Landroid/net/connectivity/com/android/net/module/util/Struct$S64;Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;)Ljava/lang/String;
    .registers 5

    .line 1986
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cookie="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;->val:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " tag=0x"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p1, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;->tag:J

    .line 1987
    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " uid="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;->uid:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Z5ktVkvQVox1QMFWAdJaeAzvuIQ(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/android/net/UidOwnerValue;)Ljava/lang/String;
    .registers 6

    .line 1991
    iget-wide v0, p1, Landroid/net/connectivity/android/net/UidOwnerValue;->rule:J

    const-wide/16 v2, 0x80

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const-string v1, " "

    if-eqz v0, :cond_30

    .line 1993
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Landroid/net/connectivity/android/net/UidOwnerValue;->rule:J

    invoke-static {v2, v3}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->matchToString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/net/connectivity/android/net/UidOwnerValue;->iif:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1995
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p0, p1, Landroid/net/connectivity/android/net/UidOwnerValue;->rule:J

    invoke-static {p0, p1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->matchToString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ct3yfMmE4WJilqww457Q5DX1_4M(Ljava/util/Set;Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    .registers 3

    .line 1811
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$eNog0dDP9ZD4sTp6AWNdXeB1iIQ(ILjava/lang/Integer;)Z
    .registers 3

    .line 1385
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v0, 0x186a0

    rem-int/2addr p1, v0

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$k8iL1S_jfTHDynaUUBJtQ1Zf1mc(Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 0
    return-object p1
.end method

.method public static synthetic $r8$lambda$sNoOXbn8tSzeIRaTX9ToDx_RA0g(Landroid/net/connectivity/com/android/server/BpfNetMaps;Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/net/module/util/Struct$U8;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->lambda$dump$17(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/net/module/util/Struct$U8;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tWfxR2L_sI07_JI4DFfbOdtp50w(Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 1174
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wMLYwinBwgiWCyvULjoKviNvbxc(Landroid/net/connectivity/com/android/server/BpfNetMaps;Landroid/net/connectivity/android/util/IndentingPrintWriter;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->lambda$dumpUidPermissionChunkMap$14(Landroid/net/connectivity/android/util/IndentingPrintWriter;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wXUOuCDF9zp02FTCbtRbUtgcDkM(Ljava/util/Set;JLjava/util/Set;Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/android/net/UidOwnerValue;)V
    .registers 8

    if-nez p5, :cond_a

    .line 859
    const-string p0, "BpfNetMaps"

    const-string p1, "sUidOwnerMap entry was deleted while holding a lock"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 860
    :cond_a
    iget v0, p4, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    iget-wide v0, p5, Landroid/net/connectivity/android/net/UidOwnerValue;->rule:J

    and-long p0, v0, p1

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-eqz p0, :cond_29

    .line 861
    iget p0, p4, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_29
    return-void
.end method

.method public static synthetic $r8$lambda$xRjqA8XLAmQBdHbtEw2Q2_CT5ZU(Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;)Ljava/lang/String;
    .registers 4

    .line 2006
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;->val:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 144
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 145
    const-string v0, "service-connectivity"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    :cond_b
    const/4 v0, 0x0

    .line 153
    sput-boolean v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sInitialized:Z

    .line 158
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidRulesConfigBpfMapLock:Ljava/lang/Object;

    .line 163
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sCurrentStatsMapConfigLock:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 171
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 173
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 174
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 175
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionChunkMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 176
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 178
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sDataSaverEnabledMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 179
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionPropagationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    .line 180
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidMigrationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    .line 181
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sIngressDiscardMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 183
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetAccessMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 184
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetBlockedUidMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 185
    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sL4sEnabledMap:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    const/4 v1, 0x3

    .line 187
    new-array v1, v1, [Landroid/util/Pair;

    const/4 v2, 0x4

    .line 188
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "PERMISSION_INTERNET"

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    const/16 v2, 0x8

    .line 189
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "PERMISSION_UPDATE_DEVICE_STATS"

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 190
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "PERMISSION_ACCESS_LOCAL_NETWORK"

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 187
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->PERMISSION_LIST:Ljava/util/List;

    .line 193
    sput-boolean v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionMapUidMigrationEnabled:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;)V
    .registers 5

    .line 681
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 682
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 683
    invoke-static {p1, p3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->ensureInitialized(Landroid/content/Context;Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;)V

    .line 684
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 685
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    .line 686
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mInterfaceTracker:Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;)V
    .registers 5

    .line 676
    new-instance v0, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, v0, p3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;-><init>(Landroid/content/Context;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;)V
    .registers 4

    const/4 v0, 0x0

    .line 669
    invoke-direct {p0, p1, v0, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;-><init>(Landroid/content/Context;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;)V

    .line 671
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    if-eqz p0, :cond_b

    return-void

    :cond_b
    const-string p0, "BpfNetMaps need to use netd before T"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private addRule(IJILjava/lang/String;)V
    .registers 11

    const-wide/16 v0, 0x80

    cmp-long p0, p2, v0

    if-eqz p0, :cond_13

    if-nez p4, :cond_9

    goto :goto_13

    .line 748
    :cond_9
    new-instance p0, Landroid/os/ServiceSpecificException;

    sget p1, Landroid/system/OsConstants;->EINVAL:I

    const-string p2, "Non-interface match must have zero interface index"

    invoke-direct {p0, p1, p2}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p0

    .line 753
    :cond_13
    :goto_13
    :try_start_13
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    monitor-enter v0
    :try_end_16
    .catch Landroid/system/ErrnoException; {:try_start_13 .. :try_end_16} :catch_48

    .line 754
    :try_start_16
    sget-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/UidOwnerValue;

    if-eqz v1, :cond_35

    .line 758
    new-instance v2, Landroid/net/connectivity/android/net/UidOwnerValue;

    if-nez p0, :cond_2a

    goto :goto_2c

    .line 759
    :cond_2a
    iget p4, v1, Landroid/net/connectivity/android/net/UidOwnerValue;->iif:I

    :goto_2c
    iget-wide v3, v1, Landroid/net/connectivity/android/net/UidOwnerValue;->rule:J

    or-long/2addr p2, v3

    invoke-direct {v2, p4, p2, p3}, Landroid/net/connectivity/android/net/UidOwnerValue;-><init>(IJ)V

    goto :goto_3a

    :catchall_33
    move-exception p0

    goto :goto_46

    .line 763
    :cond_35
    new-instance v2, Landroid/net/connectivity/android/net/UidOwnerValue;

    invoke-direct {v2, p4, p2, p3}, Landroid/net/connectivity/android/net/UidOwnerValue;-><init>(IJ)V

    .line 768
    :goto_3a
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance p2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {p0, p2, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V

    .line 769
    monitor-exit v0

    return-void

    :goto_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_16 .. :try_end_47} :catchall_33

    :try_start_47
    throw p0
    :try_end_48
    .catch Landroid/system/ErrnoException; {:try_start_47 .. :try_end_48} :catch_48

    :catch_48
    move-exception p0

    .line 771
    new-instance p1, Landroid/os/ServiceSpecificException;

    iget p2, p0, Landroid/system/ErrnoException;->errno:I

    const-string p3, " failed to add rule: "

    iget p0, p0, Landroid/system/ErrnoException;->errno:I

    .line 772
    invoke-static {p0}, Landroid/system/Os;->strerror(I)Ljava/lang/String;

    move-result-object p0

    .line 771
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 772
    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method private addRule(IJLjava/lang/String;)V
    .registers 11

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    move-object v5, p4

    .line 777
    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->addRule(IJILjava/lang/String;)V

    return-void
.end method

.method private asSet([I)Ljava/util/Set;
    .registers 5

    .line 822
    new-instance p0, Landroid/util/ArraySet;

    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    .line 823
    array-length v0, p1

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_15

    aget v2, p1, v1

    .line 824
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_15
    return-object p0
.end method

.method private convertToChunkPermission(I)I
    .registers 3

    .line 0
    and-int/lit8 p0, p1, 0x1

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_d

    or-int/lit8 p0, p0, 0x2

    :cond_d
    and-int/lit8 p1, p1, 0x4

    if-nez p1, :cond_13

    or-int/lit8 p0, p0, 0x4

    :cond_13
    return p0
.end method

.method private convertToTrafficPermission(I)I
    .registers 3

    .line 0
    and-int/lit8 p0, p1, 0x1

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_d

    or-int/lit8 p0, p0, 0x8

    :cond_d
    and-int/lit8 p1, p1, 0x4

    if-nez p1, :cond_13

    or-int/lit8 p0, p0, 0x4

    :cond_13
    return p0
.end method

.method private dumpCurrentStatsMapConfig(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 6

    .line 1898
    const-string p0, "current statsMap configuration: "

    :try_start_2
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v1, Landroid/net/connectivity/android/net/BpfNetMapsConstants;->CURRENT_STATS_MAP_CONFIGURATION_KEY:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-interface {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    iget-wide v0, v0, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;->val:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_19

    .line 1900
    const-string v2, "SELECT_MAP_A"

    goto :goto_1b

    :catch_17
    move-exception p0

    goto :goto_33

    :cond_19
    const-string v2, "SELECT_MAP_B"

    .line 1901
    :goto_1b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_32
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_32} :catch_17

    return-void

    .line 1903
    :goto_33
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Falied to read current statsMap configuration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private dumpDataSaverConfig(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 1909
    const-string p0, "sDataSaverEnabledMap: "

    :try_start_2
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sDataSaverEnabledMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v1, Landroid/net/connectivity/android/net/BpfNetMapsConstants;->DATA_SAVER_ENABLED_KEY:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-interface {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;

    iget-short v0, v0, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;->val:S

    .line 1911
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v0, :cond_17

    const/4 p0, 0x1

    goto :goto_18

    :cond_17
    const/4 p0, 0x0

    :goto_18
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_22
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_22} :catch_23

    return-void

    :catch_23
    move-exception p0

    .line 1913
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to read data saver configuration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private dumpOwnerMatchConfig(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 5

    .line 1889
    const-string p0, "current ownerMatch configuration: "

    :try_start_2
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v1, Landroid/net/connectivity/android/net/BpfNetMapsConstants;->UID_RULES_CONFIGURATION_KEY:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-interface {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    iget-wide v0, v0, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;->val:J

    .line 1890
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->matchToString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_29
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_29} :catch_2a

    return-void

    :catch_2a
    move-exception p0

    .line 1892
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to read ownerMatch configuration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private dumpPermissionPropagationConfig(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 1920
    const-string p0, "sPermissionPropagationEnabledMap: "

    :try_start_2
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionPropagationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->get()Z

    move-result v0

    .line 1921
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_17
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p0

    .line 1923
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to read permission propagation configuration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private dumpUidMigrationConfig(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 1930
    const-string p0, "sUidMigrationEnabledBpfBoolean: "

    :try_start_2
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidMigrationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->get()Z

    move-result v0

    .line 1931
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_17
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p0

    .line 1933
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to read uid migration enabled map: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private dumpUidPermissionChunkMap(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 1939
    const-string v0, "sUidPermissionChunkMap:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1940
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 1942
    :try_start_8
    new-instance v0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda22;-><init>(Landroid/net/connectivity/com/android/server/BpfNetMaps;Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->forEachUidPermission(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V
    :try_end_10
    .catch Landroid/system/ErrnoException; {:try_start_8 .. :try_end_10} :catch_11

    goto :goto_23

    :catch_11
    move-exception p0

    .line 1946
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to read uid permission chunk map: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1948
    :goto_23
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void
.end method

.method private static declared-synchronized ensureInitialized(Landroid/content/Context;Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;)V
    .registers 3

    const-class p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;

    monitor-enter p0

    .line 571
    :try_start_3
    sget-boolean v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sInitialized:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_19

    if-eqz v0, :cond_9

    monitor-exit p0

    return-void

    .line 572
    :cond_9
    :try_start_9
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->isPermissionMapUidMigrationEnabled()Z

    move-result v0

    sput-boolean v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionMapUidMigrationEnabled:Z

    .line 573
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 574
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->initBpfMaps(Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;)V

    goto :goto_1b

    :catchall_19
    move-exception p1

    goto :goto_20

    :cond_1b
    :goto_1b
    const/4 p1, 0x1

    .line 576
    sput-boolean p1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sInitialized:Z
    :try_end_1e
    .catchall {:try_start_9 .. :try_end_1e} :catchall_19

    .line 577
    monitor-exit p0

    return-void

    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_19

    throw p1
.end method

.method private forEachUidPermission(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V
    .registers 3

    .line 1431
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionChunkMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda14;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda14;-><init>(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    invoke-interface {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->forEach(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    return-void
.end method

.method private getAppidPermissionCount()I
    .registers 3

    .line 1818
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 1819
    new-instance v1, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->forEachUidPermission(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    .line 1820
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result p0

    return p0
.end method

.method private static getConfigurationMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 3

    .line 325
    :try_start_0
    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_configuration_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;->getSingleton(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;

    move-result-object v0
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 328
    const-string v1, "Cannot open netd configuration map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getCookieTagMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 4

    .line 366
    :try_start_0
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-string v1, "/sys/fs/bpf/netd_shared/map_netd_cookie_tag_map"

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    const-class v3, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;

    invoke-direct {v0, v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_b} :catch_c

    return-object v0

    :catch_c
    move-exception v0

    .line 369
    const-string v1, "Cannot open cookie tag map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getDataSaverEnabledMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 3

    .line 376
    :try_start_0
    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_data_saver_enabled_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;->getSingleton(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;

    move-result-object v0
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 379
    const-string v1, "Cannot open data saver enabled map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getIngressDiscardMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 3

    .line 386
    :try_start_0
    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_ingress_discard_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;->getSingleton(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;

    move-result-object v0
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 389
    const-string v1, "Cannot open ingress discard map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getL4sEnabledMap()Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;
    .registers 3

    .line 435
    :try_start_0
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    const-string v1, "/sys/fs/bpf/netd_shared/map_netd_l4s_accecn_enabled_map"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;-><init>(Ljava/lang/String;Z)V
    :try_end_8
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v0

    :catch_9
    move-exception v0

    .line 437
    const-string v1, "Cannot open l4s_accecn_ map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getLocalNetAccessMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 3

    .line 425
    :try_start_0
    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_local_net_access_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;->getSingleton(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;

    move-result-object v0
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 428
    const-string v1, "Cannot open local_net_access map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getLocalNetBlockedUidMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 3

    .line 396
    :try_start_0
    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_local_net_blocked_uid_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;->getSingleton(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;

    move-result-object v0
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 399
    const-string v1, "Cannot open local_net_blocked_uid map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private getMapSize(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)I
    .registers 3

    .line 1810
    new-instance p0, Landroid/util/ArraySet;

    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    .line 1811
    new-instance v0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda4;-><init>(Ljava/util/Set;)V

    invoke-interface {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->forEach(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    .line 1812
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    return p0
.end method

.method private static getPermissionPropagationEnabledBpfBoolean()Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;
    .registers 3

    .line 415
    :try_start_0
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    const-string v1, "/sys/fs/bpf/netd_shared/map_netd_permission_propagation_enabled_map"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;-><init>(Ljava/lang/String;Z)V
    :try_end_8
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v0

    :catch_9
    move-exception v0

    .line 418
    const-string v1, "Cannot open permission propagation enabled map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getUidMigrationEnabledBpfBoolean()Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;
    .registers 3

    .line 406
    :try_start_0
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    const-string v1, "/sys/fs/bpf/netd_shared/map_netd_uid_migration_enabled_map"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;-><init>(Ljava/lang/String;Z)V
    :try_end_8
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v0

    :catch_9
    move-exception v0

    .line 408
    const-string v1, "Cannot open uid migration enabled map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getUidOwnerMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 3

    .line 335
    :try_start_0
    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_uid_owner_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v2, Landroid/net/connectivity/android/net/UidOwnerValue;

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;->getSingleton(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;

    move-result-object v0
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 338
    const-string v1, "Cannot open uid owner map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getUidPermissionChunkMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 3

    .line 355
    :try_start_0
    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_uid_permission_chunk_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;->getSingleton(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;

    move-result-object v0
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 358
    const-string v1, "Cannot open uid permission chunk map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getUidPermissionMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 3

    .line 345
    :try_start_0
    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_uid_permission_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;->getSingleton(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;

    move-result-object v0
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 348
    const-string v1, "Cannot open uid permission map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private getUidsMatchEnabled(I)Ljava/util/Set;
    .registers 6

    .line 919
    invoke-static {p1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->getMatchByFirewallChain(I)J

    move-result-wide p0

    .line 920
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 921
    sget-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    monitor-enter v1

    .line 922
    :try_start_c
    sget-object v2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v3, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda10;

    invoke-direct {v3, p0, p1, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda10;-><init>(JLjava/util/Set;)V

    invoke-interface {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->forEach(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    .line 931
    monitor-exit v1

    return-object v0

    :catchall_18
    move-exception p0

    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_c .. :try_end_1a} :catchall_18

    throw p0
.end method

.method private groupPermissionsIdsBy(Landroid/util/SparseIntArray;Ljava/util/function/BiFunction;Ljava/util/function/BiFunction;)Landroid/util/ArrayMap;
    .registers 9

    .line 1354
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    const/4 v0, 0x0

    .line 1355
    :goto_6
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_49

    .line 1356
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v1

    .line 1357
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    .line 1358
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p2, v3, v4}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 1360
    invoke-virtual {p0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/ArraySet;

    if-nez v4, :cond_35

    .line 1362
    new-instance v4, Landroid/util/ArraySet;

    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    .line 1363
    invoke-virtual {p0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1365
    :cond_35
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p3, v1, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v4, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_49
    return-object p0
.end method

.method private static initBpfMaps(Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;)V
    .registers 6

    .line 443
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_a

    .line 444
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getConfigurationMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 447
    :cond_a
    :try_start_a
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v1, Landroid/net/connectivity/android/net/BpfNetMapsConstants;->UID_RULES_CONFIGURATION_KEY:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    const-wide/16 v3, 0x0

    invoke-direct {v2, v3, v4}, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;-><init>(J)V

    invoke-interface {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_18
    .catch Landroid/system/ErrnoException; {:try_start_a .. :try_end_18} :catch_130

    .line 453
    :try_start_18
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v1, Landroid/net/connectivity/android/net/BpfNetMapsConstants;->CURRENT_STATS_MAP_CONFIGURATION_KEY:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    invoke-direct {v2, v3, v4}, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;-><init>(J)V

    invoke-interface {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_24
    .catch Landroid/system/ErrnoException; {:try_start_18 .. :try_end_24} :catch_129

    .line 459
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_2e

    .line 460
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getUidOwnerMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 463
    :cond_2e
    :try_start_2e
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->clear()V
    :try_end_33
    .catch Landroid/system/ErrnoException; {:try_start_2e .. :try_end_33} :catch_122

    .line 468
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_3d

    .line 469
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getUidPermissionMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 472
    :cond_3d
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_47

    .line 473
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getCookieTagMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 476
    :cond_47
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sDataSaverEnabledMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_51

    .line 477
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getDataSaverEnabledMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sDataSaverEnabledMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 480
    :cond_51
    :try_start_51
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sDataSaverEnabledMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v1, Landroid/net/connectivity/android/net/BpfNetMapsConstants;->DATA_SAVER_ENABLED_KEY:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;-><init>(S)V

    invoke-interface {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_5e
    .catch Landroid/system/ErrnoException; {:try_start_51 .. :try_end_5e} :catch_11b

    .line 485
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sIngressDiscardMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_68

    .line 486
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getIngressDiscardMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sIngressDiscardMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 489
    :cond_68
    :try_start_68
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sIngressDiscardMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->clear()V
    :try_end_6d
    .catch Landroid/system/ErrnoException; {:try_start_68 .. :try_end_6d} :catch_114

    .line 494
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 495
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetAccessMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_7d

    .line 496
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getLocalNetAccessMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetAccessMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 499
    :cond_7d
    :try_start_7d
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetAccessMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->clear()V
    :try_end_82
    .catch Landroid/system/ErrnoException; {:try_start_7d .. :try_end_82} :catch_99

    .line 504
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetBlockedUidMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_8c

    .line 505
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getLocalNetBlockedUidMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetBlockedUidMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 508
    :cond_8c
    :try_start_8c
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetBlockedUidMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->clear()V
    :try_end_91
    .catch Landroid/system/ErrnoException; {:try_start_8c .. :try_end_91} :catch_92

    goto :goto_a0

    :catch_92
    move-exception p0

    .line 510
    const-string v0, "Failed to initialize local_net_blocked_uid map"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :catch_99
    move-exception p0

    .line 501
    const-string v0, "Failed to initialize local_net_access map"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 515
    :cond_a0
    :goto_a0
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/SdkUtil;->isAtLeast26Q2()Z

    move-result v0

    if-eqz v0, :cond_bd

    .line 516
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sL4sEnabledMap:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    if-nez v0, :cond_b0

    .line 517
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getL4sEnabledMap()Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sL4sEnabledMap:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    .line 520
    :cond_b0
    :try_start_b0
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sL4sEnabledMap:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->clear()V
    :try_end_b5
    .catch Landroid/system/ErrnoException; {:try_start_b0 .. :try_end_b5} :catch_b6

    goto :goto_bd

    :catch_b6
    move-exception p0

    .line 522
    const-string v0, "Failed to initialize l4s_accecn_status map"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 527
    :cond_bd
    :goto_bd
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidMigrationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    if-nez v0, :cond_c7

    .line 528
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getUidMigrationEnabledBpfBoolean()Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidMigrationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    .line 532
    :cond_c7
    :try_start_c7
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidMigrationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    sget-boolean v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionMapUidMigrationEnabled:Z

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->set(Z)V
    :try_end_ce
    .catch Landroid/system/ErrnoException; {:try_start_c7 .. :try_end_ce} :catch_10d

    .line 539
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_f6

    .line 540
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionPropagationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    if-nez v0, :cond_de

    .line 542
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getPermissionPropagationEnabledBpfBoolean()Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionPropagationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    .line 546
    :cond_de
    :try_start_de
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionPropagationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    sget-boolean v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionMapUidMigrationEnabled:Z

    if-eqz v1, :cond_eb

    .line 548
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->isAccessLocalNetworkPermissionEnabled()Z

    move-result p0

    if-eqz p0, :cond_eb

    const/4 v3, 0x1

    .line 546
    :cond_eb
    invoke-virtual {v0, v3}, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->set(Z)V
    :try_end_ee
    .catch Landroid/system/ErrnoException; {:try_start_de .. :try_end_ee} :catch_ef

    goto :goto_f6

    :catch_ef
    move-exception p0

    .line 550
    const-string v0, "Failed to set permission propagation enabled map"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 555
    :cond_f6
    :goto_f6
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionChunkMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez p0, :cond_100

    .line 556
    invoke-static {}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getUidPermissionChunkMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object p0

    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionChunkMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 559
    :cond_100
    :try_start_100
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionChunkMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->clear()V
    :try_end_105
    .catch Landroid/system/ErrnoException; {:try_start_100 .. :try_end_105} :catch_106

    return-void

    :catch_106
    move-exception p0

    .line 561
    const-string v0, "Cannot clear uid permission chunk map"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :catch_10d
    move-exception p0

    .line 534
    const-string v0, "Failed to set uid migration enabled map"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :catch_114
    move-exception p0

    .line 491
    const-string v0, "Failed to initialize ingress discard map"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :catch_11b
    move-exception p0

    .line 482
    const-string v0, "Failed to initialize data saver configuration"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :catch_122
    move-exception p0

    .line 465
    const-string v0, "Failed to initialize uid owner map"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :catch_129
    move-exception p0

    .line 456
    const-string v0, "Failed to initialize current stats configuration"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :catch_130
    move-exception p0

    .line 450
    const-string v0, "Failed to initialize uid rules configuration"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$dump$17(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/net/module/util/Struct$U8;)Ljava/lang/String;
    .registers 4

    .line 1999
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short p1, p2, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;->val:S

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->permissionToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$dump$18(Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;)Ljava/lang/String;
    .registers 6

    .line 2001
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;->dstAddr:Ljava/net/InetAddress;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "]: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;->iif1:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "("

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    iget v2, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;->iif1:I

    .line 2002
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->getIfName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "), "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;->iif2:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    iget p1, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;->iif2:I

    .line 2003
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->getIfName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$dumpUidPermissionChunkMap$14(Landroid/net/connectivity/android/util/IndentingPrintWriter;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 5

    .line 1943
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->permissionsInChunkToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private logAndSendNetPermToNetd(I[I)V
    .registers 6

    const/4 v0, -0x1

    if-ne p1, v0, :cond_b

    .line 1106
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    array-length v1, p2

    const/4 v2, 0x4

    invoke-virtual {v0, v2, v1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->writeStats(II)V

    goto :goto_2b

    :cond_b
    if-nez p1, :cond_15

    .line 1110
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    const/4 v1, 0x5

    array-length v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->writeStats(II)V

    goto :goto_2b

    :cond_15
    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_20

    .line 1115
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    const/4 v1, 0x6

    array-length v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->writeStats(II)V

    :cond_20
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_2b

    .line 1119
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    const/4 v1, 0x7

    array-length v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->writeStats(II)V

    .line 1124
    :cond_2b
    :goto_2b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->trafficSetNetPermForUids(I[I)V

    return-void
.end method

.method private maybeThrow(ILjava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 691
    :cond_3
    new-instance p0, Landroid/os/ServiceSpecificException;

    invoke-static {p1}, Landroid/system/Os;->strerror(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p0
.end method

.method private mergePermissionsForAppId(Landroid/util/ArraySet;)I
    .registers 7

    const/4 p0, 0x0

    const/4 v0, 0x1

    move v1, p0

    move v2, v1

    .line 1339
    :goto_4
    invoke-virtual {p1}, Landroid/util/ArraySet;->size()I

    move-result v3

    const/4 v4, -0x1

    if-ge v1, v3, :cond_1c

    .line 1340
    invoke-virtual {p1, v1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v4, :cond_19

    or-int/2addr v2, v3

    move v0, p0

    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_1c
    if-eqz v0, :cond_1f

    return v4

    :cond_1f
    return v2
.end method

.method private permissionToString(I)Ljava/lang/String;
    .registers 6

    if-nez p1, :cond_5

    .line 1844
    const-string p0, "PERMISSION_NONE"

    return-object p0

    :cond_5
    const/4 p0, -0x1

    if-ne p1, p0, :cond_b

    .line 1848
    const-string p0, "PERMISSION_UNINSTALLED error!"

    return-object p0

    .line 1851
    :cond_b
    new-instance p0, Ljava/util/StringJoiner;

    const-string v0, " "

    invoke-direct {p0, v0}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 1852
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->PERMISSION_LIST:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 1853
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1854
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    and-int v3, p1, v2

    if-eqz v3, :cond_18

    .line 1856
    invoke-virtual {p0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    not-int v1, v2

    and-int/2addr p1, v1

    goto :goto_18

    :cond_3a
    if-eqz p1, :cond_52

    .line 1861
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PERMISSION_UNKNOWN("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1863
    :cond_52
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private permissionsInChunkToString(I)Ljava/lang/String;
    .registers 6

    if-ltz p1, :cond_3a

    int-to-long v0, p1

    const-wide/16 v2, 0x7

    cmp-long p0, v0, v2

    if-lez p0, :cond_a

    goto :goto_3a

    .line 1870
    :cond_a
    new-instance p0, Ljava/util/StringJoiner;

    const-string v0, " "

    invoke-direct {p0, v0}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_1a

    .line 1872
    const-string v0, "PERMISSION_ACCESS_LOCAL_NETWORK"

    invoke-virtual {p0, v0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_1a
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_23

    .line 1875
    const-string v0, "PERMISSION_UPDATE_DEVICE_STATS"

    invoke-virtual {p0, v0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_23
    and-int/lit8 p1, p1, 0x4

    if-nez p1, :cond_2c

    .line 1878
    const-string p1, "PERMISSION_INTERNET"

    invoke-virtual {p0, p1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1880
    :cond_2c
    invoke-virtual {p0}, Ljava/util/StringJoiner;->length()I

    move-result p1

    if-nez p1, :cond_35

    .line 1881
    const-string p0, "PERMISSION_NONE"

    return-object p0

    .line 1883
    :cond_35
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1868
    :cond_3a
    :goto_3a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "PERMISSION_UNKNOWN("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private removePermissionsIf(Ljava/util/function/Predicate;)V
    .registers 4

    .line 1419
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 1420
    new-instance v1, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda15;

    invoke-direct {v1, p1, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda15;-><init>(Ljava/util/function/Predicate;Landroid/util/SparseIntArray;)V

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->forEachUidPermission(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    .line 1425
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setChunkPermListForUids(Landroid/util/SparseIntArray;)V

    return-void
.end method

.method private removeRule(IJLjava/lang/String;)V
    .registers 10

    .line 721
    const-string p0, "sUidOwnerMap does not have entry for uid: "

    :try_start_2
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    monitor-enter v0
    :try_end_5
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_5} :catch_5e

    .line 722
    :try_start_5
    sget-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/UidOwnerValue;

    if-eqz v1, :cond_48

    .line 729
    new-instance p0, Landroid/net/connectivity/android/net/UidOwnerValue;

    const-wide/16 v2, 0x80

    cmp-long v2, p2, v2

    if-nez v2, :cond_1e

    const/4 v2, 0x0

    goto :goto_20

    .line 730
    :cond_1e
    iget v2, v1, Landroid/net/connectivity/android/net/UidOwnerValue;->iif:I

    :goto_20
    iget-wide v3, v1, Landroid/net/connectivity/android/net/UidOwnerValue;->rule:J

    not-long p2, p2

    and-long/2addr p2, v3

    invoke-direct {p0, v2, p2, p3}, Landroid/net/connectivity/android/net/UidOwnerValue;-><init>(IJ)V

    .line 734
    iget-wide p2, p0, Landroid/net/connectivity/android/net/UidOwnerValue;->rule:J

    const-wide/16 v1, 0x0

    cmp-long p2, p2, v1

    if-nez p2, :cond_3c

    .line 735
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance p2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {p0, p2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z

    goto :goto_46

    :catchall_3a
    move-exception p0

    goto :goto_5c

    .line 737
    :cond_3c
    sget-object p2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance p3, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {p3, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {p2, p3, p0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V

    .line 739
    :goto_46
    monitor-exit v0

    return-void

    .line 725
    :cond_48
    new-instance p2, Landroid/os/ServiceSpecificException;

    sget p3, Landroid/system/OsConstants;->ENOENT:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p3, p0}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p2

    .line 739
    :goto_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_5 .. :try_end_5d} :catchall_3a

    :try_start_5d
    throw p0
    :try_end_5e
    .catch Landroid/system/ErrnoException; {:try_start_5d .. :try_end_5e} :catch_5e

    :catch_5e
    move-exception p0

    .line 741
    new-instance p1, Landroid/os/ServiceSpecificException;

    iget p2, p0, Landroid/system/ErrnoException;->errno:I

    const-string p3, " failed to remove rule: "

    iget p0, p0, Landroid/system/ErrnoException;->errno:I

    .line 742
    invoke-static {p0}, Landroid/system/Os;->strerror(I)Ljava/lang/String;

    move-result-object p0

    .line 741
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 742
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method public static setConfigurationMapForTest(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/net/module/util/IBpfMap<",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$S32;",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$U32;",
            ">;)V"
        }
    .end annotation

    .line 215
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method

.method public static setCookieTagMapForTest(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/net/module/util/IBpfMap<",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$S64;",
            "Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;",
            ">;)V"
        }
    .end annotation

    .line 249
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method

.method public static setDataSaverEnabledMapForTest(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/net/module/util/IBpfMap<",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$S32;",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$U8;",
            ">;)V"
        }
    .end annotation

    .line 257
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sDataSaverEnabledMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method

.method public static setIngressDiscardMapForTest(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/net/module/util/IBpfMap<",
            "Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;",
            "Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;",
            ">;)V"
        }
    .end annotation

    .line 284
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sIngressDiscardMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method

.method public static setInitializedForTest(Z)V
    .registers 1

    .line 319
    sput-boolean p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sInitialized:Z

    return-void
.end method

.method public static setL4sEnabledMapForTest(Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;)V
    .registers 1

    .line 311
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sL4sEnabledMap:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    return-void
.end method

.method public static setLocalNetAccessMapForTest(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/net/module/util/IBpfMap<",
            "Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;",
            ">;)V"
        }
    .end annotation

    .line 293
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetAccessMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method

.method public static setLocalNetBlockedUidMapForTest(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/net/module/util/IBpfMap<",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$U32;",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;",
            ">;)V"
        }
    .end annotation

    .line 302
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetBlockedUidMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method

.method private setPermListForUidsToNetd(Landroid/util/SparseIntArray;)V
    .registers 7

    .line 1170
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 1171
    new-instance v1, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda5;-><init>()V

    new-instance v2, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda6;-><init>()V

    .line 1172
    invoke-direct {p0, p1, v1, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->groupPermissionsIdsBy(Landroid/util/SparseIntArray;Ljava/util/function/BiFunction;Ljava/util/function/BiFunction;)Landroid/util/ArrayMap;

    move-result-object p1

    const/4 v1, 0x0

    move v2, v1

    .line 1177
    :goto_15
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v3

    if-ge v2, v3, :cond_35

    .line 1178
    invoke-virtual {p1, v2}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1179
    invoke-virtual {p1, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/ArraySet;

    .line 1180
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {p0, v4}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mergePermissionsForAppId(Landroid/util/ArraySet;)I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 1184
    :cond_35
    new-instance p1, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda7;

    invoke-direct {p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda7;-><init>()V

    new-instance v2, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda8;-><init>()V

    .line 1185
    invoke-direct {p0, v0, p1, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->groupPermissionsIdsBy(Landroid/util/SparseIntArray;Ljava/util/function/BiFunction;Ljava/util/function/BiFunction;)Landroid/util/ArrayMap;

    move-result-object p1

    .line 1190
    :goto_43
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v0

    if-ge v1, v0, :cond_8d

    .line 1191
    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1192
    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/ArraySet;

    .line 1196
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_7f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    and-int/lit8 v3, v3, -0xd

    if-eqz v3, :cond_7f

    .line 1197
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "unknown permission type: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "BpfNetMaps"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1198
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    const/16 v2, 0x14

    invoke-virtual {v0, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->terribleError(I)V

    goto :goto_8a

    .line 1201
    :cond_7f
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v2

    invoke-direct {p0, v0, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->logAndSendNetPermToNetd(I[I)V

    :goto_8a
    add-int/lit8 v1, v1, 0x1

    goto :goto_43

    :cond_8d
    return-void
.end method

.method public static setPermissionPropagationEnabledBpfBooleanForTest(Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;)V
    .registers 1

    .line 275
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionPropagationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    return-void
.end method

.method public static setUidMigrationEnabledBpfBooleanForTest(Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;)V
    .registers 1

    .line 266
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidMigrationEnabledBpfBoolean:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    return-void
.end method

.method public static setUidOwnerMapForTest(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/net/module/util/IBpfMap<",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$S32;",
            "Landroid/net/connectivity/android/net/UidOwnerValue;",
            ">;)V"
        }
    .end annotation

    .line 223
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method

.method public static setUidPermissionChunkMapForTest(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/net/module/util/IBpfMap<",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$S32;",
            "Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;",
            ">;)V"
        }
    .end annotation

    .line 240
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionChunkMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method

.method public static setUidPermissionMapForTest(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/net/module/util/IBpfMap<",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$S32;",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$U8;",
            ">;)V"
        }
    .end annotation

    .line 231
    sput-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method

.method private throwIfPre25Q2(Ljava/lang/String;)V
    .registers 2

    .line 702
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 703
    :cond_7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private throwIfPre26Q2(Ljava/lang/String;)V
    .registers 2

    .line 708
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/SdkUtil;->isAtLeast26Q2()Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 709
    :cond_7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private throwIfPreT(Ljava/lang/String;)V
    .registers 2

    .line 696
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 697
    :cond_7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private throwIfUidMigrationIsDisabled(Ljava/lang/String;)V
    .registers 2

    .line 714
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isUidMigrationEnabled()Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 715
    :cond_7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public addLocalNetAccess(ILjava/lang/String;Ljava/net/InetAddress;IIZ)V
    .registers 16

    .line 1462
    const-string v0, "addLocalNetAccess is not available on pre-B devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPre25Q2(Ljava/lang/String;)V

    .line 1463
    const-string v0, "BpfNetMaps"

    if-nez p2, :cond_1b

    .line 1464
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Null iface, skip addLocalNetAccess for "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1467
    :cond_1b
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mInterfaceTracker:Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;

    invoke-virtual {v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->getInterfaceIndex(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_2e

    .line 1469
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mInterfaceTracker:Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;

    invoke-virtual {v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->addInterface(Ljava/lang/String;)V

    .line 1470
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mInterfaceTracker:Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->getInterfaceIndex(Ljava/lang/String;)I

    move-result v1

    :cond_2e
    if-nez v1, :cond_4f

    .line 1473
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Failed to get if index, skip addLocalNetAccess for "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4f
    move p0, v1

    .line 1477
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;

    int-to-long v2, p1

    int-to-long v4, p0

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v1 .. v8}, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;-><init>(JJLjava/net/InetAddress;II)V

    .line 1481
    :try_start_5a
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetAccessMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    invoke-direct {p1, p6}, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;-><init>(Z)V

    invoke-interface {p0, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_64
    .catch Landroid/system/ErrnoException; {:try_start_5a .. :try_end_64} :catch_65

    return-void

    .line 1483
    :catch_65
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Failed to add local network access for localNetAccessKey : "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", isAllowed : "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public addUidInterfaceRules(Ljava/lang/String;[I)V
    .registers 12

    .line 997
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_c

    .line 998
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->firewallAddUidInterfaceRules(Ljava/lang/String;[I)V

    return-void

    :cond_c
    const/4 v0, 0x0

    if-nez p1, :cond_11

    move v6, v0

    goto :goto_1a

    .line 1008
    :cond_11
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->getIfIndex(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_57

    move v6, v1

    .line 1014
    :goto_1a
    array-length v1, p2

    move v8, v0

    :goto_1c
    if-ge v8, v1, :cond_56

    aget v3, p2, v8

    .line 1016
    :try_start_20
    const-string v7, "addUidInterfaceRules"
    :try_end_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_20 .. :try_end_22} :catch_2c

    const-wide/16 v4, 0x80

    move-object v2, p0

    :try_start_25
    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->addRule(IJILjava/lang/String;)V
    :try_end_28
    .catch Landroid/os/ServiceSpecificException; {:try_start_25 .. :try_end_28} :catch_29

    goto :goto_52

    :catch_29
    move-exception v0

    :goto_2a
    move-object p0, v0

    goto :goto_2f

    :catch_2c
    move-exception v0

    move-object v2, p0

    goto :goto_2a

    .line 1018
    :goto_2f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "addRule failed uid="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ifName="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "BpfNetMaps"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_52
    add-int/lit8 v8, v8, 0x1

    move-object p0, v2

    goto :goto_1c

    :cond_56
    return-void

    .line 1010
    :cond_57
    new-instance p0, Landroid/os/ServiceSpecificException;

    sget p2, Landroid/system/OsConstants;->ENODEV:I

    const-string v0, "Failed to get index of interface "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p0
.end method

.method public addUidToLocalNetBlockMap(I)V
    .registers 5

    .line 1598
    const-string v0, "addUidToLocalNetBlockMap is not available on pre-B devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPre25Q2(Ljava/lang/String;)V

    .line 1600
    :try_start_5
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetBlockedUidMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    int-to-long v1, p1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;-><init>(J)V

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;-><init>(Z)V

    invoke-interface {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_16
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_16} :catch_17

    return-void

    .line 1602
    :catch_17
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Failed to add local network blocked for uid : "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BpfNetMaps"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;Ljava/io/FileDescriptor;Z)V
    .registers 5

    .line 1963
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p2

    if-eqz p2, :cond_88

    .line 1969
    const-string p2, "TrafficController"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1971
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    if-eqz p3, :cond_87

    .line 1973
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1974
    const-string p2, "BPF map content:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1975
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 1977
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->dumpOwnerMatchConfig(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 1978
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->dumpCurrentStatsMapConfig(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 1979
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1985
    sget-object p2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance p3, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda16;

    invoke-direct {p3}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda16;-><init>()V

    const-string v0, "sCookieTagMap"

    invoke-static {p2, p1, v0, p3}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    .line 1989
    sget-object p2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance p3, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda17;

    invoke-direct {p3}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda17;-><init>()V

    const-string v0, "sUidOwnerMap"

    invoke-static {p2, p1, v0, p3}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    .line 1998
    sget-object p2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance p3, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda18;

    invoke-direct {p3, p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda18;-><init>(Landroid/net/connectivity/com/android/server/BpfNetMaps;)V

    const-string v0, "sUidPermissionMap"

    invoke-static {p2, p1, v0, p3}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    .line 2000
    sget-object p2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sIngressDiscardMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance p3, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda19;

    invoke-direct {p3, p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda19;-><init>(Landroid/net/connectivity/com/android/server/BpfNetMaps;)V

    const-string v0, "sIngressDiscardMap"

    invoke-static {p2, p1, v0, p3}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    .line 2004
    sget-object p2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetBlockedUidMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-eqz p2, :cond_64

    .line 2005
    sget-object p2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetAccessMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance p3, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda20;

    invoke-direct {p3}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda20;-><init>()V

    const-string v0, "sLocalNetAccessMap (default is true meaning global)"

    invoke-static {p2, p1, v0, p3}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    .line 2008
    :cond_64
    sget-object p2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetBlockedUidMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-eqz p2, :cond_72

    .line 2009
    new-instance p3, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda21;

    invoke-direct {p3}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda21;-><init>()V

    const-string v0, "sLocalNetBlockedUidMap"

    invoke-static {p2, p1, v0, p3}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    .line 2012
    :cond_72
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->dumpDataSaverConfig(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 2013
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->dumpUidMigrationConfig(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 2016
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p2

    if-eqz p2, :cond_81

    .line 2017
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->dumpPermissionPropagationConfig(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 2019
    :cond_81
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->dumpUidPermissionChunkMap(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 2020
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    :cond_87
    return-void

    .line 1964
    :cond_88
    new-instance p0, Landroid/os/ServiceSpecificException;

    sget p1, Landroid/system/OsConstants;->EOPNOTSUPP:I

    const-string p2, "dumpsys connectivity trafficcontroller dump not available on pre-T devices, use dumpsys netd trafficcontroller instead."

    invoke-direct {p0, p1, p2}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p0
.end method

.method public getChunkPermForUid(I)I
    .registers 5

    .line 1673
    const-string v0, "getChunkPermForUid is not available when flag permission_map_uid_migration is disabled"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfUidMigrationIsDisabled(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 1677
    :try_start_6
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionChunkMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    .line 1678
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->getChunkId(I)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    .line 1677
    invoke-interface {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;

    if-nez v0, :cond_1a

    return p0

    .line 1682
    :cond_1a
    iget-object v0, v0, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->val:[J

    .line 1684
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->getIndex(I)I

    move-result v1

    aget-wide v0, v0, v1

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->getShift(I)I

    move-result p0
    :try_end_26
    .catch Landroid/system/ErrnoException; {:try_start_6 .. :try_end_26} :catch_2d

    shr-long p0, v0, p0

    const-wide/16 v0, 0x7

    and-long/2addr p0, v0

    long-to-int p0, p0

    return p0

    .line 1687
    :catch_2d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to get chunk permission for uid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BpfNetMaps"

    invoke-static {v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public getNetPermForUid(I)I
    .registers 5

    .line 1647
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isUidMigrationEnabled()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1648
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getChunkPermForUid(I)I

    move-result p1

    .line 1649
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->convertToTrafficPermission(I)I

    move-result p0

    return p0

    .line 1652
    :cond_f
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p0

    const/4 v0, 0x4

    .line 1656
    :try_start_14
    sget-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v2, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;

    if-eqz p0, :cond_26

    .line 1657
    iget-short p0, p0, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;->val:S
    :try_end_25
    .catch Landroid/system/ErrnoException; {:try_start_14 .. :try_end_25} :catch_27

    return p0

    :cond_26
    return v0

    .line 1659
    :catch_27
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to get permission for uid: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BpfNetMaps"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public getUidNetworkingBlockedReasons(I)I
    .registers 4

    .line 1760
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sDataSaverEnabledMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-static {p1, p0, v0, v1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->getUidNetworkingBlockedReasons(ILandroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)I

    move-result p0

    return p0
.end method

.method public getUidRule(II)I
    .registers 3

    .line 914
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->getUidRule(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;II)I

    move-result p0

    return p0
.end method

.method public getUidsWithAllowRuleOnAllowListChain(I)Ljava/util/Set;
    .registers 3

    .line 949
    invoke-static {p1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->isFirewallAllowList(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 954
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getUidsMatchEnabled(I)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 950
    :cond_b
    const-string p0, "getUidsWithAllowRuleOnAllowListChain is called with denylist chain:"

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getUidsWithDenyRuleOnDenyListChain(I)Ljava/util/Set;
    .registers 3

    .line 971
    invoke-static {p1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->isFirewallAllowList(I)Z

    move-result v0

    if-nez v0, :cond_b

    .line 976
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getUidsMatchEnabled(I)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 972
    :cond_b
    const-string p0, "getUidsWithDenyRuleOnDenyListChain is called with allowlist chain:"

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public isChainEnabled(I)Z
    .registers 2

    .line 818
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-static {p0, p1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->isChainEnabled(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;I)Z

    move-result p0

    return p0
.end method

.method public isPermissionPropagationEnabled()Z
    .registers 2

    .line 207
    sget-boolean v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionMapUidMigrationEnabled:Z

    if-eqz v0, :cond_e

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->isAccessLocalNetworkPermissionEnabled()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public isUidMigrationEnabled()Z
    .registers 1

    .line 200
    sget-boolean p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sPermissionMapUidMigrationEnabled:Z

    return p0
.end method

.method public isUidNetworkingBlocked(IZ)Z
    .registers 5

    .line 1791
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sDataSaverEnabledMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-static {p1, p2, p0, v0, v1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->isUidNetworkingBlocked(IZLandroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)Z

    move-result p0

    return p0
.end method

.method public isUidRestrictedOnMeteredNetworks(I)Z
    .registers 2

    .line 1772
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getUidNetworkingBlockedReasons(I)I

    move-result p0

    const/high16 p1, -0x10000

    and-int/2addr p0, p1

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public pullBpfMapInfoAtom(ILjava/util/List;)I
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/util/StatsEvent;",
            ">;)I"
        }
    .end annotation

    const/16 v0, 0x27b1

    const/4 v1, 0x1

    .line 1826
    const-string v2, "BpfNetMaps"

    if-eq p1, v0, :cond_19

    .line 1827
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Unexpected atom tag: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1832
    :cond_19
    :try_start_19
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getMapSize(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)I

    move-result v0

    sget-object v3, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getMapSize(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)I

    move-result v3

    .line 1833
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isUidMigrationEnabled()Z

    move-result v4

    if-eqz v4, :cond_34

    .line 1834
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getAppidPermissionCount()I

    move-result p0

    goto :goto_3a

    :catch_32
    move-exception p0

    goto :goto_43

    :cond_34
    sget-object v4, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-direct {p0, v4}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->getMapSize(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;)I

    move-result p0

    .line 1832
    :goto_3a
    invoke-virtual {p1, v0, v3, p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->buildStatsEvent(III)Landroid/util/StatsEvent;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_41
    .catch Landroid/system/ErrnoException; {:try_start_19 .. :try_end_41} :catch_32

    const/4 p0, 0x0

    return p0

    .line 1836
    :goto_43
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to pull NETWORK_BPF_MAP_INFO atom: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public removeIngressDiscardRule(Ljava/net/InetAddress;)V
    .registers 4

    .line 1744
    const-string v0, "removeIngressDiscardRule is not available on pre-T devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPreT(Ljava/lang/String;)V

    .line 1746
    :try_start_5
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sIngressDiscardMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;-><init>(Ljava/net/InetAddress;)V

    invoke-interface {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_f
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception p0

    .line 1748
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to remove ingress discard rule for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BpfNetMaps"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removeLocalNetAccess(ILjava/lang/String;Ljava/net/InetAddress;II)V
    .registers 15

    .line 1499
    const-string v0, "removeLocalNetAccess is not available on pre-B devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPre25Q2(Ljava/lang/String;)V

    if-nez p2, :cond_9

    const/4 p0, 0x0

    goto :goto_f

    .line 1504
    :cond_9
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mInterfaceTracker:Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;->getInterfaceIndex(Ljava/lang/String;)I

    move-result p0

    .line 1506
    :goto_f
    const-string v0, "BpfNetMaps"

    if-nez p0, :cond_32

    .line 1507
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Failed to get if index, skip removeLocalNetAccess for "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1511
    :cond_32
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;

    int-to-long v2, p1

    int-to-long v4, p0

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v1 .. v8}, Landroid/net/connectivity/com/android/net/module/util/bpf/LocalNetAccessKey;-><init>(JJLjava/net/InetAddress;II)V

    .line 1515
    :try_start_3c
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetAccessMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {p0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_41
    .catch Landroid/system/ErrnoException; {:try_start_3c .. :try_end_41} :catch_42

    return-void

    .line 1517
    :catch_42
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Failed to remove local network access for localNetAccessKey : "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removePermissionsForAppId(I)V
    .registers 4

    .line 1381
    const-string v0, "removePermissionsForAppId is not available when flag permission_map_uid_migration is disabled"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfUidMigrationIsDisabled(Ljava/lang/String;)V

    .line 1385
    :try_start_5
    new-instance v0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda13;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda13;-><init>(I)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removePermissionsIf(Ljava/util/function/Predicate;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p0

    .line 1387
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to remove permission for App Id "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BpfNetMaps"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removePermissionsForUserId(I)V
    .registers 4

    .line 1404
    const-string v0, "removePermissionsForUserId is not available when flag permission_map_uid_migration is disabled"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfUidMigrationIsDisabled(Ljava/lang/String;)V

    .line 1408
    :try_start_5
    new-instance v0, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda11;-><init>(I)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removePermissionsIf(Ljava/util/function/Predicate;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p0

    .line 1410
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to remove permission for User Id "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BpfNetMaps"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removeUidFromLocalNetBlockMap(I)V
    .registers 5

    .line 1629
    const-string v0, "removeUidFromLocalNetBlockMap is not available on pre-B devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPre25Q2(Ljava/lang/String;)V

    .line 1631
    :try_start_5
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sLocalNetBlockedUidMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    int-to-long v1, p1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;-><init>(J)V

    invoke-interface {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_10
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_10} :catch_11

    return-void

    .line 1633
    :catch_11
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Failed to remove uid("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") from local network blocked map"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BpfNetMaps"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removeUidInterfaceRules([I)V
    .registers 8

    .line 1035
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_c

    .line 1036
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/INetd;->firewallRemoveUidInterfaceRules([I)V

    return-void

    .line 1040
    :cond_c
    array-length v0, p1

    const/4 v1, 0x0

    :goto_e
    if-ge v1, v0, :cond_39

    aget v2, p1, v1

    .line 1042
    :try_start_12
    const-string v3, "removeUidInterfaceRules"

    const-wide/16 v4, 0x80

    invoke-direct {p0, v2, v4, v5, v3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removeRule(IJLjava/lang/String;)V
    :try_end_19
    .catch Landroid/os/ServiceSpecificException; {:try_start_12 .. :try_end_19} :catch_1a

    goto :goto_36

    :catch_1a
    move-exception v3

    .line 1044
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "removeRule failed uid="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BpfNetMaps"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_39
    return-void
.end method

.method public replaceUidChain(I[I)V
    .registers 9

    .line 840
    const-string v0, "replaceUidChain is not available on pre-T devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPreT(Ljava/lang/String;)V

    .line 844
    :try_start_5
    invoke-static {p1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->getMatchByFirewallChain(I)J

    move-result-wide v0
    :try_end_9
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_9} :catch_62

    .line 850
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->asSet([I)Ljava/util/Set;

    move-result-object p1

    .line 851
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 853
    :try_start_12
    sget-object v3, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    monitor-enter v3
    :try_end_15
    .catch Landroid/system/ErrnoException; {:try_start_12 .. :try_end_15} :catch_4d
    .catch Landroid/os/ServiceSpecificException; {:try_start_12 .. :try_end_15} :catch_4d

    .line 854
    :try_start_15
    sget-object v4, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidOwnerMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v5, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda9;

    invoke-direct {v5, p1, v0, v1, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda9;-><init>(Ljava/util/Set;JLjava/util/Set;)V

    invoke-interface {v4, v5}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->forEach(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    .line 865
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 866
    const-string v4, "replaceUidChain"

    invoke-direct {p0, v2, v0, v1, v4}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removeRule(IJLjava/lang/String;)V

    goto :goto_23

    :catchall_39
    move-exception p0

    goto :goto_4b

    .line 868
    :cond_3b
    array-length p1, p2

    const/4 v2, 0x0

    :goto_3d
    if-ge v2, p1, :cond_49

    aget v4, p2, v2

    .line 869
    const-string v5, "replaceUidChain"

    invoke-direct {p0, v4, v0, v1, v5}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->addRule(IJLjava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    .line 871
    :cond_49
    monitor-exit v3

    return-void

    :goto_4b
    monitor-exit v3
    :try_end_4c
    .catchall {:try_start_15 .. :try_end_4c} :catchall_39

    :try_start_4c
    throw p0
    :try_end_4d
    .catch Landroid/system/ErrnoException; {:try_start_4c .. :try_end_4d} :catch_4d
    .catch Landroid/os/ServiceSpecificException; {:try_start_4c .. :try_end_4d} :catch_4d

    :catch_4d
    move-exception p0

    .line 873
    const-string p1, "BpfNetMaps"

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "replaceUidChain failed: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 848
    :catch_62
    const-string p0, "Invalid firewall chain: "

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method

.method public setChildChain(IZ)V
    .registers 8

    .line 791
    const-string v0, "setChildChain is not available on pre-T devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPreT(Ljava/lang/String;)V

    .line 793
    invoke-static {p1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->getMatchByFirewallChain(I)J

    move-result-wide p0

    .line 795
    :try_start_9
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidRulesConfigBpfMapLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_c
    .catch Landroid/system/ErrnoException; {:try_start_9 .. :try_end_c} :catch_30

    .line 796
    :try_start_c
    sget-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v2, Landroid/net/connectivity/android/net/BpfNetMapsConstants;->UID_RULES_CONFIGURATION_KEY:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-interface {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    if-eqz p2, :cond_1e

    .line 797
    iget-wide v3, v1, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;->val:J

    or-long/2addr p0, v3

    goto :goto_22

    :catchall_1c
    move-exception p0

    goto :goto_2e

    :cond_1e
    iget-wide v3, v1, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;->val:J

    not-long p0, p0

    and-long/2addr p0, v3

    .line 798
    :goto_22
    sget-object p2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;-><init>(J)V

    invoke-interface {p2, v2, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V

    .line 799
    monitor-exit v0

    return-void

    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_c .. :try_end_2f} :catchall_1c

    :try_start_2f
    throw p0
    :try_end_30
    .catch Landroid/system/ErrnoException; {:try_start_2f .. :try_end_30} :catch_30

    :catch_30
    move-exception p0

    .line 801
    new-instance p1, Landroid/os/ServiceSpecificException;

    iget p2, p0, Landroid/system/ErrnoException;->errno:I

    const-string v0, "Unable to set child chain: "

    iget p0, p0, Landroid/system/ErrnoException;->errno:I

    .line 802
    invoke-static {p0}, Landroid/system/Os;->strerror(I)Ljava/lang/String;

    move-result-object p0

    .line 801
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 802
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method public setChunkPermListForUids(Landroid/util/SparseIntArray;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1254
    const-string v2, "setChunkPermListForUids is not available when flag permission_map_uid_migration is disabled"

    invoke-direct {v0, v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfUidMigrationIsDisabled(Ljava/lang/String;)V

    .line 1259
    new-instance v2, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda2;-><init>()V

    new-instance v3, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda3;

    invoke-direct {v3}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {v0, v1, v2, v3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->groupPermissionsIdsBy(Landroid/util/SparseIntArray;Ljava/util/function/BiFunction;Ljava/util/function/BiFunction;)Landroid/util/ArrayMap;

    move-result-object v0

    .line 1266
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v2

    const/4 v4, 0x0

    :goto_1c
    if-ge v4, v2, :cond_a2

    .line 1268
    invoke-virtual {v0, v4}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 1269
    invoke-virtual {v0, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/ArraySet;

    .line 1272
    :try_start_2a
    sget-object v7, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionChunkMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v8, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    .line 1273
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-direct {v8, v9}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    .line 1272
    invoke-interface {v7, v8}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v7

    check-cast v7, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;

    if-nez v7, :cond_42

    const/16 v7, 0x80

    .line 1276
    new-array v7, v7, [J

    goto :goto_44

    .line 1278
    :cond_42
    iget-object v7, v7, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->val:[J

    .line 1281
    :goto_44
    invoke-virtual {v6}, Landroid/util/ArraySet;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_49
    if-ge v9, v8, :cond_84

    .line 1283
    invoke-virtual {v6, v9}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 1284
    invoke-virtual {v1, v10}, Landroid/util/SparseIntArray;->get(I)I

    move-result v11

    .line 1286
    invoke-static {v10}, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->getIndex(I)I

    move-result v12

    aget-wide v13, v7, v12

    invoke-static {v10}, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->getShift(I)I

    move-result v15

    const-wide/16 v16, 0x7

    move/from16 v18, v4

    shl-long v3, v16, v15

    not-long v3, v3

    and-long/2addr v3, v13

    aput-wide v3, v7, v12

    .line 1288
    invoke-static {v10}, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->getIndex(I)I

    move-result v3

    aget-wide v12, v7, v3

    int-to-long v14, v11

    and-long v14, v14, v16

    invoke-static {v10}, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;->getShift(I)I

    move-result v4

    shl-long v10, v14, v4

    or-long/2addr v10, v12

    aput-wide v10, v7, v3

    add-int/lit8 v9, v9, 0x1

    move/from16 v4, v18

    goto :goto_49

    :cond_84
    move/from16 v18, v4

    .line 1292
    sget-object v3, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionChunkMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v4, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    .line 1293
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct {v4, v5}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    new-instance v5, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;

    invoke-direct {v5, v7}, Landroid/net/connectivity/com/android/net/module/util/bpf/UidPermissionChunk;-><init>([J)V

    .line 1292
    invoke-interface {v3, v4, v5}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_99
    .catch Landroid/system/ErrnoException; {:try_start_2a .. :try_end_99} :catch_9c

    add-int/lit8 v4, v18, 0x1

    goto :goto_1c

    :catch_9c
    move-exception v0

    .line 1297
    const-string v1, "Failed to update uid permission chunk map"

    invoke-static {v1, v0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_a2
    return-void
.end method

.method public setDataSaverEnabled(Z)V
    .registers 5

    .line 1702
    const-string v0, "setDataSaverEnabled is not available on pre-T devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPreT(Ljava/lang/String;)V

    .line 1706
    :try_start_5
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sDataSaverEnabledMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v0, Landroid/net/connectivity/android/net/BpfNetMapsConstants;->DATA_SAVER_ENABLED_KEY:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;

    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;-><init>(S)V

    invoke-interface {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_11
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p0

    .line 1708
    new-instance p1, Landroid/os/ServiceSpecificException;

    iget v0, p0, Landroid/system/ErrnoException;->errno:I

    iget p0, p0, Landroid/system/ErrnoException;->errno:I

    .line 1709
    invoke-static {p0}, Landroid/system/Os;->strerror(I)Ljava/lang/String;

    move-result-object p0

    .line 1708
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to set data saver: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1709
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method public setIngressDiscardRule(Ljava/net/InetAddress;Ljava/lang/String;)V
    .registers 8

    .line 1721
    const-string v0, "setIngressDiscardRule is not available on pre-T devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPreT(Ljava/lang/String;)V

    .line 1722
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->getIfIndex(Ljava/lang/String;)I

    move-result p0

    .line 1723
    const-string v0, "("

    const-string v1, "BpfNetMaps"

    if-nez p0, :cond_2e

    .line 1724
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Failed to get if index, skip setting ingress discard rule for "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1729
    :cond_2e
    :try_start_2e
    sget-object v2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sIngressDiscardMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;

    invoke-direct {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;-><init>(Ljava/net/InetAddress;)V

    new-instance v4, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;

    invoke-direct {v4, p0, p0}, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;-><init>(II)V

    invoke-interface {v2, v3, v4}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_3d
    .catch Landroid/system/ErrnoException; {:try_start_2e .. :try_end_3d} :catch_3e

    return-void

    :catch_3e
    move-exception p0

    .line 1732
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to set ingress discard rule for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "), "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setL4sEnabled(Z)V
    .registers 4

    .line 1566
    const-string v0, "setL4sEnabled is not available on pre-C devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPre26Q2(Ljava/lang/String;)V

    .line 1569
    :try_start_5
    sget-object p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sL4sEnabledMap:Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->set(Z)V
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p0

    .line 1571
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to set L4S enabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BpfNetMaps"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public setNetPermForUids(I[I)V
    .registers 10

    .line 1138
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_a

    .line 1139
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->logAndSendNetPermToNetd(I[I)V

    return-void

    :cond_a
    const/4 p0, -0x1

    .line 1144
    const-string v0, "BpfNetMaps"

    const/4 v1, 0x0

    if-eq p1, p0, :cond_4f

    const/4 p0, 0x4

    if-ne p1, p0, :cond_14

    goto :goto_4f

    .line 1156
    :cond_14
    array-length p0, p2

    :goto_15
    if-ge v1, p0, :cond_7c

    aget v2, p2, v1

    .line 1158
    :try_start_19
    sget-object v3, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v4, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v4, v2}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    new-instance v5, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;

    int-to-short v6, p1

    invoke-direct {v5, v6}, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;-><init>(S)V

    invoke-interface {v3, v4, v5}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_29
    .catch Landroid/system/ErrnoException; {:try_start_19 .. :try_end_29} :catch_2a

    goto :goto_4c

    :catch_2a
    move-exception v3

    .line 1160
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failed to set permission "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " to uid "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4c
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 1146
    :cond_4f
    :goto_4f
    array-length p0, p2

    :goto_50
    if-ge v1, p0, :cond_7c

    aget p1, p2, v1

    .line 1148
    :try_start_54
    sget-object v2, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sUidPermissionMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_5e
    .catch Landroid/system/ErrnoException; {:try_start_54 .. :try_end_5e} :catch_5f

    goto :goto_79

    :catch_5f
    move-exception v2

    .line 1150
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to remove uid "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " from permission map: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_79
    add-int/lit8 v1, v1, 0x1

    goto :goto_50

    :cond_7c
    return-void
.end method

.method public setPermListForUids(Landroid/util/SparseIntArray;)V
    .registers 7

    .line 1218
    const-string v0, "setPermListForUids is not available when flag permission_map_uid_migration is disabled"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfUidMigrationIsDisabled(Ljava/lang/String;)V

    .line 1222
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_f

    .line 1223
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setPermListForUidsToNetd(Landroid/util/SparseIntArray;)V

    return-void

    :cond_f
    const/4 v0, 0x0

    move v1, v0

    .line 1228
    :goto_11
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_30

    .line 1229
    invoke-virtual {p1, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    .line 1230
    invoke-virtual {p1, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_26

    .line 1232
    invoke-virtual {p1, v2, v0}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_2d

    .line 1234
    :cond_26
    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->convertToChunkPermission(I)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/util/SparseIntArray;->put(II)V

    :goto_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 1238
    :cond_30
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setChunkPermListForUids(Landroid/util/SparseIntArray;)V

    return-void
.end method

.method public setPullAtomCallback(Landroid/content/Context;)V
    .registers 5

    .line 1798
    const-string v0, "setPullAtomCallback is not available on pre-T devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPreT(Ljava/lang/String;)V

    .line 1800
    const-class v0, Landroid/app/StatsManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/StatsManager;

    .line 1802
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/BackgroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticLambda12;-><init>(Landroid/net/connectivity/com/android/server/BpfNetMaps;)V

    const/16 p0, 0x27b1

    const/4 v2, 0x0

    .line 1801
    invoke-virtual {p1, p0, v2, v0, v1}, Landroid/app/StatsManager;->setPullAtomCallback(ILandroid/app/StatsManager$PullAtomMetadata;Ljava/util/concurrent/Executor;Landroid/app/StatsManager$StatsPullAtomCallback;)V

    return-void
.end method

.method public setUidRule(III)V
    .registers 8

    .line 888
    const-string v0, "setUidRule is not available on pre-T devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPreT(Ljava/lang/String;)V

    .line 890
    invoke-static {p1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->getMatchByFirewallChain(I)J

    move-result-wide v0

    .line 891
    invoke-static {p1}, Landroid/net/connectivity/android/net/BpfNetMapsUtils;->isFirewallAllowList(I)Z

    move-result p1

    const/4 v2, 0x1

    .line 892
    const-string v3, "setUidRule"

    if-ne p3, v2, :cond_14

    if-nez p1, :cond_19

    :cond_14
    const/4 v2, 0x2

    if-ne p3, v2, :cond_1d

    if-nez p1, :cond_1d

    .line 896
    :cond_19
    invoke-direct {p0, p2, v0, v1, v3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->addRule(IJLjava/lang/String;)V

    return-void

    .line 898
    :cond_1d
    invoke-direct {p0, p2, v0, v1, v3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removeRule(IJLjava/lang/String;)V

    return-void
.end method

.method public swapActiveStatsMap()V
    .registers 8

    .line 1077
    const-string v0, "swapActiveStatsMap is not available on pre-T devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPreT(Ljava/lang/String;)V

    .line 1080
    :try_start_5
    sget-object v0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sCurrentStatsMapConfigLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_8
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_8} :catch_36

    .line 1081
    :try_start_8
    sget-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v2, Landroid/net/connectivity/android/net/BpfNetMapsConstants;->CURRENT_STATS_MAP_CONFIGURATION_KEY:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-interface {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    iget-wide v3, v1, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;->val:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-nez v1, :cond_1c

    const-wide/16 v5, 0x1

    .line 1085
    :cond_1c
    sget-object v1, Landroid/net/connectivity/com/android/server/BpfNetMaps;->sConfigurationMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;

    invoke-direct {v3, v5, v6}, Landroid/net/connectivity/com/android/net/module/util/Struct$U32;-><init>(J)V

    invoke-interface {v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V

    .line 1087
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_33

    .line 1099
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;->mDeps:Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps$Dependencies;->synchronizeKernelRCU()I

    move-result v0

    .line 1100
    const-string v1, "synchronizeKernelRCU failed"

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->maybeThrow(ILjava/lang/String;)V

    return-void

    :catchall_33
    move-exception p0

    .line 1087
    :try_start_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    :try_start_35
    throw p0
    :try_end_36
    .catch Landroid/system/ErrnoException; {:try_start_35 .. :try_end_36} :catch_36

    :catch_36
    move-exception p0

    .line 1089
    new-instance v0, Landroid/os/ServiceSpecificException;

    iget p0, p0, Landroid/system/ErrnoException;->errno:I

    const-string v1, "Failed to swap active stats map"

    invoke-direct {v0, p0, v1}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method public updateUidLockdownRule(IZ)V
    .registers 6

    .line 1059
    const-string v0, "updateUidLockdownRule is not available on pre-T devices"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->throwIfPreT(Ljava/lang/String;)V

    .line 1061
    const-string v0, "updateUidLockdownRule"

    const-wide/16 v1, 0x100

    if-eqz p2, :cond_f

    .line 1062
    invoke-direct {p0, p1, v1, v2, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->addRule(IJLjava/lang/String;)V

    return-void

    .line 1064
    :cond_f
    invoke-direct {p0, p1, v1, v2, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removeRule(IJLjava/lang/String;)V

    return-void
.end method
