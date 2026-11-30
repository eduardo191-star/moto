.class public Landroid/net/connectivity/com/android/server/connectivity/FullScore;
.super Ljava/lang/Object;
.source "FullScore.java"


# static fields
.field static final MAX_CS_MANAGED_POLICY:I = 0x3f

.field static final MIN_CS_MANAGED_POLICY:I = 0x36

.field public static final POLICY_ACCEPT_UNVALIDATED:I = 0x3b

.field public static final POLICY_AVOIDED_WHEN_UNVALIDATED:I = 0x3a

.field public static final POLICY_EVER_EVALUATED:I = 0x37

.field public static final POLICY_EVER_USER_SELECTED:I = 0x3c

.field public static final POLICY_EVER_VALIDATED:I = 0x3e

.field public static final POLICY_IS_DESTROYED:I = 0x36

.field public static final POLICY_IS_INVINCIBLE:I = 0x38

.field public static final POLICY_IS_UNMETERED:I = 0x39

.field public static final POLICY_IS_VALIDATED:I = 0x3f

.field public static final POLICY_IS_VPN:I = 0x3d

.field private static final TAG:Ljava/lang/String; = "FullScore"

.field private static sMessageNames:Landroid/util/SparseArray;


# instance fields
.field private final mKeepConnectedReason:I

.field private final mPolicies:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x2

    .line 123
    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-class v2, Landroid/net/NetworkScore;

    aput-object v2, v0, v1

    const-string v1, "POLICY_"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/MessageUtils;->findMessageNames([Ljava/lang/Class;[Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->sMessageNames:Landroid/util/SparseArray;

    return-void
.end method

.method constructor <init>(JI)V
    .registers 4

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    .line 148
    iput p3, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mKeepConnectedReason:I

    return-void
.end method

.method public static fromNetworkScore(Landroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Landroid/net/NetworkAgentConfig;ZZZZZ)Landroid/net/connectivity/com/android/server/connectivity/FullScore;
    .registers 22

    move-object/from16 v0, p2

    .line 171
    invoke-virtual {p0}, Landroid/net/NetworkScore;->getPolicies()J

    move-result-wide v1

    .line 172
    invoke-virtual {p0}, Landroid/net/NetworkScore;->getKeepConnectedReason()I

    move-result p0

    const/16 v3, 0x10

    .line 173
    invoke-virtual {p1, v3}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v3

    const/4 v4, 0x4

    .line 174
    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v5

    iget-boolean v6, v0, Landroid/net/NetworkAgentConfig;->explicitlySelected:Z

    iget-boolean v7, v0, Landroid/net/NetworkAgentConfig;->acceptUnvalidated:Z

    const/16 v0, 0xb

    .line 178
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v9

    const/4 v11, 0x0

    move/from16 v4, p3

    move/from16 v8, p4

    move/from16 v10, p5

    move/from16 v12, p6

    move/from16 v13, p7

    move-wide v0, v1

    move v2, p0

    .line 171
    invoke-static/range {v0 .. v13}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->withPolicies(JIZZZZZZZZZZZ)Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    return-object p0
.end method

.method public static makeProspectiveScore(Landroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Z)Landroid/net/connectivity/com/android/server/connectivity/FullScore;
    .registers 19

    move-object/from16 v0, p1

    const/16 v1, 0xc

    .line 201
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v5

    const/4 v1, 0x4

    .line 205
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v7

    .line 218
    invoke-virtual/range {p0 .. p0}, Landroid/net/NetworkScore;->getLegacyInt()I

    move-result v0

    const/16 v1, 0x64

    if-le v0, v1, :cond_18

    const/4 v0, 0x1

    :goto_16
    move v13, v0

    goto :goto_1a

    :cond_18
    const/4 v0, 0x0

    goto :goto_16

    .line 223
    :goto_1a
    invoke-virtual/range {p0 .. p0}, Landroid/net/NetworkScore;->getPolicies()J

    move-result-wide v2

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    move v6, v5

    move/from16 v12, p2

    invoke-static/range {v2 .. v15}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->withPolicies(JIZZZZZZZZZZZ)Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object v0

    return-object v0
.end method

.method public static policyNameOf(I)Ljava/lang/String;
    .registers 4

    .line 128
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->sMessageNames:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_22

    .line 135
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown policy: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_22
    const/4 p0, 0x7

    .line 138
    invoke-virtual {v0, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static withPolicies(JIZZZZZZZZZZZ)Landroid/net/connectivity/com/android/server/connectivity/FullScore;
    .registers 19

    .line 275
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    const-wide v1, 0xfffffffdL

    and-long/2addr p0, v1

    const-wide/16 v1, 0x0

    if-eqz p3, :cond_f

    const-wide/high16 v3, -0x8000000000000000L

    goto :goto_10

    :cond_f
    move-wide v3, v1

    :goto_10
    or-long/2addr p0, v3

    if-eqz p4, :cond_16

    const-wide/high16 p3, 0x4000000000000000L    # 2.0

    goto :goto_17

    :cond_16
    move-wide p3, v1

    :goto_17
    or-long/2addr p0, p3

    if-eqz p5, :cond_1d

    const-wide/high16 p3, 0x2000000000000000L

    goto :goto_1e

    :cond_1d
    move-wide p3, v1

    :goto_1e
    or-long/2addr p0, p3

    if-eqz p6, :cond_24

    const-wide/high16 p3, 0x1000000000000000L

    goto :goto_25

    :cond_24
    move-wide p3, v1

    :goto_25
    or-long/2addr p0, p3

    if-eqz p7, :cond_2b

    const-wide/high16 p3, 0x800000000000000L

    goto :goto_2c

    :cond_2b
    move-wide p3, v1

    :goto_2c
    or-long/2addr p0, p3

    if-eqz p8, :cond_32

    const-wide/high16 p3, 0x400000000000000L

    goto :goto_33

    :cond_32
    move-wide p3, v1

    :goto_33
    or-long/2addr p0, p3

    if-eqz p9, :cond_39

    const-wide/high16 p3, 0x200000000000000L

    goto :goto_3a

    :cond_39
    move-wide p3, v1

    :goto_3a
    or-long/2addr p0, p3

    if-eqz p10, :cond_40

    const-wide/16 p3, 0x2

    goto :goto_41

    :cond_40
    move-wide p3, v1

    :goto_41
    or-long/2addr p0, p3

    if-eqz p11, :cond_47

    const-wide/high16 p3, 0x100000000000000L

    goto :goto_48

    :cond_47
    move-wide p3, v1

    :goto_48
    or-long/2addr p0, p3

    if-eqz p12, :cond_4e

    const-wide/high16 p3, 0x80000000000000L

    goto :goto_4f

    :cond_4e
    move-wide p3, v1

    :goto_4f
    or-long/2addr p0, p3

    if-eqz p13, :cond_54

    const-wide/high16 v1, 0x40000000000000L

    :cond_54
    or-long/2addr p0, v1

    .line 286
    invoke-direct {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;-><init>(JI)V

    return-object v0
.end method


# virtual methods
.method public asValidated()Landroid/net/connectivity/com/android/server/connectivity/FullScore;
    .registers 6

    .line 303
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    const-wide/high16 v3, -0x8000000000000000L

    or-long/2addr v1, v3

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mKeepConnectedReason:I

    invoke-direct {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;-><init>(JI)V

    return-object v0
.end method

.method public describeDifferencesFrom(Landroid/net/connectivity/com/android/server/connectivity/FullScore;)Ljava/lang/String;
    .registers 5

    if-nez p1, :cond_5

    const-wide/16 v0, 0x0

    goto :goto_7

    .line 359
    :cond_5
    iget-wide v0, p1, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    .line 360
    :goto_7
    iget-wide p0, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/FullScore$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/connectivity/FullScore$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1, p0, p1, v2}, Landroid/net/connectivity/com/android/net/module/util/BitUtils;->describeDifferences(JJLandroid/net/connectivity/com/android/net/module/util/BitUtils$NameOf;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_24

    .line 336
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_24

    .line 338
    :cond_12
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    .line 340
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    iget-wide v4, p1, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1d

    return v1

    .line 341
    :cond_1d
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mKeepConnectedReason:I

    iget p1, p1, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mKeepConnectedReason:I

    if-ne p0, p1, :cond_24

    return v0

    :cond_24
    :goto_24
    return v1
.end method

.method public getKeepConnectedReason()I
    .registers 1

    .line 330
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mKeepConnectedReason:I

    return p0
.end method

.method public getPoliciesInternal()J
    .registers 3

    .line 315
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    return-wide v0
.end method

.method public hasPolicy(I)Z
    .registers 6

    .line 323
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    const-wide/16 v2, 0x1

    shl-long p0, v2, p1

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, v0, p0

    if-eqz p0, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 5

    .line 346
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    long-to-int v2, v0

    mul-int/lit8 v2, v2, 0x2

    const/16 v3, 0x20

    ushr-long/2addr v0, v3

    long-to-int v0, v0

    mul-int/lit8 v0, v0, 0x3

    add-int/2addr v2, v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mKeepConnectedReason:I

    mul-int/lit8 p0, p0, 0x5

    add-int/2addr v2, p0

    return v2
.end method

.method public mixInScore(Landroid/net/NetworkCapabilities;Landroid/net/NetworkAgentConfig;ZZZZZ)Landroid/net/connectivity/com/android/server/connectivity/FullScore;
    .registers 22

    move-object/from16 v0, p2

    .line 246
    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mKeepConnectedReason:I

    const/16 v3, 0x10

    .line 247
    invoke-virtual {p1, v3}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v3

    const/4 v4, 0x4

    .line 248
    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v5

    iget-boolean v6, v0, Landroid/net/NetworkAgentConfig;->explicitlySelected:Z

    iget-boolean v7, v0, Landroid/net/NetworkAgentConfig;->acceptUnvalidated:Z

    const/16 v0, 0xb

    .line 252
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v9

    const/4 v11, 0x0

    move/from16 v4, p3

    move/from16 v8, p4

    move/from16 v10, p5

    move/from16 v12, p6

    move/from16 v13, p7

    move-wide v0, v1

    move v2, p0

    .line 246
    invoke-static/range {v0 .. v13}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->withPolicies(JIZZZZZZZZZZZ)Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 367
    new-instance v0, Ljava/util/StringJoiner;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ; KeepConnected : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mKeepConnectedReason:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "&"

    const-string v3, "Score(Policies : "

    invoke-direct {v0, v2, v3, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    :goto_1f
    const/4 v2, 0x4

    if-gt v1, v2, :cond_32

    .line 373
    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->policyNameOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_32
    const/16 v1, 0x36

    :goto_34
    const/16 v2, 0x3f

    if-gt v1, v2, :cond_48

    .line 376
    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->policyNameOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_34

    .line 378
    :cond_48
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public withYieldToBadWiFi(Z)Landroid/net/connectivity/com/android/server/connectivity/FullScore;
    .registers 7

    .line 294
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    .line 295
    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mPolicies:J

    if-eqz p1, :cond_a

    const-wide/16 v3, 0x2

    or-long/2addr v1, v3

    goto :goto_d

    :cond_a
    const-wide/16 v3, -0x3

    and-long/2addr v1, v3

    :goto_d
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mKeepConnectedReason:I

    invoke-direct {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;-><init>(JI)V

    return-object v0
.end method
