.class final Lcom/android/server/pm/ScanPackageUtils;
.super Ljava/lang/Object;
.source "ScanPackageUtils.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adjustScanFlagsWithPackageSetting(ILcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;Landroid/os/UserHandle;)I
    .registers 7
    .param p0, "scanFlags"    # I
    .param p1, "pkgSetting"    # Lcom/android/server/pm/PackageSetting;
    .param p2, "disabledPkgSetting"    # Lcom/android/server/pm/PackageSetting;
    .param p3, "user"    # Landroid/os/UserHandle;

    .line 535
    and-int/lit8 v0, p0, 0x4

    if-eqz v0, :cond_10

    if-nez p2, :cond_10

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->isSystem()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 536
    move-object v0, p1

    goto :goto_11

    .line 537
    :cond_10
    move-object v0, p2

    :goto_11
    nop

    .line 538
    .local v0, "systemPkgSetting":Lcom/android/server/pm/PackageSetting;
    if-eqz v0, :cond_56

    .line 540
    const/high16 v1, 0x10000

    or-int/2addr p0, v1

    .line 541
    invoke-virtual {v0}, Lcom/android/server/pm/SettingBase;->getPrivateFlags()I

    move-result v1

    and-int/lit8 v1, v1, 0x8

    const/high16 v2, 0x20000

    if-eqz v1, :cond_22

    .line 543
    or-int/2addr p0, v2

    .line 545
    :cond_22
    invoke-virtual {v0}, Lcom/android/server/pm/SettingBase;->getPrivateFlags()I

    move-result v1

    and-int/2addr v1, v2

    const/high16 v2, 0x40000

    if-eqz v1, :cond_2c

    .line 547
    or-int/2addr p0, v2

    .line 549
    :cond_2c
    invoke-virtual {v0}, Lcom/android/server/pm/SettingBase;->getPrivateFlags()I

    move-result v1

    and-int/2addr v1, v2

    const/high16 v2, 0x80000

    if-eqz v1, :cond_36

    .line 551
    or-int/2addr p0, v2

    .line 553
    :cond_36
    invoke-virtual {v0}, Lcom/android/server/pm/SettingBase;->getPrivateFlags()I

    move-result v1

    and-int/2addr v1, v2

    if-eqz v1, :cond_40

    .line 555
    const/high16 v1, 0x100000

    or-int/2addr p0, v1

    .line 557
    :cond_40
    invoke-virtual {v0}, Lcom/android/server/pm/SettingBase;->getPrivateFlags()I

    move-result v1

    const/high16 v2, 0x200000

    and-int/2addr v1, v2

    if-eqz v1, :cond_4a

    .line 559
    or-int/2addr p0, v2

    .line 561
    :cond_4a
    invoke-virtual {v0}, Lcom/android/server/pm/SettingBase;->getPrivateFlags()I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    and-int/2addr v1, v2

    if-eqz v1, :cond_56

    .line 563
    const/high16 v1, 0x400000

    or-int/2addr p0, v1

    .line 566
    :cond_56
    if-eqz p1, :cond_72

    .line 567
    if-nez p3, :cond_5c

    const/4 v1, 0x0

    goto :goto_60

    :cond_5c
    invoke-virtual {p3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    .line 568
    .local v1, "userId":I
    :goto_60
    invoke-virtual {p1, v1}, Lcom/android/server/pm/PackageSetting;->getInstantApp(I)Z

    move-result v2

    if-eqz v2, :cond_68

    .line 569
    or-int/lit16 p0, p0, 0x2000

    .line 571
    :cond_68
    invoke-virtual {p1, v1}, Lcom/android/server/pm/PackageSetting;->getVirtualPreload(I)Z

    move-result v2

    if-eqz v2, :cond_72

    .line 572
    const v2, 0x8000

    or-int/2addr p0, v2

    .line 576
    .end local v1    # "userId":I
    :cond_72
    return p0
.end method

.method public static apkHasCode(Ljava/lang/String;)Z
    .registers 4
    .param p0, "fileName"    # Ljava/lang/String;

    .line 795
    const/4 v0, 0x0

    .line 797
    .local v0, "jarFile":Landroid/util/jar/StrictJarFile;
    const/4 v1, 0x0

    :try_start_2
    new-instance v2, Landroid/util/jar/StrictJarFile;

    invoke-direct {v2, p0, v1, v1}, Landroid/util/jar/StrictJarFile;-><init>(Ljava/lang/String;ZZ)V

    move-object v0, v2

    .line 799
    const-string v2, "classes.dex"

    invoke-virtual {v0, v2}, Landroid/util/jar/StrictJarFile;->findEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_e} :catch_1a
    .catchall {:try_start_2 .. :try_end_e} :catchall_18

    if-eqz v2, :cond_11

    const/4 v1, 0x1

    .line 803
    :cond_11
    nop

    .line 804
    :try_start_12
    invoke-virtual {v0}, Landroid/util/jar/StrictJarFile;->close()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_15} :catch_16

    .line 807
    goto :goto_17

    .line 806
    :catch_16
    move-exception v2

    .line 799
    :goto_17
    return v1

    .line 802
    :catchall_18
    move-exception v1

    goto :goto_1c

    .line 800
    :catch_1a
    move-exception v2

    goto :goto_26

    .line 803
    :goto_1c
    if-eqz v0, :cond_24

    .line 804
    :try_start_1e
    invoke-virtual {v0}, Landroid/util/jar/StrictJarFile;->close()V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_21} :catch_22

    goto :goto_24

    .line 806
    :catch_22
    move-exception v2

    goto :goto_25

    .line 807
    :cond_24
    :goto_24
    nop

    .line 808
    :goto_25
    throw v1

    .line 803
    :goto_26
    if-eqz v0, :cond_2e

    .line 804
    :try_start_28
    invoke-virtual {v0}, Landroid/util/jar/StrictJarFile;->close()V
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2b} :catch_2c

    goto :goto_2e

    .line 806
    :catch_2c
    move-exception v2

    .line 808
    goto :goto_2f

    .line 807
    :cond_2e
    :goto_2e
    nop

    .line 809
    :goto_2f
    return v1
.end method

.method public static applyAdjustedAbiToSharedUser(Lcom/android/server/pm/SharedUserSetting;Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .param p0, "sharedUserSetting"    # Lcom/android/server/pm/SharedUserSetting;
    .param p1, "scannedPackage"    # Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .param p2, "adjustedAbi"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/SharedUserSetting;",
            "Lcom/android/internal/pm/parsing/pkg/ParsedPackage;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 959
    if-eqz p1, :cond_5

    .line 960
    invoke-interface {p1, p2}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 962
    :cond_5
    const/4 v0, 0x0

    .line 963
    .local v0, "changedAbiCodePath":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    nop

    .line 964
    invoke-virtual {p0}, Lcom/android/server/pm/SharedUserSetting;->getPackageSettings()Lcom/android/server/utils/WatchedArraySet;

    move-result-object v1

    .line 965
    .local v1, "sharedUserPackageSettings":Lcom/android/server/utils/WatchedArraySet;, "Lcom/android/server/utils/WatchedArraySet<Lcom/android/server/pm/PackageSetting;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    invoke-virtual {v1}, Lcom/android/server/utils/WatchedArraySet;->size()I

    move-result v3

    if-ge v2, v3, :cond_97

    .line 966
    invoke-virtual {v1, v2}, Lcom/android/server/utils/WatchedArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/PackageSetting;

    .line 967
    .local v3, "ps":Lcom/android/server/pm/PackageSetting;
    if-eqz p1, :cond_28

    .line 968
    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_93

    .line 969
    :cond_28
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPrimaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2f

    .line 970
    goto :goto_93

    .line 973
    :cond_2f
    invoke-virtual {v3, p2}, Lcom/android/server/pm/PackageSetting;->setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    .line 974
    invoke-virtual {v3}, Lcom/android/server/pm/SettingBase;->onChanged()V

    .line 975
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v4

    if-eqz v4, :cond_93

    .line 976
    nop

    .line 977
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRawPrimaryCpuAbi(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v4

    .line 976
    invoke-static {p2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_93

    .line 978
    sget-boolean v4, Lcom/android/server/pm/PackageManagerService;->DEBUG_ABI_SELECTION:Z

    if-eqz v4, :cond_84

    .line 979
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Adjusting ABI for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 980
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " (scannedPackage="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 982
    if-eqz p1, :cond_70

    move-object v5, p1

    goto :goto_73

    :cond_70
    const-string/jumbo v5, "null"

    :goto_73
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 979
    const-string v5, "PackageManager"

    invoke-static {v5, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    :cond_84
    if-nez v0, :cond_8c

    .line 986
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v4

    .line 988
    :cond_8c
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 965
    .end local v3    # "ps":Lcom/android/server/pm/PackageSetting;
    :cond_93
    :goto_93
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_c

    :cond_97
    nop

    .line 993
    .end local v2    # "i":I
    return-object v0
.end method

.method public static applyPolicy(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ILcom/android/server/pm/pkg/AndroidPackage;Z)V
    .registers 9
    .param p0, "parsedPackage"    # Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .param p1, "scanFlags"    # I
    .param p2, "platformPkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "isUpdatedSystemApp"    # Z

    .line 890
    move v0, p3

    .line 891
    .local v0, "isSystemApp":Z
    const/high16 v1, 0x10000

    and-int/2addr v1, p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_23

    .line 892
    const/4 v0, 0x1

    .line 893
    invoke-interface {p0, v2}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSystem(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 896
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->isDirectBootAware()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 897
    invoke-interface {p0, v2}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setAllComponentsDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 899
    :cond_15
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/pm/PackageManagerServiceUtils;->compressedFileExists(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 900
    invoke-interface {p0, v2}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setStub(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    goto :goto_3b

    .line 903
    :cond_23
    nop

    .line 905
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->clearProtectedBroadcasts()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    .line 907
    invoke-interface {v1, v3}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setCoreApp(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    .line 909
    invoke-interface {v1, v3}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setPersistent(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    .line 910
    invoke-interface {v1, v3}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setDefaultToDeviceProtectedStorage(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    .line 911
    invoke-interface {v1, v3}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setDirectBootAware(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    .line 913
    invoke-interface {v1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->capPermissionPriorities()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 915
    :cond_3b
    :goto_3b
    const/high16 v1, 0x20000

    and-int v4, p1, v1

    if-nez v4, :cond_45

    .line 916
    nop

    .line 917
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->markNotActivitiesAsNotExportedIfSingleUser()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 920
    :cond_45
    const/high16 v4, 0x4000000

    and-int/2addr v4, p1

    if-eqz v4, :cond_4c

    move v4, v2

    goto :goto_4d

    :cond_4c
    move v4, v3

    :goto_4d
    invoke-interface {p0, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setApex(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 922
    and-int/2addr v1, p1

    if-eqz v1, :cond_55

    move v1, v2

    goto :goto_56

    :cond_55
    move v1, v3

    :goto_56
    invoke-interface {p0, v1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setPrivileged(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    const/high16 v4, 0x40000

    and-int/2addr v4, p1

    if-eqz v4, :cond_61

    move v4, v2

    goto :goto_62

    :cond_61
    move v4, v3

    .line 923
    :goto_62
    invoke-interface {v1, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setOem(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    const/high16 v4, 0x80000

    and-int/2addr v4, p1

    if-eqz v4, :cond_6d

    move v4, v2

    goto :goto_6e

    :cond_6d
    move v4, v3

    .line 924
    :goto_6e
    invoke-interface {v1, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setVendor(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    const/high16 v4, 0x100000

    and-int/2addr v4, p1

    if-eqz v4, :cond_79

    move v4, v2

    goto :goto_7a

    :cond_79
    move v4, v3

    .line 925
    :goto_7a
    invoke-interface {v1, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setProduct(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    const/high16 v4, 0x200000

    and-int/2addr v4, p1

    if-eqz v4, :cond_85

    move v4, v2

    goto :goto_86

    :cond_85
    move v4, v3

    .line 926
    :goto_86
    invoke-interface {v1, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSystemExt(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    const/high16 v4, 0x400000

    and-int/2addr v4, p1

    if-eqz v4, :cond_91

    move v4, v2

    goto :goto_92

    :cond_91
    move v4, v3

    .line 927
    :goto_92
    invoke-interface {v1, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setOdm(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 930
    nop

    .line 931
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v4, "android"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    nop

    if-nez v1, :cond_b6

    if-eqz p2, :cond_b4

    .line 933
    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v1

    .line 934
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v4

    .line 932
    invoke-static {v1, v4}, Lcom/android/server/pm/PackageManagerServiceUtils;->compareSignatures(Landroid/content/pm/SigningDetails;Landroid/content/pm/SigningDetails;)I

    move-result v1

    if-nez v1, :cond_b4

    goto :goto_b6

    :cond_b4
    move v2, v3

    goto :goto_b7

    :cond_b6
    :goto_b6
    nop

    .line 930
    :goto_b7
    invoke-interface {p0, v2}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSignedWithPlatformKey(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 938
    if-nez v0, :cond_c3

    .line 940
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->clearOriginalPackages()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v1

    .line 941
    invoke-interface {v1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->clearAdoptPermissions()Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 944
    :cond_c3
    invoke-static {p0, v0, p3}, Lcom/android/server/pm/parsing/library/PackageBackwardCompatibility;->modifySharedLibraries(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ZZ)V

    .line 946
    return-void
.end method

.method public static assertCodePolicy(Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 9
    .param p0, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    .line 588
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->isDeclaredHavingCode()Z

    move-result v0

    .line 589
    .local v0, "shouldHaveCode":Z
    const-string v1, " code is missing"

    const-string v2, "Package "

    const/4 v3, -0x2

    if-eqz v0, :cond_15

    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/pm/ScanPackageUtils;->apkHasCode(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_16

    :cond_15
    goto :goto_32

    .line 590
    :cond_16
    new-instance v4, Lcom/android/server/pm/PackageManagerException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 591
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v3, v1}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v4

    .line 594
    :goto_32
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_82

    .line 595
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3d
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v5

    array-length v5, v5

    if-ge v4, v5, :cond_82

    .line 596
    nop

    .line 597
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplitFlags()[I

    move-result-object v5

    aget v5, v5, v4

    and-int/lit8 v5, v5, 0x4

    if-eqz v5, :cond_51

    const/4 v5, 0x1

    goto :goto_52

    :cond_51
    const/4 v5, 0x0

    .line 598
    .local v5, "splitShouldHaveCode":Z
    :goto_52
    if-eqz v5, :cond_60

    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v4

    invoke-static {v6}, Lcom/android/server/pm/ScanPackageUtils;->apkHasCode(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_61

    :cond_60
    goto :goto_7f

    .line 599
    :cond_61
    new-instance v6, Lcom/android/server/pm/PackageManagerException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 600
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v4

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v3, v1}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v6

    .line 595
    .end local v5    # "splitShouldHaveCode":Z
    :goto_7f
    add-int/lit8 v4, v4, 0x1

    goto :goto_3d

    .line 604
    .end local v4    # "i":I
    :cond_82
    return-void
.end method

.method public static assertMinSignatureSchemeIsValid(Lcom/android/server/pm/pkg/AndroidPackage;I)V
    .registers 6
    .param p0, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p1, "parseFlags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    .line 747
    nop

    .line 749
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    .line 748
    invoke-static {v0}, Landroid/util/apk/ApkSignatureVerifier;->getMinimumSignatureSchemeVersionForTargetSdk(I)I

    move-result v0

    .line 750
    .local v0, "minSignatureSchemeVersion":I
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v1

    if-lt v1, v0, :cond_14

    .line 756
    return-void

    .line 752
    :cond_14
    new-instance v1, Lcom/android/server/pm/PackageManagerException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No signature found in package of version "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " or newer for package "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 754
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0x67

    invoke-direct {v1, v3, v2}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v1
.end method

.method private static assertPackageProcesses(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;)V
    .registers 9
    .param p0, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p3, "compName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/android/internal/pm/pkg/component/ParsedMainComponent;",
            ">(",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "Ljava/util/List<",
            "TT;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/internal/pm/pkg/component/ParsedProcess;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    .line 729
    .local p1, "components":Ljava/util/List;, "Ljava/util/List<TT;>;"
    .local p2, "procs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/internal/pm/pkg/component/ParsedProcess;>;"
    if-nez p1, :cond_3

    .line 730
    return-void

    .line 732
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_9
    if-ltz v0, :cond_60

    .line 733
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;

    .line 734
    .local v1, "component":Lcom/android/internal/pm/pkg/component/ParsedMainComponent;
    invoke-interface {v1}, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;->getProcessName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 732
    .end local v1    # "component":Lcom/android/internal/pm/pkg/component/ParsedMainComponent;
    add-int/lit8 v0, v0, -0x1

    goto :goto_9

    .line 735
    .restart local v1    # "component":Lcom/android/internal/pm/pkg/component/ParsedMainComponent;
    :cond_1e
    new-instance v2, Lcom/android/server/pm/PackageManagerException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t install because "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 737
    invoke-interface {v1}, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\'s process attribute "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 738
    invoke-interface {v1}, Lcom/android/internal/pm/pkg/component/ParsedMainComponent;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " (in package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 739
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ") is not included in the <processes> list"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, -0x7a

    invoke-direct {v2, v4, v3}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v2

    .line 732
    .end local v1    # "component":Lcom/android/internal/pm/pkg/component/ParsedMainComponent;
    :cond_60
    nop

    .line 743
    .end local v0    # "i":I
    return-void
.end method

.method public static assertProcessesAreValid(Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 5
    .param p0, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    .line 709
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getProcesses()Ljava/util/Map;

    move-result-object v0

    .line 710
    .local v0, "procs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/internal/pm/pkg/component/ParsedProcess;>;"
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6a

    .line 711
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getProcessName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 719
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getActivities()Ljava/util/List;

    move-result-object v1

    const-string v2, "activity"

    invoke-static {p0, v1, v0, v2}, Lcom/android/server/pm/ScanPackageUtils;->assertPackageProcesses(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;)V

    .line 720
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getServices()Ljava/util/List;

    move-result-object v1

    const-string/jumbo v2, "service"

    invoke-static {p0, v1, v0, v2}, Lcom/android/server/pm/ScanPackageUtils;->assertPackageProcesses(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;)V

    .line 721
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getReceivers()Ljava/util/List;

    move-result-object v1

    const-string/jumbo v2, "receiver"

    invoke-static {p0, v1, v0, v2}, Lcom/android/server/pm/ScanPackageUtils;->assertPackageProcesses(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;)V

    .line 722
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getProviders()Ljava/util/List;

    move-result-object v1

    const-string/jumbo v2, "provider"

    invoke-static {p0, v1, v0, v2}, Lcom/android/server/pm/ScanPackageUtils;->assertPackageProcesses(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_6a

    .line 712
    :cond_3c
    new-instance v1, Lcom/android/server/pm/PackageManagerException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t install because application tag\'s process attribute "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 715
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getProcessName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " (in package "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 716
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ") is not included in the <processes> list"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0x7a

    invoke-direct {v1, v3, v2}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v1

    .line 724
    :cond_6a
    :goto_6a
    return-void
.end method

.method public static assertStaticSharedLibraryIsValid(Lcom/android/server/pm/pkg/AndroidPackage;I)V
    .registers 4
    .param p0, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p1, "scanFlags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    .line 609
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_f2

    .line 616
    and-int/lit16 v0, p1, 0x2000

    if-nez v0, :cond_e9

    .line 624
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getOriginalPackages()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_e0

    .line 631
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getLibraryNames()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_d7

    .line 638
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_ce

    .line 645
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getActivities()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c5

    .line 652
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getServices()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_bc

    .line 659
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getProviders()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b3

    .line 666
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getReceivers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 673
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissionGroups()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a1

    .line 680
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getAttributions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_98

    .line 687
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPermissions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 694
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getProtectedBroadcasts()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_86

    .line 701
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getOverlayTarget()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7d

    .line 706
    return-void

    .line 702
    :cond_7d
    const-string v0, "Static shared libs cannot be overlay targets"

    const/16 v1, -0x23

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 695
    :cond_86
    const-string v0, "Static shared libs cannot declare protected broadcasts"

    const/16 v1, -0x22

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 688
    :cond_8f
    const-string v0, "Static shared libs cannot declare permissions"

    const/16 v1, -0x21

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 681
    :cond_98
    const-string v0, "Static shared libs cannot declare features"

    const/16 v1, -0x20

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 674
    :cond_a1
    const-string v0, "Static shared libs cannot declare permission groups"

    const/16 v1, -0x1f

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 667
    :cond_aa
    const-string v0, "Static shared libs cannot declare broadcast receivers"

    const/16 v1, -0x1e

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 660
    :cond_b3
    const-string v0, "Static shared libs cannot declare content providers"

    const/16 v1, -0x1d

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 653
    :cond_bc
    const-string v0, "Static shared libs cannot declare services"

    const/16 v1, -0x1c

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 646
    :cond_c5
    const-string v0, "Static shared libs cannot declare activities"

    const/16 v1, -0x1b

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 639
    :cond_ce
    const-string v0, "Packages declaring static-shared libs cannot declare shared users"

    const/16 v1, -0x1a

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 632
    :cond_d7
    const-string v0, "Packages declaring static-shared libs cannot declare dynamic libs"

    const/16 v1, -0x19

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 625
    :cond_e0
    const-string v0, "Packages declaring static-shared libs cannot be renamed"

    const/16 v1, -0x18

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 617
    :cond_e9
    const-string v0, "Packages declaring static-shared libs cannot be instant apps"

    const/16 v1, -0x17

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0

    .line 610
    :cond_f2
    const-string v0, "Packages declaring static-shared libs must target O SDK or higher"

    const/16 v1, -0x16

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerException;->ofInternalError(Ljava/lang/String;I)Lcom/android/server/pm/PackageManagerException;

    move-result-object v0

    throw v0
.end method

.method public static collectCertificatesLI(Lcom/android/server/pm/PackageSetting;Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/Settings$VersionInfo;ZZZ)V
    .registers 16
    .param p0, "ps"    # Lcom/android/server/pm/PackageSetting;
    .param p1, "parsedPackage"    # Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .param p2, "settingsVersionForPackage"    # Lcom/android/server/pm/Settings$VersionInfo;
    .param p3, "forceCollect"    # Z
    .param p4, "skipVerify"    # Z
    .param p5, "isPreNMR1Upgrade"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    .line 1002
    if-eqz p5, :cond_10

    .line 1003
    new-instance v0, Ljava/io/File;

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    goto :goto_14

    .line 1004
    :cond_10
    invoke-static {p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->getLastModifiedTime(Lcom/android/server/pm/pkg/AndroidPackage;)J

    move-result-wide v0

    :goto_14
    nop

    .line 1005
    .local v0, "lastModifiedTime":J
    const-string v2, "PackageManager"

    if-eqz p0, :cond_87

    if-nez p3, :cond_87

    .line 1006
    invoke-virtual {p0}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_87

    .line 1007
    invoke-virtual {p0}, Lcom/android/server/pm/PackageSetting;->getLastModifiedTime()J

    move-result-wide v3

    cmp-long v3, v3, v0

    if-nez v3, :cond_87

    .line 1008
    invoke-static {p2}, Lcom/android/server/pm/ReconcilePackageUtils;->isCompatSignatureUpdateNeeded(Lcom/android/server/pm/Settings$VersionInfo;)Z

    move-result v3

    if-nez v3, :cond_87

    .line 1009
    invoke-static {p2}, Lcom/android/server/pm/ReconcilePackageUtils;->isRecoverSignatureUpdateNeeded(Lcom/android/server/pm/Settings$VersionInfo;)Z

    move-result v3

    if-nez v3, :cond_87

    .line 1011
    invoke-virtual {p0}, Lcom/android/server/pm/PackageSetting;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v3

    if-eqz v3, :cond_69

    .line 1012
    invoke-virtual {p0}, Lcom/android/server/pm/PackageSetting;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v3

    array-length v3, v3

    if-eqz v3, :cond_69

    .line 1013
    invoke-virtual {p0}, Lcom/android/server/pm/PackageSetting;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v3

    if-eqz v3, :cond_69

    .line 1017
    new-instance v2, Landroid/content/pm/SigningDetails;

    .line 1018
    invoke-virtual {p0}, Lcom/android/server/pm/PackageSetting;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/content/pm/SigningDetails;-><init>(Landroid/content/pm/SigningDetails;)V

    .line 1017
    invoke-interface {p1, v2}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 1019
    return-void

    .line 1022
    :cond_69
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PackageSetting for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is missing signatures.  Collecting certs again to recover them."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a9

    .line 1025
    :cond_87
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " changed; collecting certs"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1026
    if-eqz p3, :cond_9d

    const-string v4, " (forced)"

    goto :goto_9f

    :cond_9d
    const-string v4, ""

    :goto_9f
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1025
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    :goto_a9
    const-wide/32 v2, 0x40000

    :try_start_ac
    const-string v4, "collectCertificates"

    invoke-static {v2, v3, v4}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1031
    invoke-static {}, Landroid/content/pm/parsing/result/ParseTypeImpl;->forDefaultParsing()Landroid/content/pm/parsing/result/ParseTypeImpl;

    move-result-object v4

    .line 1032
    .local v4, "input":Landroid/content/pm/parsing/result/ParseTypeImpl;
    invoke-static {v4, p1, p4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Z)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v5

    .line 1034
    .local v5, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    invoke-interface {v5}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v6

    if-nez v6, :cond_d0

    .line 1038
    invoke-interface {v5}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/SigningDetails;

    invoke-interface {p1, v6}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    :try_end_c8
    .catchall {:try_start_ac .. :try_end_c8} :catchall_ce

    .line 1040
    nop

    .end local v4    # "input":Landroid/content/pm/parsing/result/ParseTypeImpl;
    .end local v5    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 1041
    nop

    .line 1042
    return-void

    .line 1040
    :catchall_ce
    move-exception v4

    goto :goto_e2

    .line 1035
    .restart local v4    # "input":Landroid/content/pm/parsing/result/ParseTypeImpl;
    .restart local v5    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    :cond_d0
    :try_start_d0
    new-instance v6, Lcom/android/server/pm/PackageManagerException;

    .line 1036
    invoke-interface {v5}, Landroid/content/pm/parsing/result/ParseResult;->getErrorCode()I

    move-result v7

    invoke-interface {v5}, Landroid/content/pm/parsing/result/ParseResult;->getErrorMessage()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5}, Landroid/content/pm/parsing/result/ParseResult;->getException()Ljava/lang/Exception;

    move-result-object v9

    invoke-direct {v6, v7, v8, v9}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "lastModifiedTime":J
    .end local p0    # "ps":Lcom/android/server/pm/PackageSetting;
    .end local p1    # "parsedPackage":Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .end local p2    # "settingsVersionForPackage":Lcom/android/server/pm/Settings$VersionInfo;
    .end local p3    # "forceCollect":Z
    .end local p4    # "skipVerify":Z
    .end local p5    # "isPreNMR1Upgrade":Z
    throw v6
    :try_end_e2
    .catchall {:try_start_d0 .. :try_end_e2} :catchall_ce

    .line 1040
    .end local v4    # "input":Landroid/content/pm/parsing/result/ParseTypeImpl;
    .end local v5    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/content/pm/SigningDetails;>;"
    .restart local v0    # "lastModifiedTime":J
    .restart local p0    # "ps":Lcom/android/server/pm/PackageSetting;
    .restart local p1    # "parsedPackage":Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    .restart local p2    # "settingsVersionForPackage":Lcom/android/server/pm/Settings$VersionInfo;
    .restart local p3    # "forceCollect":Z
    .restart local p4    # "skipVerify":Z
    .restart local p5    # "isPreNMR1Upgrade":Z
    :goto_e2
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 1041
    throw v4
.end method

.method public static configurePackageComponents(Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 6
    .param p0, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;

    .line 819
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v0

    .line 820
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/SystemConfig;->getComponentsEnabledStates(Ljava/lang/String;)Landroid/util/ArrayMap;

    move-result-object v0

    .line 821
    .local v0, "componentsEnabledStates":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Boolean;>;"
    if-nez v0, :cond_f

    .line 822
    return-void

    .line 825
    :cond_f
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getActivities()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_19
    if-ltz v1, :cond_3b

    .line 826
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getActivities()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 827
    .local v2, "component":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    invoke-interface {v2}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    .line 828
    .local v3, "enabled":Ljava/lang/Boolean;
    if-eqz v3, :cond_38

    .line 829
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-static {v2, v4}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setEnabled(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 825
    .end local v2    # "component":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    .end local v3    # "enabled":Ljava/lang/Boolean;
    :cond_38
    add-int/lit8 v1, v1, -0x1

    goto :goto_19

    :cond_3b
    nop

    .line 833
    .end local v1    # "i":I
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getReceivers()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .restart local v1    # "i":I
    :goto_46
    if-ltz v1, :cond_68

    .line 834
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getReceivers()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedActivity;

    .line 835
    .restart local v2    # "component":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    invoke-interface {v2}, Lcom/android/internal/pm/pkg/component/ParsedActivity;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    .line 836
    .restart local v3    # "enabled":Ljava/lang/Boolean;
    if-eqz v3, :cond_65

    .line 837
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-static {v2, v4}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setEnabled(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 833
    .end local v2    # "component":Lcom/android/internal/pm/pkg/component/ParsedActivity;
    .end local v3    # "enabled":Ljava/lang/Boolean;
    :cond_65
    add-int/lit8 v1, v1, -0x1

    goto :goto_46

    :cond_68
    nop

    .line 841
    .end local v1    # "i":I
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getProviders()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .restart local v1    # "i":I
    :goto_73
    if-ltz v1, :cond_95

    .line 842
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getProviders()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedProvider;

    .line 843
    .local v2, "component":Lcom/android/internal/pm/pkg/component/ParsedProvider;
    invoke-interface {v2}, Lcom/android/internal/pm/pkg/component/ParsedProvider;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    .line 844
    .restart local v3    # "enabled":Ljava/lang/Boolean;
    if-eqz v3, :cond_92

    .line 845
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-static {v2, v4}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setEnabled(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 841
    .end local v2    # "component":Lcom/android/internal/pm/pkg/component/ParsedProvider;
    .end local v3    # "enabled":Ljava/lang/Boolean;
    :cond_92
    add-int/lit8 v1, v1, -0x1

    goto :goto_73

    :cond_95
    nop

    .line 849
    .end local v1    # "i":I
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getServices()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .restart local v1    # "i":I
    :goto_a0
    if-ltz v1, :cond_c2

    .line 850
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getServices()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedService;

    .line 851
    .local v2, "component":Lcom/android/internal/pm/pkg/component/ParsedService;
    invoke-interface {v2}, Lcom/android/internal/pm/pkg/component/ParsedService;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    .line 852
    .restart local v3    # "enabled":Ljava/lang/Boolean;
    if-eqz v3, :cond_bf

    .line 853
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-static {v2, v4}, Lcom/android/internal/pm/pkg/component/ComponentMutateUtils;->setEnabled(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Z)V

    .line 849
    .end local v2    # "component":Lcom/android/internal/pm/pkg/component/ParsedService;
    .end local v3    # "enabled":Ljava/lang/Boolean;
    :cond_bf
    add-int/lit8 v1, v1, -0x1

    goto :goto_a0

    :cond_c2
    nop

    .line 856
    .end local v1    # "i":I
    return-void
.end method

.method public static ensurePackageRenamed(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Ljava/lang/String;)V
    .registers 3
    .param p0, "parsedPackage"    # Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "renamedPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 784
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getOriginalPackages()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 785
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_19

    .line 788
    :cond_15
    invoke-interface {p0, p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setPackageName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 789
    return-void

    .line 786
    :cond_19
    :goto_19
    return-void
.end method

.method public static getAppLib32InstallDir()Ljava/io/File;
    .registers 3

    .line 1069
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "app-lib"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getRealPackageName(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 4
    .param p0, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "renamedPkgName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "isSystemApp"    # Z
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 765
    invoke-static {p0, p1}, Lcom/android/server/pm/ScanPackageUtils;->isPackageRenamed(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 766
    invoke-static {p0, p2}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRealPackageOrNull(Lcom/android/server/pm/pkg/AndroidPackage;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 768
    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getVendorPartitionVersion()I
    .registers 3

    .line 859
    const-string/jumbo v0, "ro.vndk.version"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 860
    .local v0, "version":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1e

    .line 862
    :try_start_d
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_11
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_11} :catch_12

    return v1

    .line 863
    :catch_12
    move-exception v1

    .line 864
    .local v1, "ignore":Ljava/lang/NumberFormatException;
    sget-object v2, Landroid/os/Build$VERSION;->ACTIVE_CODENAMES:[Ljava/lang/String;

    invoke-static {v2, v0}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 865
    const/16 v2, 0x2710

    return v2

    .line 869
    .end local v1    # "ignore":Ljava/lang/NumberFormatException;
    :cond_1e
    const/16 v1, 0x1c

    return v1
.end method

.method public static isPackageRenamed(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Z
    .registers 3
    .param p0, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "renamedPkgName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 774
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getOriginalPackages()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static scanPackageOnlyLI(Lcom/android/server/pm/ScanRequest;Lcom/android/server/pm/PackageManagerServiceInjector;ZJ)Lcom/android/server/pm/ScanResult;
    .registers 65
    .param p0, "request"    # Lcom/android/server/pm/ScanRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "injector"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p2, "isUnderFactoryTest"    # Z
    .param p3, "currentTime"    # J
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPm.mInstallLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    .line 124
    move-object/from16 v10, p0

    move-wide/from16 v11, p3

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getAbiHelper()Lcom/android/server/pm/PackageAbiHelper;

    move-result-object v13

    .line 125
    .local v13, "packageAbiHelper":Lcom/android/server/pm/PackageAbiHelper;
    iget-object v14, v10, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 126
    .local v14, "parsedPackage":Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    iget-object v0, v10, Lcom/android/server/pm/ScanRequest;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    .line 127
    .local v0, "pkgSetting":Lcom/android/server/pm/PackageSetting;
    iget-object v9, v10, Lcom/android/server/pm/ScanRequest;->mDisabledPkgSetting:Lcom/android/server/pm/PackageSetting;

    .line 128
    .local v9, "disabledPkgSetting":Lcom/android/server/pm/PackageSetting;
    iget-object v8, v10, Lcom/android/server/pm/ScanRequest;->mOriginalPkgSetting:Lcom/android/server/pm/PackageSetting;

    .line 129
    .local v8, "originalPkgSetting":Lcom/android/server/pm/PackageSetting;
    iget v7, v10, Lcom/android/server/pm/ScanRequest;->mParseFlags:I

    .line 130
    .local v7, "parseFlags":I
    iget v6, v10, Lcom/android/server/pm/ScanRequest;->mScanFlags:I

    .line 131
    .local v6, "scanFlags":I
    iget-object v5, v10, Lcom/android/server/pm/ScanRequest;->mRealPkgName:Ljava/lang/String;

    .line 132
    .local v5, "realPkgName":Ljava/lang/String;
    iget-object v4, v10, Lcom/android/server/pm/ScanRequest;->mOldSharedUserSetting:Lcom/android/server/pm/SharedUserSetting;

    .line 133
    .local v4, "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    iget-object v3, v10, Lcom/android/server/pm/ScanRequest;->mSharedUserSetting:Lcom/android/server/pm/SharedUserSetting;

    .line 134
    .local v3, "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    iget-object v2, v10, Lcom/android/server/pm/ScanRequest;->mUser:Landroid/os/UserHandle;

    .line 135
    .local v2, "user":Landroid/os/UserHandle;
    iget-boolean v1, v10, Lcom/android/server/pm/ScanRequest;->mIsPlatformPackage:Z

    .line 137
    .local v1, "isPlatformPackage":Z
    const/16 v43, 0x0

    .line 139
    .local v43, "changedAbiCodePath":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-boolean v15, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_SCANNING:Z

    const-string v11, "PackageManager"

    if-eqz v15, :cond_43

    .line 140
    const/high16 v12, -0x80000000

    and-int/2addr v12, v7

    if-eqz v12, :cond_43

    .line 141
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Scanning package "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    :cond_43
    new-instance v12, Ljava/io/File;

    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v12, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v20, v12

    .line 150
    .local v20, "destCodeFile":Ljava/io/File;
    const/4 v12, 0x0

    .line 151
    .local v12, "primaryCpuAbiFromSettings":Ljava/lang/String;
    const/4 v15, 0x0

    .line 152
    .local v15, "secondaryCpuAbiFromSettings":Ljava/lang/String;
    move/from16 v44, v1

    .end local v1    # "isPlatformPackage":Z
    .local v44, "isPlatformPackage":Z
    and-int/lit16 v1, v6, 0x1000

    move-object/from16 v16, v12

    .end local v12    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .local v16, "primaryCpuAbiFromSettings":Ljava/lang/String;
    const/16 v45, 0x0

    if-eqz v1, :cond_5c

    const/4 v1, 0x1

    goto :goto_5e

    :cond_5c
    move/from16 v1, v45

    .line 153
    .local v1, "needToDeriveAbi":Z
    :goto_5e
    const/high16 v17, 0x4000000

    and-int v17, v6, v17

    if-eqz v17, :cond_67

    const/16 v17, 0x1

    goto :goto_69

    :cond_67
    move/from16 v17, v45

    :goto_69
    move/from16 v46, v17

    .line 155
    .local v46, "isApex":Z
    if-nez v1, :cond_98

    .line 156
    if-eqz v0, :cond_92

    .line 161
    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v17

    if-eqz v17, :cond_85

    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v17

    invoke-interface/range {v17 .. v17}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->isStub()Z

    move-result v17

    if-eqz v17, :cond_85

    .line 162
    const/4 v1, 0x1

    move/from16 v47, v1

    move-object/from16 v1, v16

    goto :goto_9c

    .line 164
    :cond_85
    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getPrimaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v16

    .line 165
    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getSecondaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v15

    move/from16 v47, v1

    move-object/from16 v1, v16

    goto :goto_9c

    .line 169
    :cond_92
    const/4 v1, 0x1

    move/from16 v47, v1

    move-object/from16 v1, v16

    goto :goto_9c

    .line 155
    :cond_98
    move/from16 v47, v1

    move-object/from16 v1, v16

    .line 173
    .end local v16    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .local v1, "primaryCpuAbiFromSettings":Ljava/lang/String;
    .local v47, "needToDeriveAbi":Z
    :goto_9c
    const/16 v16, 0x0

    .line 174
    .local v16, "isPendingRestoreBefore":Z
    const-string v12, " to "

    move-object/from16 v48, v1

    .end local v1    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .local v48, "primaryCpuAbiFromSettings":Ljava/lang/String;
    if-eqz v0, :cond_ee

    if-eq v4, v3, :cond_ee

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v15

    .end local v15    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .local v17, "secondaryCpuAbiFromSettings":Ljava/lang/String;
    const-string v15, "Package "

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " shared user changed from "

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    const-string v15, "<nothing>"

    if-eqz v4, :cond_c7

    .line 178
    move-object/from16 v18, v15

    iget-object v15, v4, Lcom/android/server/pm/SharedUserSetting;->name:Ljava/lang/String;

    goto :goto_c9

    :cond_c7
    move-object/from16 v18, v15

    :goto_c9
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    if-eqz v3, :cond_d4

    iget-object v15, v3, Lcom/android/server/pm/SharedUserSetting;->name:Ljava/lang/String;

    goto :goto_d6

    :cond_d4
    move-object/from16 v15, v18

    :goto_d6
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "; replacing with new"

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 175
    const/4 v15, 0x5

    invoke-static {v15, v1}, Lcom/android/server/pm/PackageManagerService;->reportSettingsProblem(ILjava/lang/String;)V

    .line 184
    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->isPendingRestore()Z

    move-result v16

    .line 185
    const/4 v0, 0x0

    move/from16 v49, v16

    goto :goto_f2

    .line 174
    .end local v17    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v15    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    :cond_ee
    move-object/from16 v17, v15

    .line 188
    .end local v15    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v17    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    move/from16 v49, v16

    .end local v16    # "isPendingRestoreBefore":Z
    .local v49, "isPendingRestoreBefore":Z
    :goto_f2
    const/4 v1, 0x0

    .line 189
    .local v1, "usesSdkLibraries":[Ljava/lang/String;
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesSdkLibraries()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_111

    .line 190
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesSdkLibraries()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    new-array v1, v15, [Ljava/lang/String;

    .line 191
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesSdkLibraries()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-object/from16 v50, v1

    goto :goto_113

    .line 189
    :cond_111
    move-object/from16 v50, v1

    .line 194
    .end local v1    # "usesSdkLibraries":[Ljava/lang/String;
    .local v50, "usesSdkLibraries":[Ljava/lang/String;
    :goto_113
    const/4 v1, 0x0

    .line 195
    .local v1, "usesStaticLibraries":[Ljava/lang/String;
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesStaticLibraries()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_132

    .line 196
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesStaticLibraries()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    new-array v1, v15, [Ljava/lang/String;

    .line 197
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesStaticLibraries()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-object/from16 v51, v1

    goto :goto_134

    .line 195
    :cond_132
    move-object/from16 v51, v1

    .line 200
    .end local v1    # "usesStaticLibraries":[Ljava/lang/String;
    .local v51, "usesStaticLibraries":[Ljava/lang/String;
    :goto_134
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDomainVerificationManagerInternal()Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;->generateNewId()Ljava/util/UUID;

    move-result-object v52

    .line 205
    .local v52, "newDomainSetId":Ljava/util/UUID;
    if-nez v0, :cond_140

    const/4 v1, 0x1

    goto :goto_142

    :cond_140
    move/from16 v1, v45

    :goto_142
    move/from16 v53, v1

    .line 206
    .local v53, "createNewPackage":Z
    if-eqz v53, :cond_1c3

    .line 207
    and-int/lit16 v1, v6, 0x2000

    if-eqz v1, :cond_14d

    const/16 v30, 0x1

    goto :goto_14f

    :cond_14d
    move/from16 v30, v45

    .line 208
    .local v30, "instantApp":Z
    :goto_14f
    const v1, 0x8000

    and-int/2addr v1, v6

    if-eqz v1, :cond_158

    const/16 v31, 0x1

    goto :goto_15a

    :cond_158
    move/from16 v31, v45

    .line 209
    .local v31, "virtualPreload":Z
    :goto_15a
    const/high16 v1, 0x8000000

    and-int/2addr v1, v6

    if-eqz v1, :cond_162

    const/16 v32, 0x1

    goto :goto_164

    :cond_162
    move/from16 v32, v45

    .line 214
    .local v32, "isStoppedSystemApp":Z
    :goto_164
    const/4 v1, 0x0

    invoke-static {v14, v1}, Lcom/android/server/pm/parsing/PackageInfoUtils;->appInfoFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)I

    move-result v54

    .local v54, "pkgFlags":I
    move/from16 v26, v54

    .line 215
    invoke-static {v14, v1}, Lcom/android/server/pm/parsing/PackageInfoUtils;->appInfoPrivateFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)I

    move-result v1

    .local v1, "pkgPrivateFlags":I
    move/from16 v27, v1

    .line 218
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v55, v12

    move-object/from16 v12, v17

    .line 220
    .end local v17    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .local v12, "secondaryCpuAbiFromSettings":Ljava/lang/String;
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getNativeLibraryRootDir()Ljava/lang/String;

    move-result-object v21

    .line 221
    invoke-static {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRawPrimaryCpuAbi(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v22

    .line 222
    invoke-static {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRawSecondaryCpuAbi(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v23

    .line 223
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getLongVersionCode()J

    move-result-wide v24

    .line 225
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->getInstance()Lcom/android/server/pm/UserManagerService;

    move-result-object v33

    .line 226
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesSdkLibrariesVersionsMajor()[J

    move-result-object v35

    .line 227
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesSdkLibrariesOptional()[Z

    move-result-object v36

    .line 228
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesStaticLibrariesVersions()[J

    move-result-object v38

    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getMimeGroups()Ljava/util/Set;

    move-result-object v39

    .line 230
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getTargetSdkVersion()I

    move-result v41

    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getRestrictUpdateHash()[B

    move-result-object v42

    .line 218
    const/16 v29, 0x1

    move-object/from16 v16, v8

    move-object/from16 v17, v9

    move-object/from16 v18, v5

    move-object/from16 v19, v3

    move-object/from16 v28, v2

    move-object/from16 v34, v50

    move-object/from16 v37, v51

    move-object/from16 v40, v52

    invoke-static/range {v15 .. v42}, Lcom/android/server/pm/Settings;->createNewSetting(Ljava/lang/String;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;Ljava/lang/String;Lcom/android/server/pm/SharedUserSetting;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIILandroid/os/UserHandle;ZZZZLcom/android/server/pm/UserManagerService;[Ljava/lang/String;[J[Z[Ljava/lang/String;[JLjava/util/Set;Ljava/util/UUID;I[B)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    .line 233
    if-eqz v49, :cond_1c1

    .line 234
    const/4 v15, 0x1

    invoke-virtual {v0, v15}, Lcom/android/server/pm/PackageSetting;->setPendingRestore(Z)Lcom/android/server/pm/PackageSetting;

    .line 236
    .end local v1    # "pkgPrivateFlags":I
    .end local v30    # "instantApp":Z
    .end local v31    # "virtualPreload":Z
    .end local v32    # "isStoppedSystemApp":Z
    .end local v54    # "pkgFlags":I
    :cond_1c1
    move-object v15, v0

    goto :goto_21e

    .line 238
    .end local v12    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v17    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    :cond_1c3
    move-object/from16 v55, v12

    move-object/from16 v12, v17

    .end local v17    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v12    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    new-instance v1, Lcom/android/server/pm/PackageSetting;

    invoke-direct {v1, v0}, Lcom/android/server/pm/PackageSetting;-><init>(Lcom/android/server/pm/PackageSetting;)V

    move-object v0, v1

    .line 239
    invoke-virtual {v0, v14}, Lcom/android/server/pm/PackageSetting;->setPkg(Lcom/android/server/pm/pkg/AndroidPackage;)Lcom/android/server/pm/PackageSetting;

    .line 240
    and-int/lit16 v1, v6, 0x400

    if-eqz v1, :cond_1d7

    const/16 v41, 0x1

    goto :goto_1d9

    :cond_1d7
    move/from16 v41, v45

    .line 247
    .local v41, "isDontKill":Z
    :goto_1d9
    nop

    .line 248
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getNativeLibraryDir()Ljava/lang/String;

    move-result-object v26

    .line 249
    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getPrimaryCpuAbi()Ljava/lang/String;

    move-result-object v27

    .line 250
    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getSecondaryCpuAbi()Ljava/lang/String;

    move-result-object v28

    .line 251
    invoke-static {v14, v0}, Lcom/android/server/pm/parsing/PackageInfoUtils;->appInfoFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)I

    move-result v29

    .line 252
    invoke-static {v14, v0}, Lcom/android/server/pm/parsing/PackageInfoUtils;->appInfoPrivateFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)I

    move-result v30

    .line 253
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->getInstance()Lcom/android/server/pm/UserManagerService;

    move-result-object v31

    .line 254
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesSdkLibrariesVersionsMajor()[J

    move-result-object v33

    .line 255
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesSdkLibrariesOptional()[Z

    move-result-object v34

    .line 256
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getUsesStaticLibrariesVersions()[J

    move-result-object v36

    .line 257
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getMimeGroups()Ljava/util/Set;

    move-result-object v37

    .line 258
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getTargetSdkVersion()I

    move-result v39

    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getRestrictUpdateHash()[B

    move-result-object v40

    .line 247
    move-object/from16 v21, v0

    move-object/from16 v22, v9

    move-object/from16 v23, v4

    move-object/from16 v24, v3

    move-object/from16 v25, v20

    move-object/from16 v32, v50

    move-object/from16 v35, v51

    move-object/from16 v38, v52

    invoke-static/range {v21 .. v41}, Lcom/android/server/pm/Settings;->updatePackageSetting(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/SharedUserSetting;Lcom/android/server/pm/SharedUserSetting;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/android/server/pm/UserManagerService;[Ljava/lang/String;[J[Z[Ljava/lang/String;[JLjava/util/Set;Ljava/util/UUID;I[BZ)V

    move-object v15, v0

    .line 262
    .end local v0    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v41    # "isDontKill":Z
    .local v15, "pkgSetting":Lcom/android/server/pm/PackageSetting;
    :goto_21e
    if-eqz v53, :cond_24e

    if-eqz v8, :cond_24e

    .line 267
    invoke-virtual {v8}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v14, v0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setPackageName(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "New package "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getRealName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " renamed to replace old package "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 272
    .local v0, "msg":Ljava/lang/String;
    const/4 v1, 0x5

    invoke-static {v1, v0}, Lcom/android/server/pm/PackageManagerService;->reportSettingsProblem(ILjava/lang/String;)V

    .line 275
    .end local v0    # "msg":Ljava/lang/String;
    :cond_24e
    if-nez v2, :cond_253

    move/from16 v0, v45

    goto :goto_257

    :cond_253
    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    :goto_257
    move v1, v0

    .line 277
    .local v1, "userId":I
    if-nez v53, :cond_274

    .line 278
    and-int/lit16 v0, v6, 0x2000

    if-eqz v0, :cond_260

    const/4 v0, 0x1

    goto :goto_262

    :cond_260
    move/from16 v0, v45

    .line 279
    .local v0, "instantApp":Z
    :goto_262
    move-object/from16 v16, v2

    .end local v2    # "user":Landroid/os/UserHandle;
    .local v16, "user":Landroid/os/UserHandle;
    and-int/lit16 v2, v6, 0x4000

    if-eqz v2, :cond_26a

    const/4 v2, 0x1

    goto :goto_26c

    :cond_26a
    move/from16 v2, v45

    .line 280
    .local v2, "fullApp":Z
    :goto_26c
    move-object/from16 v17, v8

    move-object/from16 v8, p1

    .end local v8    # "originalPkgSetting":Lcom/android/server/pm/PackageSetting;
    .local v17, "originalPkgSetting":Lcom/android/server/pm/PackageSetting;
    invoke-static {v8, v15, v1, v0, v2}, Lcom/android/server/pm/ScanPackageUtils;->setInstantAppForUser(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageSetting;IZZ)V

    goto :goto_27a

    .line 277
    .end local v0    # "instantApp":Z
    .end local v16    # "user":Landroid/os/UserHandle;
    .end local v17    # "originalPkgSetting":Lcom/android/server/pm/PackageSetting;
    .local v2, "user":Landroid/os/UserHandle;
    .restart local v8    # "originalPkgSetting":Lcom/android/server/pm/PackageSetting;
    :cond_274
    move-object/from16 v16, v2

    move-object/from16 v17, v8

    move-object/from16 v8, p1

    .line 283
    .end local v2    # "user":Landroid/os/UserHandle;
    .end local v8    # "originalPkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v16    # "user":Landroid/os/UserHandle;
    .restart local v17    # "originalPkgSetting":Lcom/android/server/pm/PackageSetting;
    :goto_27a
    nop

    nop

    if-nez v9, :cond_28a

    and-int/lit8 v0, v6, 0x4

    if-eqz v0, :cond_292

    if-eqz v15, :cond_292

    .line 285
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->isSystem()Z

    move-result v0

    if-eqz v0, :cond_292

    .line 286
    :cond_28a
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getPkgState()Lcom/android/server/pm/pkg/PackageStateUnserialized;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/server/pm/pkg/PackageStateUnserialized;->setUpdatedSystemApp(Z)Lcom/android/server/pm/pkg/PackageStateUnserialized;

    .line 289
    :cond_292
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getTransientState()Lcom/android/server/pm/pkg/PackageStateUnserialized;

    move-result-object v0

    .line 290
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getCompatibility()Lcom/android/server/compat/PlatformCompat;

    move-result-object v2

    .line 289
    invoke-static {v15, v14, v3, v2}, Lcom/android/server/pm/SELinuxMMAC;->getSeInfo(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/SharedUserApi;Lcom/android/server/compat/PlatformCompat;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/pm/pkg/PackageStateUnserialized;->setSeInfo(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateUnserialized;

    .line 292
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->isSystem()Z

    move-result v0

    if-eqz v0, :cond_2aa

    .line 293
    invoke-static {v14}, Lcom/android/server/pm/ScanPackageUtils;->configurePackageComponents(Lcom/android/server/pm/pkg/AndroidPackage;)V

    .line 296
    :cond_2aa
    iget-object v0, v10, Lcom/android/server/pm/ScanRequest;->mCpuAbiOverride:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/server/pm/PackageManagerServiceUtils;->deriveAbiOverride(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 297
    .local v2, "cpuAbiOverride":Ljava/lang/String;
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->isSystem()Z

    move-result v10

    .line 298
    .local v10, "isSystemApp":Z
    move-object/from16 v18, v9

    .end local v9    # "disabledPkgSetting":Lcom/android/server/pm/PackageSetting;
    .local v18, "disabledPkgSetting":Lcom/android/server/pm/PackageSetting;
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->isUpdatedSystemApp()Z

    move-result v9

    .line 300
    .local v9, "isUpdatedSystemApp":Z
    invoke-static {}, Lcom/android/server/pm/ScanPackageUtils;->getAppLib32InstallDir()Ljava/io/File;

    move-result-object v8

    .line 303
    .local v8, "appLib32InstallDir":Ljava/io/File;
    if-nez v46, :cond_3ed

    .line 304
    and-int/lit8 v0, v6, 0x4

    if-nez v0, :cond_38d

    .line 305
    if-eqz v47, :cond_32b

    .line 306
    const-string v0, "derivePackageAbi"

    move-object/from16 v19, v11

    move-object/from16 v21, v12

    .end local v12    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .local v21, "secondaryCpuAbiFromSettings":Ljava/lang/String;
    const-wide/32 v11, 0x40000

    invoke-static {v11, v12, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 309
    nop

    .line 310
    move/from16 v57, v1

    move/from16 v22, v44

    move-object/from16 v56, v48

    .end local v1    # "userId":I
    .end local v44    # "isPlatformPackage":Z
    .end local v48    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .local v22, "isPlatformPackage":Z
    .local v56, "primaryCpuAbiFromSettings":Ljava/lang/String;
    .local v57, "userId":I
    move-object v1, v13

    move-object/from16 v23, v2

    .end local v2    # "cpuAbiOverride":Ljava/lang/String;
    .local v23, "cpuAbiOverride":Ljava/lang/String;
    move-object v2, v14

    move-object/from16 v24, v3

    .end local v3    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .local v24, "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    move v3, v10

    move-object/from16 v58, v4

    .end local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .local v58, "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    move v4, v9

    move-object/from16 v25, v5

    .end local v5    # "realPkgName":Ljava/lang/String;
    .local v25, "realPkgName":Ljava/lang/String;
    move-object/from16 v5, v23

    move/from16 v59, v6

    .end local v6    # "scanFlags":I
    .local v59, "scanFlags":I
    move-object v6, v8

    :try_start_2ea
    invoke-interface/range {v1 .. v6}, Lcom/android/server/pm/PackageAbiHelper;->derivePackageAbi(Lcom/android/server/pm/pkg/AndroidPackage;ZZLjava/lang/String;Ljava/io/File;)Landroid/util/Pair;

    move-result-object v0

    .line 316
    .local v0, "derivedAbi":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/pm/PackageAbiHelper$Abis;Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;>;"
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/pm/PackageAbiHelper$Abis;

    invoke-virtual {v1, v14}, Lcom/android/server/pm/PackageAbiHelper$Abis;->applyTo(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;)V

    .line 317
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;

    invoke-virtual {v1, v14}, Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;->applyTo(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;)V
    :try_end_2fc
    .catchall {:try_start_2ea .. :try_end_2fc} :catchall_326

    .line 319
    .end local v0    # "derivedAbi":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/pm/PackageAbiHelper$Abis;Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;>;"
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    .line 320
    nop

    .line 326
    invoke-static {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRawPrimaryCpuAbi(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v0

    .line 328
    .local v0, "pkgRawPrimaryCpuAbi":Ljava/lang/String;
    if-eqz v10, :cond_31c

    if-nez v9, :cond_31c

    if-nez v0, :cond_31c

    .line 329
    invoke-interface {v13, v14}, Lcom/android/server/pm/PackageAbiHelper;->getBundledAppAbis(Lcom/android/server/pm/pkg/AndroidPackage;)Lcom/android/server/pm/PackageAbiHelper$Abis;

    move-result-object v1

    .line 331
    .local v1, "abis":Lcom/android/server/pm/PackageAbiHelper$Abis;
    invoke-virtual {v1, v14}, Lcom/android/server/pm/PackageAbiHelper$Abis;->applyTo(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;)V

    .line 332
    invoke-virtual {v1, v15}, Lcom/android/server/pm/PackageAbiHelper$Abis;->applyTo(Lcom/android/server/pm/PackageSetting;)V

    .line 333
    nop

    .line 334
    invoke-interface {v13, v14, v10, v9, v8}, Lcom/android/server/pm/PackageAbiHelper;->deriveNativeLibraryPaths(Lcom/android/server/pm/pkg/AndroidPackage;ZZLjava/io/File;)Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;

    move-result-object v2

    .line 336
    .local v2, "nativeLibraryPaths":Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;
    invoke-virtual {v2, v14}, Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;->applyTo(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;)V

    .line 338
    .end local v0    # "pkgRawPrimaryCpuAbi":Ljava/lang/String;
    .end local v1    # "abis":Lcom/android/server/pm/PackageAbiHelper$Abis;
    .end local v2    # "nativeLibraryPaths":Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;
    :cond_31c
    move-object/from16 v2, v19

    move-object/from16 v12, v21

    move-object/from16 v11, v56

    move/from16 v6, v59

    goto/16 :goto_3b9

    .line 319
    :catchall_326
    move-exception v0

    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    .line 320
    throw v0

    .line 342
    .end local v21    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .end local v22    # "isPlatformPackage":Z
    .end local v23    # "cpuAbiOverride":Ljava/lang/String;
    .end local v24    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v25    # "realPkgName":Ljava/lang/String;
    .end local v56    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .end local v57    # "userId":I
    .end local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v59    # "scanFlags":I
    .local v1, "userId":I
    .local v2, "cpuAbiOverride":Ljava/lang/String;
    .restart local v3    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v5    # "realPkgName":Ljava/lang/String;
    .restart local v6    # "scanFlags":I
    .restart local v12    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v44    # "isPlatformPackage":Z
    .restart local v48    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    :cond_32b
    move/from16 v57, v1

    move-object/from16 v23, v2

    move-object/from16 v24, v3

    move-object/from16 v58, v4

    move-object/from16 v25, v5

    move/from16 v59, v6

    move-object/from16 v19, v11

    move-object/from16 v21, v12

    move/from16 v22, v44

    move-object/from16 v56, v48

    .end local v1    # "userId":I
    .end local v2    # "cpuAbiOverride":Ljava/lang/String;
    .end local v3    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v5    # "realPkgName":Ljava/lang/String;
    .end local v6    # "scanFlags":I
    .end local v12    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .end local v44    # "isPlatformPackage":Z
    .end local v48    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v21    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v22    # "isPlatformPackage":Z
    .restart local v23    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v24    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v25    # "realPkgName":Ljava/lang/String;
    .restart local v56    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v57    # "userId":I
    .restart local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v59    # "scanFlags":I
    move-object/from16 v11, v56

    .end local v56    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .local v11, "primaryCpuAbiFromSettings":Ljava/lang/String;
    invoke-interface {v14, v11}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v0

    .line 343
    nop

    .end local v21    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v12    # "secondaryCpuAbiFromSettings":Ljava/lang/String;
    invoke-interface {v0, v12}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSecondaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 345
    nop

    .line 346
    invoke-interface {v13, v14, v10, v9, v8}, Lcom/android/server/pm/PackageAbiHelper;->deriveNativeLibraryPaths(Lcom/android/server/pm/pkg/AndroidPackage;ZZLjava/io/File;)Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;

    move-result-object v0

    .line 348
    .local v0, "nativeLibraryPaths":Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;
    invoke-virtual {v0, v14}, Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;->applyTo(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;)V

    .line 350
    sget-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_ABI_SELECTION:Z

    if-eqz v1, :cond_388

    .line 351
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Using ABIS and native lib paths from settings : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 353
    invoke-static {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRawPrimaryCpuAbi(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 355
    invoke-static {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRawSecondaryCpuAbi(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 351
    move-object/from16 v2, v19

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_38a

    .line 350
    :cond_388
    move-object/from16 v2, v19

    .line 357
    .end local v0    # "nativeLibraryPaths":Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;
    :goto_38a
    move/from16 v6, v59

    goto :goto_3b9

    .line 359
    .end local v11    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .end local v22    # "isPlatformPackage":Z
    .end local v23    # "cpuAbiOverride":Ljava/lang/String;
    .end local v24    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v25    # "realPkgName":Ljava/lang/String;
    .end local v57    # "userId":I
    .end local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v59    # "scanFlags":I
    .restart local v1    # "userId":I
    .restart local v2    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v3    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v5    # "realPkgName":Ljava/lang/String;
    .restart local v6    # "scanFlags":I
    .restart local v44    # "isPlatformPackage":Z
    .restart local v48    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    :cond_38d
    move/from16 v57, v1

    move-object/from16 v23, v2

    move-object/from16 v24, v3

    move-object/from16 v58, v4

    move-object/from16 v25, v5

    move/from16 v59, v6

    move-object v2, v11

    move/from16 v22, v44

    move-object/from16 v11, v48

    .end local v1    # "userId":I
    .end local v2    # "cpuAbiOverride":Ljava/lang/String;
    .end local v3    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v5    # "realPkgName":Ljava/lang/String;
    .end local v44    # "isPlatformPackage":Z
    .end local v48    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v11    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v22    # "isPlatformPackage":Z
    .restart local v23    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v24    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v25    # "realPkgName":Ljava/lang/String;
    .restart local v57    # "userId":I
    .restart local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    and-int/lit16 v0, v6, 0x100

    if-eqz v0, :cond_3b1

    .line 364
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getPrimaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v14, v0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    move-result-object v0

    .line 365
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getSecondaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSecondaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 372
    :cond_3b1
    nop

    .line 373
    invoke-interface {v13, v14, v10, v9, v8}, Lcom/android/server/pm/PackageAbiHelper;->deriveNativeLibraryPaths(Lcom/android/server/pm/pkg/AndroidPackage;ZZLjava/io/File;)Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;

    move-result-object v0

    .line 375
    .restart local v0    # "nativeLibraryPaths":Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;
    invoke-virtual {v0, v14}, Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;->applyTo(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;)V

    .line 382
    .end local v0    # "nativeLibraryPaths":Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;
    :goto_3b9
    if-eqz v22, :cond_3fc

    .line 383
    sget-boolean v0, Landroid/os/Build;->MTK_HBT_ON_64BIT_ONLY_CHIP:Z

    if-eqz v0, :cond_3d6

    .line 384
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v0

    invoke-virtual {v0}, Ldalvik/system/VMRuntime;->is64Bit()Z

    move-result v0

    if-eqz v0, :cond_3ce

    .line 385
    sget-object v0, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    aget-object v0, v0, v45

    goto :goto_3d2

    :cond_3ce
    sget-object v0, Landroid/os/Build;->MTK_HBT_SUPPORTED_32_BIT_ABIS:[Ljava/lang/String;

    aget-object v0, v0, v45

    .line 384
    :goto_3d2
    invoke-interface {v14, v0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    goto :goto_3fc

    .line 387
    :cond_3d6
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v0

    invoke-virtual {v0}, Ldalvik/system/VMRuntime;->is64Bit()Z

    move-result v0

    if-eqz v0, :cond_3e5

    .line 388
    sget-object v0, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    aget-object v0, v0, v45

    goto :goto_3e9

    :cond_3e5
    sget-object v0, Landroid/os/Build;->SUPPORTED_32_BIT_ABIS:[Ljava/lang/String;

    aget-object v0, v0, v45

    .line 387
    :goto_3e9
    invoke-interface {v14, v0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    goto :goto_3fc

    .line 303
    .end local v11    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .end local v22    # "isPlatformPackage":Z
    .end local v23    # "cpuAbiOverride":Ljava/lang/String;
    .end local v24    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v25    # "realPkgName":Ljava/lang/String;
    .end local v57    # "userId":I
    .end local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v1    # "userId":I
    .restart local v2    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v3    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v5    # "realPkgName":Ljava/lang/String;
    .restart local v44    # "isPlatformPackage":Z
    .restart local v48    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    :cond_3ed
    move/from16 v57, v1

    move-object/from16 v23, v2

    move-object/from16 v24, v3

    move-object/from16 v58, v4

    move-object/from16 v25, v5

    move-object v2, v11

    move/from16 v22, v44

    move-object/from16 v11, v48

    .line 397
    .end local v1    # "userId":I
    .end local v2    # "cpuAbiOverride":Ljava/lang/String;
    .end local v3    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .end local v5    # "realPkgName":Ljava/lang/String;
    .end local v44    # "isPlatformPackage":Z
    .end local v48    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v11    # "primaryCpuAbiFromSettings":Ljava/lang/String;
    .restart local v22    # "isPlatformPackage":Z
    .restart local v23    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v24    # "sharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v25    # "realPkgName":Ljava/lang/String;
    .restart local v57    # "userId":I
    .restart local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    :cond_3fc
    :goto_3fc
    and-int/lit8 v0, v6, 0x1

    if-nez v0, :cond_421

    and-int/lit8 v0, v6, 0x4

    if-eqz v0, :cond_421

    .line 398
    move-object/from16 v5, v23

    .end local v23    # "cpuAbiOverride":Ljava/lang/String;
    .local v5, "cpuAbiOverride":Ljava/lang/String;
    if-nez v5, :cond_423

    .line 399
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring persisted ABI override for package "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 399
    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_423

    .line 397
    .end local v5    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v23    # "cpuAbiOverride":Ljava/lang/String;
    :cond_421
    move-object/from16 v5, v23

    .line 404
    .end local v23    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v5    # "cpuAbiOverride":Ljava/lang/String;
    :cond_423
    :goto_423
    invoke-static {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRawPrimaryCpuAbi(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Lcom/android/server/pm/PackageSetting;->setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    .line 405
    invoke-static {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRawSecondaryCpuAbi(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/pm/PackageSetting;->setSecondaryCpuAbi(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    .line 406
    invoke-virtual {v0, v5}, Lcom/android/server/pm/PackageSetting;->setCpuAbiOverride(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    .line 408
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_ABI_SELECTION:Z

    if-eqz v0, :cond_476

    .line 409
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Resolved nativeLibraryRoot for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " to root="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 410
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getNativeLibraryRootDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", to dir="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 411
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getNativeLibraryDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isa="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 412
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->isNativeLibraryRootRequiresIsa()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 409
    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    :cond_476
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getNativeLibraryRootDir()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Lcom/android/server/pm/PackageSetting;->setLegacyNativeLibraryPath(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    .line 419
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_ABI_SELECTION:Z

    if-eqz v0, :cond_4bd

    .line 420
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Abis for package["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] are primary="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 421
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getPrimaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " secondary="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 422
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getSecondaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " abiOverride="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 423
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getCpuAbiOverride()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 420
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    :cond_4bd
    and-int/lit8 v0, v6, 0x10

    if-nez v0, :cond_4d3

    move-object/from16 v4, v58

    .end local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    if-eqz v4, :cond_4d5

    .line 433
    nop

    .line 435
    invoke-virtual {v4}, Lcom/android/server/pm/SharedUserSetting;->getPackageStates()Landroid/util/ArraySet;

    move-result-object v0

    .line 434
    invoke-interface {v13, v0, v14}, Lcom/android/server/pm/PackageAbiHelper;->getAdjustedAbiForSharedUser(Landroid/util/ArraySet;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v0

    .line 433
    invoke-static {v4, v14, v0}, Lcom/android/server/pm/ScanPackageUtils;->applyAdjustedAbiToSharedUser(Lcom/android/server/pm/SharedUserSetting;Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Ljava/lang/String;)Ljava/util/List;

    move-result-object v43

    goto :goto_4d5

    .line 426
    .end local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    :cond_4d3
    move-object/from16 v4, v58

    .line 438
    .end local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    :cond_4d5
    :goto_4d5
    nop

    nop

    if-eqz p2, :cond_4e7

    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    .line 439
    const-string v1, "android.permission.FACTORY_TEST"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e7

    const/4 v0, 0x1

    goto :goto_4e9

    :cond_4e7
    move/from16 v0, v45

    .line 438
    :goto_4e9
    invoke-interface {v14, v0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setFactoryTest(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    .line 441
    if-eqz v10, :cond_4f3

    .line 442
    const/4 v0, 0x1

    invoke-virtual {v15, v0}, Lcom/android/server/pm/PackageSetting;->setIsOrphaned(Z)Lcom/android/server/pm/PackageSetting;

    goto :goto_4f4

    .line 441
    :cond_4f3
    const/4 v0, 0x1

    .line 446
    :goto_4f4
    invoke-static {v14}, Lcom/android/server/pm/PackageManagerServiceUtils;->getLastModifiedTime(Lcom/android/server/pm/pkg/AndroidPackage;)J

    move-result-wide v0

    .line 447
    .local v0, "scanFileTime":J
    const/4 v3, -0x1

    move/from16 v19, v10

    move/from16 v10, v57

    .end local v57    # "userId":I
    .local v10, "userId":I
    .local v19, "isSystemApp":Z
    if-ne v10, v3, :cond_508

    .line 448
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getUserStates()Landroid/util/SparseArray;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/pm/pkg/PackageStateUtils;->getEarliestFirstInstallTime(Landroid/util/SparseArray;)J

    move-result-wide v26

    goto :goto_510

    .line 449
    :cond_508
    invoke-virtual {v15, v10}, Lcom/android/server/pm/PackageSetting;->readUserState(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageUserState;->getFirstInstallTimeMillis()J

    move-result-wide v26

    :goto_510
    nop

    .line 450
    .local v26, "existingFirstInstallTime":J
    const-wide/16 v28, 0x0

    move-object/from16 v58, v4

    move-object v4, v2

    move-wide/from16 v2, p3

    .end local v4    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .restart local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    cmp-long v21, v2, v28

    if-eqz v21, :cond_534

    .line 451
    cmp-long v21, v26, v28

    if-nez v21, :cond_52a

    .line 452
    move-object/from16 v23, v5

    .end local v5    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v23    # "cpuAbiOverride":Ljava/lang/String;
    invoke-virtual {v15, v2, v3, v10}, Lcom/android/server/pm/PackageSetting;->setFirstInstallTime(JI)Lcom/android/server/pm/PackageSetting;

    move-result-object v5

    .line 453
    invoke-virtual {v5, v2, v3}, Lcom/android/server/pm/PackageSetting;->setLastUpdateTime(J)Lcom/android/server/pm/PackageSetting;

    goto :goto_551

    .line 454
    .end local v23    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v5    # "cpuAbiOverride":Ljava/lang/String;
    :cond_52a
    move-object/from16 v23, v5

    .end local v5    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v23    # "cpuAbiOverride":Ljava/lang/String;
    and-int/lit8 v5, v6, 0x8

    if-eqz v5, :cond_551

    .line 455
    invoke-virtual {v15, v2, v3}, Lcom/android/server/pm/PackageSetting;->setLastUpdateTime(J)Lcom/android/server/pm/PackageSetting;

    goto :goto_551

    .line 457
    .end local v23    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v5    # "cpuAbiOverride":Ljava/lang/String;
    :cond_534
    move-object/from16 v23, v5

    .end local v5    # "cpuAbiOverride":Ljava/lang/String;
    .restart local v23    # "cpuAbiOverride":Ljava/lang/String;
    cmp-long v5, v26, v28

    if-nez v5, :cond_542

    .line 459
    invoke-virtual {v15, v0, v1, v10}, Lcom/android/server/pm/PackageSetting;->setFirstInstallTime(JI)Lcom/android/server/pm/PackageSetting;

    move-result-object v5

    .line 460
    invoke-virtual {v5, v0, v1}, Lcom/android/server/pm/PackageSetting;->setLastUpdateTime(J)Lcom/android/server/pm/PackageSetting;

    goto :goto_551

    .line 461
    :cond_542
    and-int/lit8 v5, v7, 0x10

    if-eqz v5, :cond_551

    .line 462
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getLastModifiedTime()J

    move-result-wide v28

    cmp-long v5, v0, v28

    if-eqz v5, :cond_551

    .line 465
    invoke-virtual {v15, v0, v1}, Lcom/android/server/pm/PackageSetting;->setLastUpdateTime(J)Lcom/android/server/pm/PackageSetting;

    .line 468
    :cond_551
    :goto_551
    invoke-virtual {v15, v0, v1}, Lcom/android/server/pm/PackageSetting;->setLastModifiedTime(J)Lcom/android/server/pm/PackageSetting;

    .line 470
    invoke-virtual {v15, v14}, Lcom/android/server/pm/PackageSetting;->setPkg(Lcom/android/server/pm/pkg/AndroidPackage;)Lcom/android/server/pm/PackageSetting;

    move-result-object v5

    .line 471
    move-wide/from16 v28, v0

    .end local v0    # "scanFileTime":J
    .local v28, "scanFileTime":J
    invoke-static {v14, v15}, Lcom/android/server/pm/parsing/PackageInfoUtils;->appInfoFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)I

    move-result v0

    invoke-virtual {v5, v0}, Lcom/android/server/pm/SettingBase;->setFlags(I)Lcom/android/server/pm/SettingBase;

    move-result-object v0

    .line 472
    invoke-static {v14, v15}, Lcom/android/server/pm/parsing/PackageInfoUtils;->appInfoPrivateFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/pm/SettingBase;->setPrivateFlags(I)Lcom/android/server/pm/SettingBase;

    .line 473
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getLongVersionCode()J

    move-result-wide v0

    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v30

    cmp-long v0, v0, v30

    if-eqz v0, :cond_57c

    .line 474
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getLongVersionCode()J

    move-result-wide v0

    invoke-virtual {v15, v0, v1}, Lcom/android/server/pm/PackageSetting;->setLongVersionCode(J)Lcom/android/server/pm/PackageSetting;

    .line 477
    :cond_57c
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getVolumeUuid()Ljava/lang/String;

    move-result-object v0

    .line 478
    .local v0, "volumeUuid":Ljava/lang/String;
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getVolumeUuid()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5cc

    .line 479
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Update"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->isSystem()Z

    move-result v5

    if-eqz v5, :cond_59d

    const-string v5, " system"

    goto :goto_59f

    :cond_59d
    const-string v5, ""

    :goto_59f
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " package "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 481
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " volume from "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getVolumeUuid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v55

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 479
    invoke-static {v4, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    invoke-virtual {v15, v0}, Lcom/android/server/pm/PackageSetting;->setVolumeUuid(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    .line 487
    :cond_5cc
    const/4 v1, 0x0

    .line 488
    .local v1, "sdkLibraryInfo":Landroid/content/pm/SharedLibraryInfo;
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getSdkLibraryName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5de

    .line 489
    invoke-static {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->createSharedLibraryForSdk(Lcom/android/server/pm/pkg/AndroidPackage;)Landroid/content/pm/SharedLibraryInfo;

    move-result-object v1

    move-object/from16 v21, v1

    goto :goto_5e0

    .line 488
    :cond_5de
    move-object/from16 v21, v1

    .line 491
    .end local v1    # "sdkLibraryInfo":Landroid/content/pm/SharedLibraryInfo;
    .local v21, "sdkLibraryInfo":Landroid/content/pm/SharedLibraryInfo;
    :goto_5e0
    const/4 v1, 0x0

    .line 492
    .local v1, "staticSharedLibraryInfo":Landroid/content/pm/SharedLibraryInfo;
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getStaticSharedLibraryName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5f3

    .line 493
    nop

    .line 494
    invoke-static {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->createSharedLibraryForStatic(Lcom/android/server/pm/pkg/AndroidPackage;)Landroid/content/pm/SharedLibraryInfo;

    move-result-object v1

    move-object/from16 v30, v1

    goto :goto_5f5

    .line 492
    :cond_5f3
    move-object/from16 v30, v1

    .line 496
    .end local v1    # "staticSharedLibraryInfo":Landroid/content/pm/SharedLibraryInfo;
    .local v30, "staticSharedLibraryInfo":Landroid/content/pm/SharedLibraryInfo;
    :goto_5f5
    const/4 v1, 0x0

    .line 497
    .local v1, "dynamicSharedLibraryInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getLibraryNames()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_633

    .line 498
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getLibraryNames()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    move-object v1, v4

    .line 499
    invoke-interface {v14}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getLibraryNames()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_616
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_62f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 500
    .local v5, "name":Ljava/lang/String;
    nop

    .line 501
    move-object/from16 v31, v0

    .end local v0    # "volumeUuid":Ljava/lang/String;
    .local v31, "volumeUuid":Ljava/lang/String;
    invoke-static {v14, v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->createSharedLibraryForDynamic(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Landroid/content/pm/SharedLibraryInfo;

    move-result-object v0

    .line 500
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 502
    .end local v5    # "name":Ljava/lang/String;
    move-object/from16 v0, v31

    goto :goto_616

    .line 499
    .end local v31    # "volumeUuid":Ljava/lang/String;
    .restart local v0    # "volumeUuid":Ljava/lang/String;
    :cond_62f
    move-object/from16 v31, v0

    .end local v0    # "volumeUuid":Ljava/lang/String;
    .restart local v31    # "volumeUuid":Ljava/lang/String;
    move-object v0, v1

    goto :goto_636

    .line 497
    .end local v31    # "volumeUuid":Ljava/lang/String;
    .restart local v0    # "volumeUuid":Ljava/lang/String;
    :cond_633
    move-object/from16 v31, v0

    .end local v0    # "volumeUuid":Ljava/lang/String;
    .restart local v31    # "volumeUuid":Ljava/lang/String;
    move-object v0, v1

    .line 505
    .end local v1    # "dynamicSharedLibraryInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .local v0, "dynamicSharedLibraryInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    :goto_636
    new-instance v32, Lcom/android/server/pm/ScanResult;

    if-nez v53, :cond_63c

    const/4 v5, 0x1

    goto :goto_63e

    :cond_63c
    move/from16 v5, v45

    :goto_63e
    const/16 v33, -0x1

    move-object/from16 v1, v32

    move-object/from16 v2, p0

    move-object v3, v15

    move-object/from16 v34, v58

    .end local v58    # "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    .local v34, "oldSharedUserSetting":Lcom/android/server/pm/SharedUserSetting;
    move-object/from16 v4, v43

    move/from16 v35, v6

    .end local v6    # "scanFlags":I
    .local v35, "scanFlags":I
    move/from16 v6, v33

    move/from16 v33, v7

    .end local v7    # "parseFlags":I
    .local v33, "parseFlags":I
    move-object/from16 v7, v21

    move-object/from16 v36, v8

    .end local v8    # "appLib32InstallDir":Ljava/io/File;
    .local v36, "appLib32InstallDir":Ljava/io/File;
    move-object/from16 v8, v30

    move/from16 v37, v9

    .end local v9    # "isUpdatedSystemApp":Z
    .local v37, "isUpdatedSystemApp":Z
    move-object v9, v0

    invoke-direct/range {v1 .. v9}, Lcom/android/server/pm/ScanResult;-><init>(Lcom/android/server/pm/ScanRequest;Lcom/android/server/pm/PackageSetting;Ljava/util/List;ZILandroid/content/pm/SharedLibraryInfo;Landroid/content/pm/SharedLibraryInfo;Ljava/util/List;)V

    return-object v32
.end method

.method public static setInstantAppForUser(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageSetting;IZZ)V
    .registers 12
    .param p0, "injector"    # Lcom/android/server/pm/PackageManagerServiceInjector;
    .param p1, "pkgSetting"    # Lcom/android/server/pm/PackageSetting;
    .param p2, "userId"    # I
    .param p3, "instantApp"    # Z
    .param p4, "fullApp"    # Z

    .line 1047
    if-nez p3, :cond_5

    if-nez p4, :cond_5

    .line 1048
    return-void

    .line 1050
    :cond_5
    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p2, v0, :cond_22

    .line 1051
    if-eqz p3, :cond_16

    invoke-virtual {p1, p2}, Lcom/android/server/pm/PackageSetting;->getInstantApp(I)Z

    move-result v0

    if-nez v0, :cond_16

    .line 1052
    invoke-virtual {p1, v2, p2}, Lcom/android/server/pm/PackageSetting;->setInstantApp(ZI)V

    goto :goto_4b

    .line 1053
    :cond_16
    if-eqz p4, :cond_4b

    invoke-virtual {p1, p2}, Lcom/android/server/pm/PackageSetting;->getInstantApp(I)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 1054
    invoke-virtual {p1, v1, p2}, Lcom/android/server/pm/PackageSetting;->setInstantApp(ZI)V

    goto :goto_4b

    .line 1057
    :cond_22
    invoke-virtual {p0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v0

    array-length v3, v0

    move v4, v1

    :goto_2c
    nop

    if-ge v4, v3, :cond_4b

    aget v5, v0, v4

    .line 1058
    .local v5, "currentUserId":I
    if-eqz p3, :cond_3d

    invoke-virtual {p1, v5}, Lcom/android/server/pm/PackageSetting;->getInstantApp(I)Z

    move-result v6

    if-nez v6, :cond_3d

    .line 1059
    invoke-virtual {p1, v2, v5}, Lcom/android/server/pm/PackageSetting;->setInstantApp(ZI)V

    goto :goto_48

    .line 1060
    :cond_3d
    if-eqz p4, :cond_48

    invoke-virtual {p1, v5}, Lcom/android/server/pm/PackageSetting;->getInstantApp(I)Z

    move-result v6

    if-eqz v6, :cond_48

    .line 1061
    invoke-virtual {p1, v1, v5}, Lcom/android/server/pm/PackageSetting;->setInstantApp(ZI)V

    .line 1057
    .end local v5    # "currentUserId":I
    :cond_48
    :goto_48
    add-int/lit8 v4, v4, 0x1

    goto :goto_2c

    .line 1065
    :cond_4b
    :goto_4b
    return-void
.end method
