.class public Lcom/mediatek/server/pm/hbtpackage/HBTPackage;
.super Ljava/lang/Object;
.source "HBTPackage.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static HBTcheckInstall(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Z)I
    .registers 13
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "hbtIsa"    # [Ljava/lang/String;
    .param p2, "oldIsa"    # [Ljava/lang/String;
    .param p3, "isUpdate"    # Z

    .line 43
    sget-object v0, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 44
    return v1

    .line 46
    :cond_6
    if-nez p0, :cond_b

    .line 47
    sget-boolean v0, Lcom/mediatek/internal/os/PolicySelector;->MTK_HBT_ON_64BIT_ONLY_CHIP:Z

    goto :goto_11

    .line 48
    :cond_b
    sget-object v0, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    invoke-interface {v0, p0}, Lcom/mediatek/internal/os/AppDispatchPolicy;->checkPackageName(Ljava/lang/String;)Z

    move-result v0

    :goto_11
    nop

    .line 50
    .local v0, "installable":Z
    sget v2, Lcom/mediatek/internal/os/ZygoteConfigExt;->DYNAMIC_POLICY:I

    const-string v3, "arm"

    const/4 v4, 0x1

    if-ne v2, v4, :cond_a3

    sget-object v2, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    if-eqz v2, :cond_a3

    .line 51
    invoke-static {}, Lcom/mediatek/internal/os/ZygoteConfigExt;->isApp32BoostEnabled()Z

    move-result v2

    if-eqz v2, :cond_a3

    if-eqz v0, :cond_a3

    .line 52
    const-string v2, "HBTcheckInstall"

    if-eqz p3, :cond_77

    .line 53
    invoke-static {p1}, Lcom/android/server/pm/InstructionSets;->getDexCodeInstructionSets([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 54
    .local v5, "hbtAbi":[Ljava/lang/String;
    invoke-static {p2}, Lcom/android/server/pm/InstructionSets;->getDexCodeInstructionSets([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 55
    .local v6, "origAbi":[Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Update package from "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v6, v1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " to "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v5, v1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    aget-object v2, v6, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v7, "arm64"

    if-eqz v2, :cond_65

    aget-object v2, v5, v1

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_65

    .line 59
    const/4 v1, -0x1

    return v1

    .line 60
    :cond_65
    aget-object v2, v6, v1

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_76

    aget-object v2, v5, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_76

    .line 62
    return v4

    .line 64
    .end local v5    # "hbtAbi":[Ljava/lang/String;
    .end local v6    # "origAbi":[Ljava/lang/String;
    :cond_76
    goto :goto_a3

    .line 65
    :cond_77
    invoke-static {p1}, Lcom/android/server/pm/InstructionSets;->getDexCodeInstructionSets([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 66
    .restart local v5    # "hbtAbi":[Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Install package with abi: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v5, v1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    array-length v2, v5

    move v6, v1

    :goto_93
    nop

    if-ge v6, v2, :cond_a3

    aget-object v7, v5, v6

    .line 68
    .local v7, "dexCodeIsa":Ljava/lang/String;
    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9f

    .line 70
    return v4

    .line 68
    :cond_9f
    nop

    .line 67
    .end local v7    # "dexCodeIsa":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto :goto_93

    .line 76
    .end local v5    # "hbtAbi":[Ljava/lang/String;
    :cond_a3
    :goto_a3
    invoke-static {}, Lcom/mediatek/internal/os/ZygoteConfigExt;->isApp32BoostEnabled()Z

    move-result v2

    if-eqz v2, :cond_c9

    sget-boolean v2, Lcom/mediatek/internal/os/PolicySelector;->MTK_HBT_ON_64BIT_ONLY_CHIP:Z

    if-eqz v2, :cond_c9

    sget-object v2, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    if-eqz v2, :cond_c9

    .line 78
    invoke-static {p1}, Lcom/android/server/pm/InstructionSets;->getDexCodeInstructionSets([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 79
    .local v2, "hbtAbi":[Ljava/lang/String;
    array-length v4, v2

    move v5, v1

    :goto_b7
    nop

    if-ge v5, v4, :cond_c9

    aget-object v6, v2, v5

    .line 80
    .local v6, "dexCodeIsa":Ljava/lang/String;
    invoke-virtual {v6, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c6

    if-nez v0, :cond_c6

    .line 81
    const/4 v1, 0x2

    return v1

    .line 79
    .end local v6    # "dexCodeIsa":Ljava/lang/String;
    :cond_c6
    add-int/lit8 v5, v5, 0x1

    goto :goto_b7

    .line 85
    .end local v2    # "hbtAbi":[Ljava/lang/String;
    :cond_c9
    return v1
.end method

.method public static HBTcheckUninstall(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 9
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "hbtIsa"    # [Ljava/lang/String;

    .line 18
    invoke-static {}, Lcom/mediatek/internal/os/ZygoteConfigExt;->isApp32BoostEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    sget-object v0, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    if-eqz v0, :cond_10

    sget v0, Lcom/mediatek/internal/os/ZygoteConfigExt;->DYNAMIC_POLICY:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_11

    :cond_10
    goto :goto_3a

    .line 22
    :cond_11
    if-nez p0, :cond_18

    sget-boolean v0, Lcom/mediatek/internal/os/PolicySelector;->MTK_HBT_ON_64BIT_ONLY_CHIP:Z

    if-eqz v0, :cond_21

    goto :goto_22

    :cond_18
    sget-object v0, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    .line 24
    invoke-interface {v0, p0}, Lcom/mediatek/internal/os/AppDispatchPolicy;->checkPackageName(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_22

    .line 25
    :cond_21
    return v1

    .line 27
    :cond_22
    :goto_22
    invoke-static {p1}, Lcom/android/server/pm/InstructionSets;->getDexCodeInstructionSets([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 28
    .local v0, "hbtAbi":[Ljava/lang/String;
    array-length v3, v0

    move v4, v1

    :goto_28
    if-ge v4, v3, :cond_39

    aget-object v5, v0, v4

    .line 29
    .local v5, "dexCodeIsa":Ljava/lang/String;
    const-string v6, "arm"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_35

    .line 31
    return v2

    .line 29
    :cond_35
    nop

    .line 28
    .end local v5    # "dexCodeIsa":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_28

    .line 34
    :cond_39
    return v1

    .line 20
    .end local v0    # "hbtAbi":[Ljava/lang/String;
    :goto_3a
    return v1
.end method

.method public static updateHbtStatus(I)V
    .registers 7
    .param p0, "i"    # I

    .line 89
    invoke-static {}, Lcom/mediatek/internal/os/ZygoteConfigExt;->isApp32BoostEnabled()Z

    move-result v0

    if-eqz v0, :cond_8

    if-nez p0, :cond_9

    :cond_8
    goto :goto_53

    .line 92
    :cond_9
    new-instance v0, Ljava/lang/Integer;

    .line 93
    const-string v1, "vendor_system_native"

    const-string v2, "hbt_target_installed"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    invoke-direct {v0, v4}, Ljava/lang/Integer;-><init>(I)V

    .line 95
    .local v0, "hbtCount":Ljava/lang/Integer;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 96
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-gez v4, :cond_31

    .line 97
    const-string v4, "HBTPackage"

    const-string v5, "32B APP count got something wrong"

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 101
    :cond_31
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const-string v5, "zygote_HBT"

    if-lez v4, :cond_3f

    .line 102
    const-string v4, "1"

    invoke-static {v1, v5, v4, v3}, Landroid/provider/DeviceConfig;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    goto :goto_4a

    .line 103
    :cond_3f
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_4a

    .line 104
    const-string v4, "0"

    invoke-static {v1, v5, v4, v3}, Landroid/provider/DeviceConfig;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 106
    :cond_4a
    :goto_4a
    nop

    .line 107
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 106
    invoke-static {v1, v2, v4, v3}, Landroid/provider/DeviceConfig;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 108
    return-void

    .line 90
    .end local v0    # "hbtCount":Ljava/lang/Integer;
    :goto_53
    return-void
.end method
