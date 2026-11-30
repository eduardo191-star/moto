.class public Lcom/android/server/art/ReasonMapping;
.super Ljava/lang/Object;
.source "ReasonMapping.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/ReasonMapping$BootReason;,
        Lcom/android/server/art/ReasonMapping$BatchDexoptReason;
    }
.end annotation


# static fields
.field public static final BATCH_DEXOPT_REASONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final BOOT_REASONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final REASONS_FOR_INSTALL:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final REASON_BG_DEXOPT:Ljava/lang/String; = "bg-dexopt"

.field public static final REASON_BOOT_AFTER_MAINLINE_UPDATE:Ljava/lang/String; = "boot-after-mainline-update"

.field public static final REASON_BOOT_AFTER_OTA:Ljava/lang/String; = "boot-after-ota"

.field public static final REASON_CMDLINE:Ljava/lang/String; = "cmdline"

.field public static final REASON_FIRST_BOOT:Ljava/lang/String; = "first-boot"

.field public static final REASON_INACTIVE:Ljava/lang/String; = "inactive"

.field public static final REASON_INSTALL:Ljava/lang/String; = "install"

.field public static final REASON_INSTALL_BULK:Ljava/lang/String; = "install-bulk"

.field public static final REASON_INSTALL_BULK_DOWNGRADED:Ljava/lang/String; = "install-bulk-downgraded"

.field public static final REASON_INSTALL_BULK_SECONDARY:Ljava/lang/String; = "install-bulk-secondary"

.field public static final REASON_INSTALL_BULK_SECONDARY_DOWNGRADED:Ljava/lang/String; = "install-bulk-secondary-downgraded"

.field public static final REASON_INSTALL_FAST:Ljava/lang/String; = "install-fast"

.field public static final REASON_POST_UNATTENDED_REBOOT:Ljava/lang/String; = "post-ur"

.field public static final REASON_PRE_REBOOT_DEXOPT:Ljava/lang/String; = "ab-ota"


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 89
    const-string v4, "install-bulk-downgraded"

    const-string v5, "install-bulk-secondary-downgraded"

    const-string v0, "install"

    const-string v1, "install-fast"

    const-string v2, "install-bulk"

    const-string v3, "install-bulk-secondary"

    invoke-static/range {v0 .. v5}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/ReasonMapping;->REASONS_FOR_INSTALL:Ljava/util/Set;

    .line 95
    const-string v5, "ab-ota"

    const-string v6, "post-ur"

    .line 96
    const-string v1, "first-boot"

    const-string v2, "boot-after-ota"

    const-string v3, "boot-after-mainline-update"

    const-string v4, "bg-dexopt"

    invoke-static/range {v1 .. v6}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/ReasonMapping;->BATCH_DEXOPT_REASONS:Ljava/util/Set;

    .line 100
    const-string v0, "boot-after-ota"

    const-string v1, "boot-after-mainline-update"

    .line 101
    const-string v2, "first-boot"

    invoke-static {v2, v0, v1}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/ReasonMapping;->BOOT_REASONS:Ljava/util/Set;

    return-void
.end method

.method public static getCompilationReasonValueForFrameworkStatsReporting(Ljava/lang/String;)I
    .registers 25

    move-object/from16 v0, p0

    .line 286
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/16 v2, 0x18

    const/16 v3, 0x17

    const/16 v4, 0x16

    const/16 v5, 0x14

    const/16 v6, 0x13

    const/16 v7, 0x12

    const/16 v8, 0x11

    const/16 v9, 0x10

    const/16 v10, 0xf

    const/16 v11, 0xe

    const/16 v12, 0xd

    const/16 v13, 0xc

    const/16 v14, 0xb

    const/16 v15, 0xa

    const/16 v16, 0x9

    const/16 v17, 0x7

    const/16 v18, 0x6

    const/16 v19, 0x5

    const/16 v20, 0x4

    const/16 v21, 0x2

    const/16 v22, 0x1

    const/16 v23, -0x1

    sparse-switch v1, :sswitch_data_1b0

    goto/16 :goto_188

    :sswitch_3a
    const-string v1, "install-bulk-downgraded"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_44

    goto/16 :goto_188

    :cond_44
    move/from16 v23, v2

    goto/16 :goto_188

    :sswitch_48
    const-string v1, "install-fast"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    goto/16 :goto_188

    :cond_52
    move/from16 v23, v3

    goto/16 :goto_188

    :sswitch_56
    const-string v1, "install-bulk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_60

    goto/16 :goto_188

    :cond_60
    move/from16 v23, v4

    goto/16 :goto_188

    :sswitch_64
    const-string v1, "install"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6e

    goto/16 :goto_188

    :cond_6e
    const/16 v23, 0x15

    goto/16 :goto_188

    :sswitch_72
    const-string v1, "install-bulk-secondary-downgraded-dm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7c

    goto/16 :goto_188

    :cond_7c
    move/from16 v23, v5

    goto/16 :goto_188

    :sswitch_80
    const-string v1, "install-bulk-downgraded-dm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8a

    goto/16 :goto_188

    :cond_8a
    move/from16 v23, v6

    goto/16 :goto_188

    :sswitch_8e
    const-string v1, "install-bulk-secondary-downgraded"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_98

    goto/16 :goto_188

    :cond_98
    move/from16 v23, v7

    goto/16 :goto_188

    :sswitch_9c
    const-string v1, "install-dm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a6

    goto/16 :goto_188

    :cond_a6
    move/from16 v23, v8

    goto/16 :goto_188

    :sswitch_aa
    const-string v1, "cmdline"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b4

    goto/16 :goto_188

    :cond_b4
    move/from16 v23, v9

    goto/16 :goto_188

    :sswitch_b8
    const-string v1, "vdex-dm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c2

    goto/16 :goto_188

    :cond_c2
    move/from16 v23, v10

    goto/16 :goto_188

    :sswitch_c6
    const-string v1, "cloud"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d0

    goto/16 :goto_188

    :cond_d0
    move/from16 v23, v11

    goto/16 :goto_188

    :sswitch_d4
    const-string v1, "inactive"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_de

    goto/16 :goto_188

    :cond_de
    move/from16 v23, v12

    goto/16 :goto_188

    :sswitch_e2
    const-string v1, "install-bulk-secondary"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ec

    goto/16 :goto_188

    :cond_ec
    move/from16 v23, v13

    goto/16 :goto_188

    :sswitch_f0
    const-string v1, "vdex"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fa

    goto/16 :goto_188

    :cond_fa
    move/from16 v23, v14

    goto/16 :goto_188

    :sswitch_fe
    const-string v1, "first-boot"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_108

    goto/16 :goto_188

    :cond_108
    move/from16 v23, v15

    goto/16 :goto_188

    :sswitch_10c
    const-string v1, "unknown"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_116

    goto/16 :goto_188

    :cond_116
    move/from16 v23, v16

    goto/16 :goto_188

    :sswitch_11a
    const-string v1, "post-ur"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_124

    goto/16 :goto_188

    :cond_124
    const/16 v23, 0x8

    goto/16 :goto_188

    :sswitch_128
    const-string v1, "install-bulk-dm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_132

    goto/16 :goto_188

    :cond_132
    move/from16 v23, v17

    goto :goto_188

    :sswitch_135
    const-string v1, "boot-after-ota"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13e

    goto :goto_188

    :cond_13e
    move/from16 v23, v18

    goto :goto_188

    :sswitch_141
    const-string v1, "install-bulk-secondary-dm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14a

    goto :goto_188

    :cond_14a
    move/from16 v23, v19

    goto :goto_188

    :sswitch_14d
    const-string v1, "boot-after-mainline-update"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_156

    goto :goto_188

    :cond_156
    move/from16 v23, v20

    goto :goto_188

    :sswitch_159
    const-string v1, "prebuilt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_162

    goto :goto_188

    :cond_162
    const/16 v23, 0x3

    goto :goto_188

    :sswitch_165
    const-string v1, "ab-ota"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16e

    goto :goto_188

    :cond_16e
    move/from16 v23, v21

    goto :goto_188

    :sswitch_171
    const-string v1, "install-fast-dm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17a

    goto :goto_188

    :cond_17a
    move/from16 v23, v22

    goto :goto_188

    :sswitch_17d
    const-string v1, "bg-dexopt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_186

    goto :goto_188

    :cond_186
    const/16 v23, 0x0

    :goto_188
    packed-switch v23, :pswitch_data_216

    const/16 v0, 0x1c

    return v0

    :pswitch_18e
    return v12

    :pswitch_18f
    return v15

    :pswitch_190
    return v14

    :pswitch_191
    return v20

    :pswitch_192
    return v6

    :pswitch_193
    return v7

    :pswitch_194
    return v11

    :pswitch_195
    return v16

    :pswitch_196
    return v4

    :pswitch_197
    const/16 v0, 0x1b

    return v0

    :pswitch_19a
    const/16 v0, 0x1a

    return v0

    :pswitch_19d
    return v17

    :pswitch_19e
    return v13

    :pswitch_19f
    return v2

    :pswitch_1a0
    return v21

    :pswitch_1a1
    return v22

    :pswitch_1a2
    const/16 v0, 0x1d

    return v0

    :pswitch_1a5
    return v9

    :pswitch_1a6
    return v5

    :pswitch_1a7
    return v8

    :pswitch_1a8
    const/16 v0, 0x19

    return v0

    :pswitch_1ab
    return v3

    :pswitch_1ac
    return v18

    :pswitch_1ad
    return v10

    :pswitch_1ae
    return v19

    nop

    :sswitch_data_1b0
    .sparse-switch
        -0x754fea3c -> :sswitch_17d
        -0x6d771298 -> :sswitch_171
        -0x54fec890 -> :sswitch_165
        -0x4d00be45 -> :sswitch_159
        -0x47de9523 -> :sswitch_14d
        -0x43162b55 -> :sswitch_141
        -0x23098d70 -> :sswitch_135
        -0x1f55cf0e -> :sswitch_128
        -0x17522516 -> :sswitch_11a
        -0x10fa53b6 -> :sswitch_10c
        -0xc5e4811 -> :sswitch_fe
        0x3727e1 -> :sswitch_f0
        0x10534eb -> :sswitch_e2
        0x1785c6b -> :sswitch_d4
        0x5a5de35 -> :sswitch_c6
        0x128a75f5 -> :sswitch_b8
        0x34bd042e -> :sswitch_aa
        0x35aae5fb -> :sswitch_9c
        0x5ce564b1 -> :sswitch_8e
        0x68b4487e -> :sswitch_80
        0x6ac14725 -> :sswitch_72
        0x74ae259b -> :sswitch_64
        0x76889604 -> :sswitch_56
        0x768a1d4e -> :sswitch_48
        0x778489f8 -> :sswitch_3a
    .end sparse-switch

    :pswitch_data_216
    .packed-switch 0x0
        :pswitch_1ae
        :pswitch_1ad
        :pswitch_1ac
        :pswitch_1ab
        :pswitch_1a8
        :pswitch_1a7
        :pswitch_1a6
        :pswitch_1a5
        :pswitch_1a2
        :pswitch_1a1
        :pswitch_1a0
        :pswitch_19f
        :pswitch_19e
        :pswitch_19d
        :pswitch_19a
        :pswitch_197
        :pswitch_196
        :pswitch_195
        :pswitch_194
        :pswitch_193
        :pswitch_192
        :pswitch_191
        :pswitch_190
        :pswitch_18f
        :pswitch_18e
    .end packed-switch
.end method

.method public static getCompilerFilterForReason(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pm.dexopt."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 148
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "\'"

    if-eqz v1, :cond_46

    .line 149
    const-string v0, "post-ur"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 152
    const-string p0, "bg-dexopt"

    invoke-static {p0}, Lcom/android/server/art/ReasonMapping;->getCompilerFilterForReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 154
    :cond_2c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No compiler filter for reason \'"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 156
    :cond_46
    invoke-static {v0}, Lcom/android/server/art/Utils;->isValidArtServiceCompilerFilter(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4d

    return-object v0

    .line 157
    :cond_4d
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Got invalid compiler filter \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\' for reason \'"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static getCompilerFilterForShared()Ljava/lang/String;
    .registers 4

    .line 176
    const-string v0, "shared"

    invoke-static {v0}, Lcom/android/server/art/ReasonMapping;->getCompilerFilterForReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 177
    invoke-static {v0}, Ldalvik/system/DexFile;->isProfileGuidedCompilerFilter(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    return-object v0

    .line 178
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Compiler filter for \'shared\' must not be profile guided, got \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static getCompilerFilterValueForFrameworkStatsReporting(Ljava/lang/String;)I
    .registers 11

    .line 253
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0xa

    const/16 v2, 0x9

    const/16 v3, 0x8

    const/4 v4, 0x7

    const/4 v5, 0x6

    const/4 v6, 0x4

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, -0x1

    sparse-switch v0, :sswitch_data_ae

    goto/16 :goto_96

    :sswitch_18
    const-string v0, "run-from-apk-fallback"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_22

    goto/16 :goto_96

    :cond_22
    move v9, v1

    goto/16 :goto_96

    :sswitch_25
    const-string v0, "run-from-apk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2f

    goto/16 :goto_96

    :cond_2f
    move v9, v2

    goto/16 :goto_96

    :sswitch_32
    const-string v0, "everything"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3c

    goto/16 :goto_96

    :cond_3c
    move v9, v3

    goto/16 :goto_96

    :sswitch_3f
    const-string v0, "space-profile"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_48

    goto :goto_96

    :cond_48
    move v9, v4

    goto :goto_96

    :sswitch_4a
    const-string v0, "speed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_53

    goto :goto_96

    :cond_53
    move v9, v5

    goto :goto_96

    :sswitch_55
    const-string v0, "space"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5e

    goto :goto_96

    :cond_5e
    const/4 v9, 0x5

    goto :goto_96

    :sswitch_60
    const-string v0, "unknown"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_69

    goto :goto_96

    :cond_69
    move v9, v6

    goto :goto_96

    :sswitch_6b
    const-string v0, "verify"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_74

    goto :goto_96

    :cond_74
    const/4 v9, 0x3

    goto :goto_96

    :sswitch_76
    const-string v0, "speed-profile"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7f

    goto :goto_96

    :cond_7f
    move v9, v7

    goto :goto_96

    :sswitch_81
    const-string v0, "everything-profile"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8a

    goto :goto_96

    :cond_8a
    move v9, v8

    goto :goto_96

    :sswitch_8c
    const-string v0, "assume-verified"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_95

    goto :goto_96

    :cond_95
    const/4 v9, 0x0

    :goto_96
    packed-switch v9, :pswitch_data_dc

    const/16 p0, 0x1c

    return p0

    :pswitch_9c
    const/16 p0, 0xd

    return p0

    :pswitch_9f
    const/16 p0, 0xc

    return p0

    :pswitch_a2
    const/16 p0, 0xb

    return p0

    :pswitch_a5
    return v5

    :pswitch_a6
    return v2

    :pswitch_a7
    return v4

    :pswitch_a8
    return v8

    :pswitch_a9
    return v6

    :pswitch_aa
    return v3

    :pswitch_ab
    return v1

    :pswitch_ac
    return v7

    nop

    :sswitch_data_ae
    .sparse-switch
        -0x74ad4b37 -> :sswitch_8c
        -0x6b7d2b71 -> :sswitch_81
        -0x4358c9dd -> :sswitch_76
        -0x30df7787 -> :sswitch_6b
        -0x10fa53b6 -> :sswitch_60
        0x688f106 -> :sswitch_55
        0x6890047 -> :sswitch_4a
        0x14c5f7e2 -> :sswitch_3f
        0x17efcab3 -> :sswitch_32
        0x36f5967b -> :sswitch_25
        0x71a3adf4 -> :sswitch_18
    .end sparse-switch

    :pswitch_data_dc
    .packed-switch 0x0
        :pswitch_ac
        :pswitch_ab
        :pswitch_aa
        :pswitch_a9
        :pswitch_a8
        :pswitch_a7
        :pswitch_a6
        :pswitch_a5
        :pswitch_a2
        :pswitch_9f
        :pswitch_9c
    .end packed-switch
.end method

.method public static getConcurrencyForReason(Ljava/lang/String;)I
    .registers 4

    .line 227
    sget-object v0, Lcom/android/server/art/ReasonMapping;->BOOT_REASONS:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x4

    goto :goto_1a

    .line 229
    :cond_a
    const-string v0, "post-ur"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 232
    const-string v0, "bg-dexopt"

    invoke-static {v0}, Lcom/android/server/art/ReasonMapping;->getConcurrencyForReason(Ljava/lang/String;)I

    move-result v0

    goto :goto_1a

    :cond_19
    const/4 v0, 0x1

    .line 235
    :goto_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pm.dexopt."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".concurrency"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getPriorityClassForReason(Ljava/lang/String;)B
    .registers 4

    .line 193
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_e4

    goto/16 :goto_b8

    :sswitch_d
    const-string v0, "install-bulk-downgraded"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto/16 :goto_b8

    :cond_17
    const/16 v1, 0xd

    goto/16 :goto_b8

    :sswitch_1b
    const-string v0, "install-fast"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    goto/16 :goto_b8

    :cond_25
    const/16 v1, 0xc

    goto/16 :goto_b8

    :sswitch_29
    const-string v0, "install-bulk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    goto/16 :goto_b8

    :cond_33
    const/16 v1, 0xb

    goto/16 :goto_b8

    :sswitch_37
    const-string v0, "install"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    goto/16 :goto_b8

    :cond_41
    const/16 v1, 0xa

    goto/16 :goto_b8

    :sswitch_45
    const-string v0, "install-bulk-secondary-downgraded"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f

    goto/16 :goto_b8

    :cond_4f
    const/16 v1, 0x9

    goto/16 :goto_b8

    :sswitch_53
    const-string v0, "cmdline"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto/16 :goto_b8

    :cond_5d
    const/16 v1, 0x8

    goto/16 :goto_b8

    :sswitch_61
    const-string v0, "inactive"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6a

    goto :goto_b8

    :cond_6a
    const/4 v1, 0x7

    goto :goto_b8

    :sswitch_6c
    const-string v0, "install-bulk-secondary"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_75

    goto :goto_b8

    :cond_75
    const/4 v1, 0x6

    goto :goto_b8

    :sswitch_77
    const-string v0, "first-boot"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_80

    goto :goto_b8

    :cond_80
    const/4 v1, 0x5

    goto :goto_b8

    :sswitch_82
    const-string v0, "post-ur"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8b

    goto :goto_b8

    :cond_8b
    const/4 v1, 0x4

    goto :goto_b8

    :sswitch_8d
    const-string v0, "boot-after-ota"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_96

    goto :goto_b8

    :cond_96
    const/4 v1, 0x3

    goto :goto_b8

    :sswitch_98
    const-string v0, "boot-after-mainline-update"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a1

    goto :goto_b8

    :cond_a1
    const/4 v1, 0x2

    goto :goto_b8

    :sswitch_a3
    const-string v0, "ab-ota"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ac

    goto :goto_b8

    :cond_ac
    const/4 v1, 0x1

    goto :goto_b8

    :sswitch_ae
    const-string v0, "bg-dexopt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b7

    goto :goto_b8

    :cond_b7
    const/4 v1, 0x0

    :goto_b8
    packed-switch v1, :pswitch_data_11e

    .line 213
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No priority class for reason \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_d7
    const/16 p0, 0x50

    return p0

    :pswitch_da
    const/16 p0, 0x3c

    return p0

    :pswitch_dd
    const/16 p0, 0x64

    return p0

    :pswitch_e0
    const/16 p0, 0x28

    return p0

    nop

    :sswitch_data_e4
    .sparse-switch
        -0x754fea3c -> :sswitch_ae
        -0x54fec890 -> :sswitch_a3
        -0x47de9523 -> :sswitch_98
        -0x23098d70 -> :sswitch_8d
        -0x17522516 -> :sswitch_82
        -0xc5e4811 -> :sswitch_77
        0x10534eb -> :sswitch_6c
        0x1785c6b -> :sswitch_61
        0x34bd042e -> :sswitch_53
        0x5ce564b1 -> :sswitch_45
        0x74ae259b -> :sswitch_37
        0x76889604 -> :sswitch_29
        0x768a1d4e -> :sswitch_1b
        0x778489f8 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_11e
    .packed-switch 0x0
        :pswitch_e0
        :pswitch_e0
        :pswitch_dd
        :pswitch_dd
        :pswitch_e0
        :pswitch_dd
        :pswitch_e0
        :pswitch_e0
        :pswitch_da
        :pswitch_e0
        :pswitch_da
        :pswitch_e0
        :pswitch_d7
        :pswitch_e0
    .end packed-switch
.end method
