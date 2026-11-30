.class public final Lcom/android/org/conscrypt/metrics/StatsLogImpl;
.super Ljava/lang/Object;
.source "StatsLogImpl.java"

# interfaces
.implements Lcom/android/org/conscrypt/metrics/StatsLog;


# static fields
.field private static final blacklist INSTANCE:Lcom/android/org/conscrypt/metrics/StatsLog;

.field private static final blacklist sdkVersionBiggerThan32:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 55
    new-instance v0, Lcom/android/org/conscrypt/metrics/StatsLogImpl;

    invoke-direct {v0}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;-><init>()V

    sput-object v0, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->INSTANCE:Lcom/android/org/conscrypt/metrics/StatsLog;

    .line 165
    const/16 v0, 0x20

    invoke-static {v0}, Lcom/android/org/conscrypt/Platform;->isSdkGreater(I)Z

    move-result v0

    sput-boolean v0, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->sdkVersionBiggerThan32:Z

    .line 166
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist blocklistOriginToMetrics(Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;)I
    .registers 3
    .param p0, "origin"    # Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    .line 139
    sget-object v0, Lcom/android/org/conscrypt/metrics/StatsLogImpl$1;->$SwitchMap$com$android$org$conscrypt$CertBlocklistEntry$Origin:[I

    invoke-virtual {p0}, Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_1a

    .line 153
    const/4 v0, 0x0

    return v0

    .line 151
    :pswitch_d
    const/4 v0, 0x6

    return v0

    .line 149
    :pswitch_f
    const/4 v0, 0x5

    return v0

    .line 147
    :pswitch_11
    const/4 v0, 0x4

    return v0

    .line 145
    :pswitch_13
    const/4 v0, 0x3

    return v0

    .line 143
    :pswitch_15
    const/4 v0, 0x2

    return v0

    .line 141
    :pswitch_17
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
    .end packed-switch
.end method

.method public static blacklist getInstance()Lcom/android/org/conscrypt/metrics/StatsLog;
    .registers 1

    .line 58
    sget-object v0, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->INSTANCE:Lcom/android/org/conscrypt/metrics/StatsLog;

    return-object v0
.end method

.method private static blacklist getUid()I
    .registers 3

    .line 111
    invoke-static {}, Lcom/android/org/conscrypt/Platform;->getUids()[I

    move-result-object v0

    .line 112
    .local v0, "uids":[I
    const/4 v1, 0x0

    if-eqz v0, :cond_d

    array-length v2, v0

    if-eqz v2, :cond_d

    .line 113
    aget v1, v0, v1

    return v1

    .line 115
    :cond_d
    return v1
.end method

.method private static blacklist logStoreStateToMetricsState(Lcom/android/org/conscrypt/ct/LogStore$State;)I
    .registers 3
    .param p0, "state"    # Lcom/android/org/conscrypt/ct/LogStore$State;

    .line 72
    sget-object v0, Lcom/android/org/conscrypt/metrics/StatsLogImpl$1;->$SwitchMap$com$android$org$conscrypt$ct$LogStore$State:[I

    invoke-virtual {p0}, Lcom/android/org/conscrypt/ct/LogStore$State;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_16

    .line 85
    return v1

    .line 83
    :pswitch_d
    const/4 v0, 0x4

    return v0

    .line 81
    :pswitch_f
    const/4 v0, 0x1

    return v0

    .line 79
    :pswitch_11
    const/4 v0, 0x3

    return v0

    .line 77
    :pswitch_13
    const/4 v0, 0x2

    return v0

    .line 75
    :pswitch_15
    return v1

    :pswitch_data_16
    .packed-switch 0x1
        :pswitch_15
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
    .end packed-switch
.end method

.method private static blacklist policyComplianceToMetrics(Lcom/android/org/conscrypt/ct/VerificationResult;Lcom/android/org/conscrypt/ct/PolicyCompliance;)I
    .registers 3
    .param p0, "result"    # Lcom/android/org/conscrypt/ct/VerificationResult;
    .param p1, "compliance"    # Lcom/android/org/conscrypt/ct/PolicyCompliance;

    .line 98
    sget-object v0, Lcom/android/org/conscrypt/ct/PolicyCompliance;->COMPLY:Lcom/android/org/conscrypt/ct/PolicyCompliance;

    if-ne p1, v0, :cond_6

    .line 99
    const/4 v0, 0x1

    return v0

    .line 100
    :cond_6
    invoke-virtual {p0}, Lcom/android/org/conscrypt/ct/VerificationResult;->getValidSCTs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_12

    .line 101
    const/4 v0, 0x3

    return v0

    .line 102
    :cond_12
    sget-object v0, Lcom/android/org/conscrypt/ct/PolicyCompliance;->NOT_ENOUGH_SCTS:Lcom/android/org/conscrypt/ct/PolicyCompliance;

    if-eq p1, v0, :cond_21

    sget-object v0, Lcom/android/org/conscrypt/ct/PolicyCompliance;->NOT_ENOUGH_DIVERSE_SCTS:Lcom/android/org/conscrypt/ct/PolicyCompliance;

    if-eq p1, v0, :cond_21

    sget-object v0, Lcom/android/org/conscrypt/ct/PolicyCompliance;->NO_RFC6962_LOG:Lcom/android/org/conscrypt/ct/PolicyCompliance;

    if-ne p1, v0, :cond_1f

    goto :goto_21

    .line 107
    :cond_1f
    const/4 v0, 0x0

    return v0

    .line 105
    :cond_21
    :goto_21
    const/4 v0, 0x4

    return v0
.end method

.method private blacklist write(IIII)V
    .registers 5
    .param p1, "atomId"    # I
    .param p2, "origin"    # I
    .param p3, "index"    # I
    .param p4, "uid"    # I

    .line 201
    invoke-static {p1, p2, p3, p4}, Lcom/android/org/conscrypt/metrics/ConscryptStatsLog;->write(IIII)V

    .line 202
    return-void
.end method

.method private blacklist write(IIIIII)V
    .registers 7
    .param p1, "atomId"    # I
    .param p2, "status"    # I
    .param p3, "loadedCompatVersion"    # I
    .param p4, "minCompatVersionAvailable"    # I
    .param p5, "majorVersion"    # I
    .param p6, "minorVersion"    # I

    .line 189
    invoke-static/range {p1 .. p6}, Lcom/android/org/conscrypt/metrics/ConscryptStatsLog;->write(IIIIII)V

    .line 191
    return-void
.end method

.method private blacklist write(IIIIIIIIII)V
    .registers 11
    .param p1, "atomId"    # I
    .param p2, "verificationResult"    # I
    .param p3, "verificationReason"    # I
    .param p4, "policyCompatVersion"    # I
    .param p5, "majorVersion"    # I
    .param p6, "minorVersion"    # I
    .param p7, "numEmbeddedScts"    # I
    .param p8, "numOcspScts"    # I
    .param p9, "numTlsScts"    # I
    .param p10, "uid"    # I

    .line 196
    invoke-static/range {p1 .. p10}, Lcom/android/org/conscrypt/metrics/ConscryptStatsLog;->write(IIIIIIIIII)V

    .line 198
    return-void
.end method

.method private blacklist write(IZIIII[I)V
    .registers 10
    .param p1, "atomId"    # I
    .param p2, "success"    # Z
    .param p3, "protocol"    # I
    .param p4, "cipherSuite"    # I
    .param p5, "duration"    # I
    .param p6, "source"    # I
    .param p7, "uids"    # [I

    .line 171
    sget-boolean v0, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->sdkVersionBiggerThan32:Z

    if-nez v0, :cond_25

    .line 172
    invoke-static {}, Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent;->newBuilder()Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    move-result-object v0

    .line 173
    .local v0, "builder":Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;
    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 174
    invoke-virtual {v0, p2}, Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeBoolean(Z)Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 175
    invoke-virtual {v0, p3}, Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 176
    invoke-virtual {v0, p4}, Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 177
    invoke-virtual {v0, p5}, Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 178
    invoke-virtual {v0, p6}, Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 180
    invoke-virtual {v0}, Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;->usePooledBuffer()V

    .line 181
    invoke-virtual {v0}, Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;->build()Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent;

    move-result-object v1

    invoke-static {v1}, Lcom/android/org/conscrypt/metrics/ReflexiveStatsLog;->write(Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent;)V

    .line 182
    .end local v0    # "builder":Lcom/android/org/conscrypt/metrics/ReflexiveStatsEvent$Builder;
    goto :goto_28

    .line 183
    :cond_25
    invoke-static/range {p1 .. p7}, Lcom/android/org/conscrypt/metrics/ConscryptStatsLog;->write(IZIIII[I)V

    .line 185
    :goto_28
    return-void
.end method


# virtual methods
.method public blacklist countTlsHandshake(ZLjava/lang/String;Ljava/lang/String;J)V
    .registers 16
    .param p1, "success"    # Z
    .param p2, "protocol"    # Ljava/lang/String;
    .param p3, "cipherSuite"    # Ljava/lang/String;
    .param p4, "duration"    # J

    .line 64
    invoke-static {p2}, Lcom/android/org/conscrypt/metrics/Protocol;->forName(Ljava/lang/String;)Lcom/android/org/conscrypt/metrics/Protocol;

    move-result-object v0

    .line 65
    .local v0, "proto":Lcom/android/org/conscrypt/metrics/Protocol;
    invoke-static {p3}, Lcom/android/org/conscrypt/metrics/CipherSuite;->forName(Ljava/lang/String;)Lcom/android/org/conscrypt/metrics/CipherSuite;

    move-result-object v1

    .line 67
    .local v1, "suite":Lcom/android/org/conscrypt/metrics/CipherSuite;
    invoke-virtual {v0}, Lcom/android/org/conscrypt/metrics/Protocol;->getId()I

    move-result v5

    invoke-virtual {v1}, Lcom/android/org/conscrypt/metrics/CipherSuite;->getId()I

    move-result v6

    long-to-int v7, p4

    .line 68
    invoke-static {}, Lcom/android/org/conscrypt/Platform;->getStatsSource()Lcom/android/org/conscrypt/metrics/Source;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/org/conscrypt/metrics/Source;->getId()I

    move-result v8

    invoke-static {}, Lcom/android/org/conscrypt/Platform;->getUids()[I

    move-result-object v9

    .line 67
    const/16 v3, 0x13d

    move-object v2, p0

    move v4, p1

    .end local p1    # "success":Z
    .local v4, "success":Z
    invoke-direct/range {v2 .. v9}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->write(IZIIII[I)V

    .line 69
    return-void
.end method

.method public blacklist reportBlocklistHit(Lcom/android/org/conscrypt/CertBlocklistEntry;)V
    .registers 6
    .param p1, "entry"    # Lcom/android/org/conscrypt/CertBlocklistEntry;

    .line 158
    invoke-interface {p1}, Lcom/android/org/conscrypt/CertBlocklistEntry;->getOrigin()Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->blocklistOriginToMetrics(Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;)I

    move-result v0

    .line 159
    invoke-interface {p1}, Lcom/android/org/conscrypt/CertBlocklistEntry;->getIndex()I

    move-result v1

    invoke-static {}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->getUid()I

    move-result v2

    .line 158
    const/16 v3, 0x477

    invoke-direct {p0, v3, v0, v1, v2}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->write(IIII)V

    .line 160
    return-void
.end method

.method public blacklist reportCTVerificationResult(Lcom/android/org/conscrypt/ct/LogStore;Lcom/android/org/conscrypt/ct/VerificationResult;Lcom/android/org/conscrypt/ct/PolicyCompliance;Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;)V
    .registers 29
    .param p1, "store"    # Lcom/android/org/conscrypt/ct/LogStore;
    .param p2, "result"    # Lcom/android/org/conscrypt/ct/VerificationResult;
    .param p3, "compliance"    # Lcom/android/org/conscrypt/ct/PolicyCompliance;
    .param p4, "reason"    # Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;

    .line 121
    invoke-interface/range {p1 .. p1}, Lcom/android/org/conscrypt/ct/LogStore;->getState()Lcom/android/org/conscrypt/ct/LogStore$State;

    move-result-object v0

    sget-object v1, Lcom/android/org/conscrypt/ct/LogStore$State;->NOT_FOUND:Lcom/android/org/conscrypt/ct/LogStore$State;

    if-eq v0, v1, :cond_65

    .line 122
    invoke-interface/range {p1 .. p1}, Lcom/android/org/conscrypt/ct/LogStore;->getState()Lcom/android/org/conscrypt/ct/LogStore$State;

    move-result-object v0

    sget-object v1, Lcom/android/org/conscrypt/ct/LogStore$State;->MALFORMED:Lcom/android/org/conscrypt/ct/LogStore$State;

    if-ne v0, v1, :cond_11

    goto :goto_65

    .line 126
    :cond_11
    invoke-interface/range {p1 .. p1}, Lcom/android/org/conscrypt/ct/LogStore;->getState()Lcom/android/org/conscrypt/ct/LogStore$State;

    move-result-object v0

    sget-object v1, Lcom/android/org/conscrypt/ct/LogStore$State;->NON_COMPLIANT:Lcom/android/org/conscrypt/ct/LogStore$State;

    if-ne v0, v1, :cond_31

    .line 127
    nop

    .line 129
    invoke-virtual/range {p4 .. p4}, Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;->getId()I

    move-result v5

    invoke-static {}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->getUid()I

    move-result v12

    .line 127
    const/16 v3, 0x3dd

    const/4 v4, 0x6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v12}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->write(IIIIIIIIII)V

    goto :goto_82

    .line 130
    :cond_31
    invoke-interface/range {p1 .. p1}, Lcom/android/org/conscrypt/ct/LogStore;->getState()Lcom/android/org/conscrypt/ct/LogStore$State;

    move-result-object v0

    sget-object v1, Lcom/android/org/conscrypt/ct/LogStore$State;->COMPLIANT:Lcom/android/org/conscrypt/ct/LogStore$State;

    if-ne v0, v1, :cond_82

    .line 131
    invoke-static/range {p2 .. p3}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->policyComplianceToMetrics(Lcom/android/org/conscrypt/ct/VerificationResult;Lcom/android/org/conscrypt/ct/PolicyCompliance;)I

    move-result v15

    .line 132
    .local v15, "comp":I
    invoke-virtual/range {p4 .. p4}, Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;->getId()I

    move-result v16

    .line 133
    invoke-interface/range {p1 .. p1}, Lcom/android/org/conscrypt/ct/LogStore;->getCompatVersion()I

    move-result v17

    invoke-interface/range {p1 .. p1}, Lcom/android/org/conscrypt/ct/LogStore;->getMajorVersion()I

    move-result v18

    invoke-interface/range {p1 .. p1}, Lcom/android/org/conscrypt/ct/LogStore;->getMinorVersion()I

    move-result v19

    .line 134
    invoke-virtual/range {p2 .. p2}, Lcom/android/org/conscrypt/ct/VerificationResult;->numCertSCTs()I

    move-result v20

    invoke-virtual/range {p2 .. p2}, Lcom/android/org/conscrypt/ct/VerificationResult;->numOCSPSCTs()I

    move-result v21

    invoke-virtual/range {p2 .. p2}, Lcom/android/org/conscrypt/ct/VerificationResult;->numTlsSCTs()I

    move-result v22

    invoke-static {}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->getUid()I

    move-result v23

    .line 132
    const/16 v14, 0x3dd

    move-object/from16 v13, p0

    invoke-direct/range {v13 .. v23}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->write(IIIIIIIIII)V

    goto :goto_82

    .line 123
    .end local v15    # "comp":I
    :cond_65
    :goto_65
    nop

    .line 125
    invoke-virtual/range {p4 .. p4}, Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;->getId()I

    move-result v16

    invoke-static {}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->getUid()I

    move-result v23

    .line 123
    const/16 v14, 0x3dd

    const/4 v15, 0x5

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v13, p0

    invoke-direct/range {v13 .. v23}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->write(IIIIIIIIII)V

    .line 136
    :cond_82
    :goto_82
    return-void
.end method

.method public blacklist updateCTLogListStatusChanged(Lcom/android/org/conscrypt/ct/LogStore;)V
    .registers 10
    .param p1, "logStore"    # Lcom/android/org/conscrypt/ct/LogStore;

    .line 90
    invoke-interface {p1}, Lcom/android/org/conscrypt/ct/LogStore;->getState()Lcom/android/org/conscrypt/ct/LogStore$State;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->logStoreStateToMetricsState(Lcom/android/org/conscrypt/ct/LogStore$State;)I

    move-result v3

    .line 91
    .local v3, "state":I
    invoke-interface {p1}, Lcom/android/org/conscrypt/ct/LogStore;->getCompatVersion()I

    move-result v4

    .line 92
    invoke-interface {p1}, Lcom/android/org/conscrypt/ct/LogStore;->getMinCompatVersionAvailable()I

    move-result v5

    invoke-interface {p1}, Lcom/android/org/conscrypt/ct/LogStore;->getMajorVersion()I

    move-result v6

    .line 93
    invoke-interface {p1}, Lcom/android/org/conscrypt/ct/LogStore;->getMinorVersion()I

    move-result v7

    .line 91
    const/16 v2, 0x3a6

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/android/org/conscrypt/metrics/StatsLogImpl;->write(IIIIII)V

    .line 94
    return-void
.end method
