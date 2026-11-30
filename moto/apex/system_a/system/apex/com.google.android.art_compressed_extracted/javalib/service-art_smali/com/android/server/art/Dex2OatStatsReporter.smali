.class public abstract Lcom/android/server/art/Dex2OatStatsReporter;
.super Ljava/lang/Object;
.source "Dex2OatStatsReporter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;,
        Lcom/android/server/art/Dex2OatStatsReporter$Session;
    }
.end annotation


# direct methods
.method static bridge synthetic -$$Nest$smgetApkType(Lcom/android/server/art/model/DetailedDexInfo;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/art/Dex2OatStatsReporter;->getApkType(Lcom/android/server/art/model/DetailedDexInfo;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smtranslateCompilationReason(Ljava/lang/String;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/art/Dex2OatStatsReporter;->translateCompilationReason(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smtranslateCompilerFilter(Ljava/lang/String;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/art/Dex2OatStatsReporter;->translateCompilerFilter(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smtranslateDexMetadataType(I)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/art/Dex2OatStatsReporter;->translateDexMetadataType(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smtranslateIsa(Ljava/lang/String;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/art/Dex2OatStatsReporter;->translateIsa(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static getApkType(Lcom/android/server/art/model/DetailedDexInfo;)I
    .registers 2

    .line 150
    instance-of v0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    if-eqz v0, :cond_10

    check-cast p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    .line 151
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x2

    return p0

    .line 154
    :cond_10
    instance-of p0, p0, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    if-eqz p0, :cond_16

    const/4 p0, 0x3

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static translateCompilationReason(Ljava/lang/String;)I
    .registers 10

    .line 72
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0xc

    const/16 v2, 0x8

    const/4 v3, 0x7

    const/4 v4, 0x6

    const/4 v5, 0x5

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, -0x1

    sparse-switch v0, :sswitch_data_d0

    goto/16 :goto_b1

    :sswitch_16
    const-string v0, "install-bulk-downgraded"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_20

    goto/16 :goto_b1

    :cond_20
    move v8, v1

    goto/16 :goto_b1

    :sswitch_23
    const-string v0, "install-fast"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2d

    goto/16 :goto_b1

    :cond_2d
    const/16 v8, 0xb

    goto/16 :goto_b1

    :sswitch_31
    const-string v0, "install-bulk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3b

    goto/16 :goto_b1

    :cond_3b
    const/16 v8, 0xa

    goto/16 :goto_b1

    :sswitch_3f
    const-string v0, "install"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_49

    goto/16 :goto_b1

    :cond_49
    const/16 v8, 0x9

    goto/16 :goto_b1

    :sswitch_4d
    const-string v0, "install-bulk-secondary-downgraded"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_57

    goto/16 :goto_b1

    :cond_57
    move v8, v2

    goto/16 :goto_b1

    :sswitch_5a
    const-string v0, "cmdline"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_63

    goto :goto_b1

    :cond_63
    move v8, v3

    goto :goto_b1

    :sswitch_65
    const-string v0, "inactive"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6e

    goto :goto_b1

    :cond_6e
    move v8, v4

    goto :goto_b1

    :sswitch_70
    const-string v0, "install-bulk-secondary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_79

    goto :goto_b1

    :cond_79
    move v8, v5

    goto :goto_b1

    :sswitch_7b
    const-string v0, "first-boot"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_84

    goto :goto_b1

    :cond_84
    const/4 v8, 0x4

    goto :goto_b1

    :sswitch_86
    const-string v0, "boot-after-ota"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8f

    goto :goto_b1

    :cond_8f
    move v8, v6

    goto :goto_b1

    :sswitch_91
    const-string v0, "boot-after-mainline-update"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9a

    goto :goto_b1

    :cond_9a
    move v8, v7

    goto :goto_b1

    :sswitch_9c
    const-string v0, "ab-ota"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a5

    goto :goto_b1

    :cond_a5
    const/4 v8, 0x1

    goto :goto_b1

    :sswitch_a7
    const-string v0, "bg-dexopt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b0

    goto :goto_b1

    :cond_b0
    const/4 v8, 0x0

    :goto_b1
    packed-switch v8, :pswitch_data_106

    return v7

    :pswitch_b5
    const/16 p0, 0xf

    return p0

    :pswitch_b8
    return v1

    :pswitch_b9
    const/16 p0, 0xd

    return p0

    :pswitch_bc
    return v5

    :pswitch_bd
    const/16 p0, 0x10

    return p0

    :pswitch_c0
    const/16 p0, 0x13

    return p0

    :pswitch_c3
    return v2

    :pswitch_c4
    const/16 p0, 0xe

    return p0

    :pswitch_c7
    return v6

    :pswitch_c8
    const/16 p0, 0x11

    return p0

    :pswitch_cb
    const/16 p0, 0x15

    return p0

    :pswitch_ce
    return v3

    :pswitch_cf
    return v4

    :sswitch_data_d0
    .sparse-switch
        -0x754fea3c -> :sswitch_a7
        -0x54fec890 -> :sswitch_9c
        -0x47de9523 -> :sswitch_91
        -0x23098d70 -> :sswitch_86
        -0xc5e4811 -> :sswitch_7b
        0x10534eb -> :sswitch_70
        0x1785c6b -> :sswitch_65
        0x34bd042e -> :sswitch_5a
        0x5ce564b1 -> :sswitch_4d
        0x74ae259b -> :sswitch_3f
        0x76889604 -> :sswitch_31
        0x768a1d4e -> :sswitch_23
        0x778489f8 -> :sswitch_16
    .end sparse-switch

    :pswitch_data_106
    .packed-switch 0x0
        :pswitch_cf
        :pswitch_ce
        :pswitch_cb
        :pswitch_c8
        :pswitch_c7
        :pswitch_c4
        :pswitch_c3
        :pswitch_c0
        :pswitch_bd
        :pswitch_bc
        :pswitch_b9
        :pswitch_b8
        :pswitch_b5
    .end packed-switch
.end method

.method private static translateCompilerFilter(Ljava/lang/String;)I
    .registers 8

    .line 42
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x7

    const/4 v3, 0x5

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, -0x1

    sparse-switch v0, :sswitch_data_8e

    goto/16 :goto_77

    :sswitch_13
    const-string v0, "everything"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto/16 :goto_77

    :cond_1d
    move v6, v1

    goto/16 :goto_77

    :sswitch_20
    const-string v0, "space-profile"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    goto :goto_77

    :cond_29
    move v6, v2

    goto :goto_77

    :sswitch_2b
    const-string v0, "speed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto :goto_77

    :cond_34
    const/4 v6, 0x6

    goto :goto_77

    :sswitch_36
    const-string v0, "space"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3f

    goto :goto_77

    :cond_3f
    move v6, v3

    goto :goto_77

    :sswitch_41
    const-string v0, "skip"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4a

    goto :goto_77

    :cond_4a
    const/4 v6, 0x4

    goto :goto_77

    :sswitch_4c
    const-string v0, "verify"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_55

    goto :goto_77

    :cond_55
    move v6, v4

    goto :goto_77

    :sswitch_57
    const-string v0, "speed-profile"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_60

    goto :goto_77

    :cond_60
    move v6, v5

    goto :goto_77

    :sswitch_62
    const-string v0, "everything-profile"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6b

    goto :goto_77

    :cond_6b
    const/4 v6, 0x1

    goto :goto_77

    :sswitch_6d
    const-string v0, "assume-verified"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_76

    goto :goto_77

    :cond_76
    const/4 v6, 0x0

    :goto_77
    packed-switch v6, :pswitch_data_b4

    return v5

    :pswitch_7b
    const/16 p0, 0xc

    return p0

    :pswitch_7e
    return v2

    :pswitch_7f
    const/16 p0, 0xa

    return p0

    :pswitch_82
    return v1

    :pswitch_83
    const/16 p0, 0x10

    return p0

    :pswitch_86
    return v3

    :pswitch_87
    const/16 p0, 0x9

    return p0

    :pswitch_8a
    const/16 p0, 0xb

    return p0

    :pswitch_8d
    return v4

    :sswitch_data_8e
    .sparse-switch
        -0x74ad4b37 -> :sswitch_6d
        -0x6b7d2b71 -> :sswitch_62
        -0x4358c9dd -> :sswitch_57
        -0x30df7787 -> :sswitch_4c
        0x35e57f -> :sswitch_41
        0x688f106 -> :sswitch_36
        0x6890047 -> :sswitch_2b
        0x14c5f7e2 -> :sswitch_20
        0x17efcab3 -> :sswitch_13
    .end sparse-switch

    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_8d
        :pswitch_8a
        :pswitch_87
        :pswitch_86
        :pswitch_83
        :pswitch_82
        :pswitch_7f
        :pswitch_7e
        :pswitch_7b
    .end packed-switch
.end method

.method private static translateDexMetadataType(I)I
    .registers 3

    .line 0
    const/4 v0, 0x0

    if-eqz p0, :cond_14

    const/4 v1, 0x1

    if-eq p0, v1, :cond_13

    const/4 v1, 0x2

    if-eq p0, v1, :cond_13

    const/4 v1, 0x3

    if-eq p0, v1, :cond_13

    const/4 v1, 0x4

    if-eq p0, v1, :cond_13

    const/4 v1, 0x5

    if-eq p0, v1, :cond_13

    return v0

    :cond_13
    return v1

    :cond_14
    return v0
.end method

.method private static translateIsa(Ljava/lang/String;)I
    .registers 8

    .line 119
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    sparse-switch v0, :sswitch_data_52

    goto :goto_47

    :sswitch_11
    const-string v0, "riscv64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1a

    goto :goto_47

    :cond_1a
    move v6, v1

    goto :goto_47

    :sswitch_1c
    const-string v0, "arm64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    goto :goto_47

    :cond_25
    move v6, v2

    goto :goto_47

    :sswitch_27
    const-string v0, "x86"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_30

    goto :goto_47

    :cond_30
    move v6, v3

    goto :goto_47

    :sswitch_32
    const-string v0, "arm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3b

    goto :goto_47

    :cond_3b
    move v6, v4

    goto :goto_47

    :sswitch_3d
    const-string v0, "x86_64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_46

    goto :goto_47

    :cond_46
    move v6, v5

    :goto_47
    packed-switch v6, :pswitch_data_68

    return v5

    :pswitch_4b
    const/4 p0, 0x7

    return p0

    :pswitch_4d
    return v3

    :pswitch_4e
    return v2

    :pswitch_4f
    return v4

    :pswitch_50
    return v1

    nop

    :sswitch_data_52
    .sparse-switch
        -0x300b59d9 -> :sswitch_3d
        0x17a5c -> :sswitch_32
        0x1c976 -> :sswitch_27
        0x58c5a1a -> :sswitch_1c
        0x48368d8d -> :sswitch_11
    .end sparse-switch

    :pswitch_data_68
    .packed-switch 0x0
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4b
    .end packed-switch
.end method
