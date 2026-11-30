.class public abstract Lcom/motorola/internal/security/IMotoSecurityManagerService$Stub;
.super Landroid/os/Binder;
.source "IMotoSecurityManagerService.java"

# interfaces
.implements Lcom/motorola/internal/security/IMotoSecurityManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/security/IMotoSecurityManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/internal/security/IMotoSecurityManagerService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_addAppToFolder:I = 0x42

.field static final blacklist TRANSACTION_buildSecureVaultAppNotification:I = 0xc

.field static final blacklist TRANSACTION_canAppBeInstalled:I = 0x41

.field static final blacklist TRANSACTION_changeSecureVaultIconAndLabel:I = 0x3

.field static final blacklist TRANSACTION_changeSecureVaultIconAndLabelStr:I = 0x4

.field static final blacklist TRANSACTION_clearResetPasswordToken:I = 0x46

.field static final blacklist TRANSACTION_forceUnlockDevice:I = 0x40

.field static final blacklist TRANSACTION_getAvailableAppsToVaultProfile:I = 0x10

.field static final blacklist TRANSACTION_getCheckinValues:I = 0x2a

.field static final blacklist TRANSACTION_getFeaturesValue:I = 0x32

.field static final blacklist TRANSACTION_getGoogleAccounts:I = 0x34

.field static final blacklist TRANSACTION_getMainUserApps:I = 0x11

.field static final blacklist TRANSACTION_getMotoSecurityVersion:I = 0x1

.field static final blacklist TRANSACTION_getPolicyBoolean:I = 0x2c

.field static final blacklist TRANSACTION_getPolicyInt:I = 0x48

.field static final blacklist TRANSACTION_getPolicyString:I = 0x4b

.field static final blacklist TRANSACTION_getSecureVaultAppStringResource:I = 0x26

.field static final blacklist TRANSACTION_getSecureVaultIconId:I = 0x5

.field static final blacklist TRANSACTION_getSecureVaultLockTimeout:I = 0x2d

.field static final blacklist TRANSACTION_getSecureVaultName:I = 0x7

.field static final blacklist TRANSACTION_getSecureVaultNameId:I = 0x6

.field static final blacklist TRANSACTION_getUidsAllowedOnSecureLock:I = 0x3f

.field static final blacklist TRANSACTION_getUidsBlockedOnUnsecureNetworks:I = 0x38

.field static final blacklist TRANSACTION_getUserIconBadgeResId:I = 0x39

.field static final blacklist TRANSACTION_getVaultProfileActivityInfos:I = 0x13

.field static final blacklist TRANSACTION_getVaultProfileApps:I = 0x12

.field static final blacklist TRANSACTION_getVaultProfileUid:I = 0xd

.field static final blacklist TRANSACTION_handleFailedActivityStart:I = 0x25

.field static final blacklist TRANSACTION_hasLauncherActivityEnabledInMainUser:I = 0x20

.field static final blacklist TRANSACTION_hasVaultProfile:I = 0x14

.field static final blacklist TRANSACTION_hideSecureVaultApp:I = 0x1c

.field static final blacklist TRANSACTION_installExistingPackageToVaultProfile:I = 0x19

.field static final blacklist TRANSACTION_invalidateSecureVaultBiometricAuthentication:I = 0x3a

.field static final blacklist TRANSACTION_isDeviceEncryptionEnabled:I = 0x9

.field static final blacklist TRANSACTION_isDeviceSecure:I = 0xa

.field static final blacklist TRANSACTION_isFeatureUnavailableForVaultApp:I = 0x2e

.field static final blacklist TRANSACTION_isFullUserContext:I = 0x17

.field static final blacklist TRANSACTION_isIconThemeEnabled:I = 0x24

.field static final blacklist TRANSACTION_isLastResumedActivityOfVaultProfile:I = 0x1d

.field static final blacklist TRANSACTION_isLockScreenSecuredByPin:I = 0x8

.field static final blacklist TRANSACTION_isMigratingGoogleAccount:I = 0x36

.field static final blacklist TRANSACTION_isResetPasswordTokenActive:I = 0x44

.field static final blacklist TRANSACTION_isSecureLockEnforcedForUid:I = 0x49

.field static final blacklist TRANSACTION_isSecureVaultFaceEnabled:I = 0x30

.field static final blacklist TRANSACTION_isSecureVaultFileTransferSupported:I = 0x1e

.field static final blacklist TRANSACTION_isSecureVaultFingerprintEnabled:I = 0x2f

.field static final blacklist TRANSACTION_isSecureVaultUsbFileTransferEnabled:I = 0x28

.field static final blacklist TRANSACTION_isVaultProfileContext:I = 0x18

.field static final blacklist TRANSACTION_isVaultProfileUnlocked:I = 0x2

.field static final blacklist TRANSACTION_migrateGoogleAccount:I = 0x35

.field static final blacklist TRANSACTION_processShareIntentQueryList:I = 0x31

.field static final blacklist TRANSACTION_registerEventToCheckinAnalytics:I = 0x29

.field static final blacklist TRANSACTION_removeVaultProfileUser:I = 0x16

.field static final blacklist TRANSACTION_resetPasswordWithToken:I = 0x45

.field static final blacklist TRANSACTION_sendIntentAsParentUser:I = 0xe

.field static final blacklist TRANSACTION_sendIntentAsVaultProfile:I = 0xf

.field static final blacklist TRANSACTION_setCustomIcon:I = 0x3c

.field static final blacklist TRANSACTION_setLauncherActivitiesEnabledSettingInMainUser:I = 0x21

.field static final blacklist TRANSACTION_setPolicy:I = 0x2b

.field static final blacklist TRANSACTION_setPolicyInt:I = 0x47

.field static final blacklist TRANSACTION_setPolicyString:I = 0x4a

.field static final blacklist TRANSACTION_setResetPasswordToken:I = 0x43

.field static final blacklist TRANSACTION_setSecureVaultAppNotificationState:I = 0xb

.field static final blacklist TRANSACTION_setSecureVaultLockOnScreenLock:I = 0x22

.field static final blacklist TRANSACTION_setSecureVaultLockTimeout:I = 0x23

.field static final blacklist TRANSACTION_setSecureVaultUsbFileTransferEnabled:I = 0x27

.field static final blacklist TRANSACTION_setUidAllowedInSecureLock:I = 0x3e

.field static final blacklist TRANSACTION_setUidBlockedOnUnsecureNetworks:I = 0x37

.field static final blacklist TRANSACTION_setUsbFunctionsAuthenticated:I = 0x1f

.field static final blacklist TRANSACTION_setupVaultProfileUser:I = 0x15

.field static final blacklist TRANSACTION_setupVaultProfileUserWithAccount:I = 0x33

.field static final blacklist TRANSACTION_shouldExcludeVaultProfile:I = 0x3d

.field static final blacklist TRANSACTION_startActivityAsVaultProfile:I = 0x1b

.field static final blacklist TRANSACTION_uninstallAppInVaultProfile:I = 0x1a

.field static final blacklist TRANSACTION_uninstallAppsFromPrimaryProfile:I = 0x3b


# direct methods
.method public constructor whitelist <init>()V
    .registers 2

    .line 301
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 302
    const-string v0, "com.motorola.internal.security.IMotoSecurityManagerService"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static whitelist asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/security/IMotoSecurityManagerService;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 313
    :cond_4
    const-string v0, "com.motorola.internal.security.IMotoSecurityManagerService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 314
    instance-of v1, v0, Lcom/motorola/internal/security/IMotoSecurityManagerService;

    if-eqz v1, :cond_13

    .line 315
    check-cast v0, Lcom/motorola/internal/security/IMotoSecurityManagerService;

    return-object v0

    .line 317
    :cond_13
    new-instance v0, Lcom/motorola/internal/security/IMotoSecurityManagerService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_e6

    const/4 p0, 0x0

    return-object p0

    .line 626
    :pswitch_5
    const-string p0, "getPolicyString"

    return-object p0

    .line 622
    :pswitch_8
    const-string p0, "setPolicyString"

    return-object p0

    .line 618
    :pswitch_b
    const-string p0, "isSecureLockEnforcedForUid"

    return-object p0

    .line 614
    :pswitch_e
    const-string p0, "getPolicyInt"

    return-object p0

    .line 610
    :pswitch_11
    const-string p0, "setPolicyInt"

    return-object p0

    .line 606
    :pswitch_14
    const-string p0, "clearResetPasswordToken"

    return-object p0

    .line 602
    :pswitch_17
    const-string p0, "resetPasswordWithToken"

    return-object p0

    .line 598
    :pswitch_1a
    const-string p0, "isResetPasswordTokenActive"

    return-object p0

    .line 594
    :pswitch_1d
    const-string p0, "setResetPasswordToken"

    return-object p0

    .line 590
    :pswitch_20
    const-string p0, "addAppToFolder"

    return-object p0

    .line 586
    :pswitch_23
    const-string p0, "canAppBeInstalled"

    return-object p0

    .line 582
    :pswitch_26
    const-string p0, "forceUnlockDevice"

    return-object p0

    .line 578
    :pswitch_29
    const-string p0, "getUidsAllowedOnSecureLock"

    return-object p0

    .line 574
    :pswitch_2c
    const-string p0, "setUidAllowedInSecureLock"

    return-object p0

    .line 570
    :pswitch_2f
    const-string p0, "shouldExcludeVaultProfile"

    return-object p0

    .line 566
    :pswitch_32
    const-string p0, "setCustomIcon"

    return-object p0

    .line 562
    :pswitch_35
    const-string p0, "uninstallAppsFromPrimaryProfile"

    return-object p0

    .line 558
    :pswitch_38
    const-string p0, "invalidateSecureVaultBiometricAuthentication"

    return-object p0

    .line 554
    :pswitch_3b
    const-string p0, "getUserIconBadgeResId"

    return-object p0

    .line 550
    :pswitch_3e
    const-string p0, "getUidsBlockedOnUnsecureNetworks"

    return-object p0

    .line 546
    :pswitch_41
    const-string p0, "setUidBlockedOnUnsecureNetworks"

    return-object p0

    .line 542
    :pswitch_44
    const-string p0, "isMigratingGoogleAccount"

    return-object p0

    .line 538
    :pswitch_47
    const-string p0, "migrateGoogleAccount"

    return-object p0

    .line 534
    :pswitch_4a
    const-string p0, "getGoogleAccounts"

    return-object p0

    .line 530
    :pswitch_4d
    const-string p0, "setupVaultProfileUserWithAccount"

    return-object p0

    .line 526
    :pswitch_50
    const-string p0, "getFeaturesValue"

    return-object p0

    .line 522
    :pswitch_53
    const-string p0, "processShareIntentQueryList"

    return-object p0

    .line 518
    :pswitch_56
    const-string p0, "isSecureVaultFaceEnabled"

    return-object p0

    .line 514
    :pswitch_59
    const-string p0, "isSecureVaultFingerprintEnabled"

    return-object p0

    .line 510
    :pswitch_5c
    const-string p0, "isFeatureUnavailableForVaultApp"

    return-object p0

    .line 506
    :pswitch_5f
    const-string p0, "getSecureVaultLockTimeout"

    return-object p0

    .line 502
    :pswitch_62
    const-string p0, "getPolicyBoolean"

    return-object p0

    .line 498
    :pswitch_65
    const-string p0, "setPolicy"

    return-object p0

    .line 494
    :pswitch_68
    const-string p0, "getCheckinValues"

    return-object p0

    .line 490
    :pswitch_6b
    const-string p0, "registerEventToCheckinAnalytics"

    return-object p0

    .line 486
    :pswitch_6e
    const-string p0, "isSecureVaultUsbFileTransferEnabled"

    return-object p0

    .line 482
    :pswitch_71
    const-string p0, "setSecureVaultUsbFileTransferEnabled"

    return-object p0

    .line 478
    :pswitch_74
    const-string p0, "getSecureVaultAppStringResource"

    return-object p0

    .line 474
    :pswitch_77
    const-string p0, "handleFailedActivityStart"

    return-object p0

    .line 470
    :pswitch_7a
    const-string p0, "isIconThemeEnabled"

    return-object p0

    .line 466
    :pswitch_7d
    const-string p0, "setSecureVaultLockTimeout"

    return-object p0

    .line 462
    :pswitch_80
    const-string p0, "setSecureVaultLockOnScreenLock"

    return-object p0

    .line 458
    :pswitch_83
    const-string p0, "setLauncherActivitiesEnabledSettingInMainUser"

    return-object p0

    .line 454
    :pswitch_86
    const-string p0, "hasLauncherActivityEnabledInMainUser"

    return-object p0

    .line 450
    :pswitch_89
    const-string p0, "setUsbFunctionsAuthenticated"

    return-object p0

    .line 446
    :pswitch_8c
    const-string p0, "isSecureVaultFileTransferSupported"

    return-object p0

    .line 442
    :pswitch_8f
    const-string p0, "isLastResumedActivityOfVaultProfile"

    return-object p0

    .line 438
    :pswitch_92
    const-string p0, "hideSecureVaultApp"

    return-object p0

    .line 434
    :pswitch_95
    const-string p0, "startActivityAsVaultProfile"

    return-object p0

    .line 430
    :pswitch_98
    const-string p0, "uninstallAppInVaultProfile"

    return-object p0

    .line 426
    :pswitch_9b
    const-string p0, "installExistingPackageToVaultProfile"

    return-object p0

    .line 422
    :pswitch_9e
    const-string p0, "isVaultProfileContext"

    return-object p0

    .line 418
    :pswitch_a1
    const-string p0, "isFullUserContext"

    return-object p0

    .line 414
    :pswitch_a4
    const-string p0, "removeVaultProfileUser"

    return-object p0

    .line 410
    :pswitch_a7
    const-string p0, "setupVaultProfileUser"

    return-object p0

    .line 406
    :pswitch_aa
    const-string p0, "hasVaultProfile"

    return-object p0

    .line 402
    :pswitch_ad
    const-string p0, "getVaultProfileActivityInfos"

    return-object p0

    .line 398
    :pswitch_b0
    const-string p0, "getVaultProfileApps"

    return-object p0

    .line 394
    :pswitch_b3
    const-string p0, "getMainUserApps"

    return-object p0

    .line 390
    :pswitch_b6
    const-string p0, "getAvailableAppsToVaultProfile"

    return-object p0

    .line 386
    :pswitch_b9
    const-string p0, "sendIntentAsVaultProfile"

    return-object p0

    .line 382
    :pswitch_bc
    const-string p0, "sendIntentAsParentUser"

    return-object p0

    .line 378
    :pswitch_bf
    const-string p0, "getVaultProfileUid"

    return-object p0

    .line 374
    :pswitch_c2
    const-string p0, "buildSecureVaultAppNotification"

    return-object p0

    .line 370
    :pswitch_c5
    const-string p0, "setSecureVaultAppNotificationState"

    return-object p0

    .line 366
    :pswitch_c8
    const-string p0, "isDeviceSecure"

    return-object p0

    .line 362
    :pswitch_cb
    const-string p0, "isDeviceEncryptionEnabled"

    return-object p0

    .line 358
    :pswitch_ce
    const-string p0, "isLockScreenSecuredByPin"

    return-object p0

    .line 354
    :pswitch_d1
    const-string p0, "getSecureVaultName"

    return-object p0

    .line 350
    :pswitch_d4
    const-string p0, "getSecureVaultNameId"

    return-object p0

    .line 346
    :pswitch_d7
    const-string p0, "getSecureVaultIconId"

    return-object p0

    .line 342
    :pswitch_da
    const-string p0, "changeSecureVaultIconAndLabelStr"

    return-object p0

    .line 338
    :pswitch_dd
    const-string p0, "changeSecureVaultIconAndLabel"

    return-object p0

    .line 334
    :pswitch_e0
    const-string p0, "isVaultProfileUnlocked"

    return-object p0

    .line 330
    :pswitch_e3
    const-string p0, "getMotoSecurityVersion"

    return-object p0

    :pswitch_data_e6
    .packed-switch 0x1
        :pswitch_e3
        :pswitch_e0
        :pswitch_dd
        :pswitch_da
        :pswitch_d7
        :pswitch_d4
        :pswitch_d1
        :pswitch_ce
        :pswitch_cb
        :pswitch_c8
        :pswitch_c5
        :pswitch_c2
        :pswitch_bf
        :pswitch_bc
        :pswitch_b9
        :pswitch_b6
        :pswitch_b3
        :pswitch_b0
        :pswitch_ad
        :pswitch_aa
        :pswitch_a7
        :pswitch_a4
        :pswitch_a1
        :pswitch_9e
        :pswitch_9b
        :pswitch_98
        :pswitch_95
        :pswitch_92
        :pswitch_8f
        :pswitch_8c
        :pswitch_89
        :pswitch_86
        :pswitch_83
        :pswitch_80
        :pswitch_7d
        :pswitch_7a
        :pswitch_77
        :pswitch_74
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 1

    .line 0
    const/16 p0, 0x4a

    return p0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 2

    .line 637
    invoke-static {p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 642
    const-string v0, "com.motorola.internal.security.IMotoSecurityManagerService"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 643
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 646
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    packed-switch p1, :pswitch_data_4cc

    .line 1313
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 1304
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1305
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1306
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getPolicyString(I)Ljava/lang/String;

    move-result-object p0

    .line 1307
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1308
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_4ca

    .line 1293
    :pswitch_31
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1295
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 1296
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1297
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setPolicyString(ILjava/lang/String;)V

    .line 1298
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 1283
    :pswitch_44
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1284
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1285
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isSecureLockEnforcedForUid(I)Z

    move-result p0

    .line 1286
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1287
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1273
    :pswitch_57
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1274
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1275
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getPolicyInt(I)I

    move-result p0

    .line 1276
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1277
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_4ca

    .line 1262
    :pswitch_6a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1264
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 1265
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1266
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setPolicyInt(II)V

    .line 1267
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 1254
    :pswitch_7d
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->clearResetPasswordToken()Z

    move-result p0

    .line 1255
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1256
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1247
    :pswitch_89
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->resetPasswordWithToken()Z

    move-result p0

    .line 1248
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1249
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1240
    :pswitch_95
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isResetPasswordTokenActive()Z

    move-result p0

    .line 1241
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1242
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1231
    :pswitch_a1
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    .line 1232
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1233
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setResetPasswordToken([B)Z

    move-result p0

    .line 1234
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1235
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1220
    :pswitch_b4
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1222
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p4

    .line 1223
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1224
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->addAppToFolder(Ljava/lang/String;Z)V

    .line 1225
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 1210
    :pswitch_c7
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1211
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1212
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->canAppBeInstalled(Ljava/lang/String;)Z

    move-result p0

    .line 1213
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1214
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1203
    :pswitch_da
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->forceUnlockDevice()V

    .line 1204
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 1196
    :pswitch_e2
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getUidsAllowedOnSecureLock()[I

    move-result-object p0

    .line 1197
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1198
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeIntArray([I)V

    goto/16 :goto_4ca

    .line 1186
    :pswitch_ee
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1188
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p4

    .line 1189
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1190
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setUidAllowedInSecureLock(IZ)V

    .line 1191
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 1176
    :pswitch_101
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1177
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1178
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->shouldExcludeVaultProfile(I)Z

    move-result p0

    .line 1179
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1180
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1160
    :pswitch_114
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1162
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 1164
    sget-object v0, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 1166
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1167
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1168
    invoke-interface {p0, p1, p4, v0, v2}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setCustomIcon(ILjava/lang/String;Landroid/net/Uri;Z)Z

    move-result p0

    .line 1169
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1170
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1151
    :pswitch_137
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p1

    .line 1152
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1153
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->uninstallAppsFromPrimaryProfile(Ljava/util/List;)V

    .line 1154
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 1144
    :pswitch_146
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->invalidateSecureVaultBiometricAuthentication()V

    .line 1145
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 1135
    :pswitch_14e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1136
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1137
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getUserIconBadgeResId(I)I

    move-result p0

    .line 1138
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1139
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_4ca

    .line 1127
    :pswitch_161
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getUidsBlockedOnUnsecureNetworks()[I

    move-result-object p0

    .line 1128
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1129
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeIntArray([I)V

    goto/16 :goto_4ca

    .line 1117
    :pswitch_16d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1119
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p4

    .line 1120
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1121
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setUidBlockedOnUnsecureNetworks(IZ)V

    .line 1122
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 1109
    :pswitch_180
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isMigratingGoogleAccount()Z

    move-result p0

    .line 1110
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1111
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1101
    :pswitch_18c
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1102
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1103
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->migrateGoogleAccount(Ljava/lang/String;)V

    .line 1104
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 1093
    :pswitch_19b
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getGoogleAccounts()[Landroid/accounts/Account;

    move-result-object p0

    .line 1094
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1095
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    goto/16 :goto_4ca

    .line 1083
    :pswitch_1a7
    sget-object p1, Landroid/content/ComponentName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ComponentName;

    .line 1085
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 1086
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1087
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setupVaultProfileUserWithAccount(Landroid/content/ComponentName;Ljava/lang/String;)V

    .line 1088
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 1075
    :pswitch_1be
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getFeaturesValue()Landroid/os/Bundle;

    move-result-object p0

    .line 1076
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1077
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_4ca

    .line 1058
    :pswitch_1ca
    sget-object p1, Landroid/content/pm/ResolveInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    .line 1060
    sget-object p1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Landroid/content/Intent;

    .line 1062
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    .line 1064
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 1066
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 1067
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v2, p0

    .line 1068
    invoke-interface/range {v2 .. v8}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->processShareIntentQueryList(Ljava/util/List;Landroid/content/Intent;JII)Ljava/util/List;

    move-result-object p0

    .line 1069
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1070
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    goto/16 :goto_4ca

    .line 1050
    :pswitch_1f5
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isSecureVaultFaceEnabled()Z

    move-result p0

    .line 1051
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1052
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1043
    :pswitch_201
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isSecureVaultFingerprintEnabled()Z

    move-result p0

    .line 1044
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1045
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1032
    :pswitch_20d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1034
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 1035
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1036
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isFeatureUnavailableForVaultApp(Ljava/lang/String;I)Z

    move-result p0

    .line 1037
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1038
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1024
    :pswitch_224
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getSecureVaultLockTimeout()J

    move-result-wide p0

    .line 1025
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1026
    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_4ca

    .line 1015
    :pswitch_230
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1016
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1017
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getPolicyBoolean(I)Z

    move-result p0

    .line 1018
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1019
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 1004
    :pswitch_243
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1006
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p4

    .line 1007
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1008
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setPolicy(IZ)V

    .line 1009
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 996
    :pswitch_256
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getCheckinValues()Landroid/os/Bundle;

    move-result-object p0

    .line 997
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 998
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_4ca

    .line 988
    :pswitch_262
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 989
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 990
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->registerEventToCheckinAnalytics(I)V

    .line 991
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 980
    :pswitch_271
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isSecureVaultUsbFileTransferEnabled()Z

    move-result p0

    .line 981
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 982
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 972
    :pswitch_27d
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 973
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 974
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setSecureVaultUsbFileTransferEnabled(Z)V

    .line 975
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 962
    :pswitch_28c
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 963
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 964
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 965
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 966
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_4ca

    .line 953
    :pswitch_29f
    sget-object p1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 954
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 955
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->handleFailedActivityStart(Landroid/content/Intent;)V

    .line 956
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 945
    :pswitch_2b2
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isIconThemeEnabled()Z

    move-result p0

    .line 946
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 947
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 937
    :pswitch_2be
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 938
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 939
    invoke-interface {p0, v2, v3}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setSecureVaultLockTimeout(J)V

    .line 940
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 928
    :pswitch_2cd
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 929
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 930
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setSecureVaultLockOnScreenLock(Z)V

    .line 931
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 919
    :pswitch_2dc
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 920
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 921
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setLauncherActivitiesEnabledSettingInMainUser(Z)V

    .line 922
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 911
    :pswitch_2eb
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->hasLauncherActivityEnabledInMainUser()Z

    move-result p0

    .line 912
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 913
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 901
    :pswitch_2f7
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 903
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 904
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 905
    invoke-interface {p0, v2, v3, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setUsbFunctionsAuthenticated(JZ)V

    .line 906
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 893
    :pswitch_30a
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isSecureVaultFileTransferSupported()Z

    move-result p0

    .line 894
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 895
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 886
    :pswitch_316
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isLastResumedActivityOfVaultProfile()Z

    move-result p0

    .line 887
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 888
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 877
    :pswitch_322
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 878
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 879
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->hideSecureVaultApp(Z)Z

    move-result p0

    .line 880
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 881
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 868
    :pswitch_335
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 869
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 870
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->startActivityAsVaultProfile(Ljava/lang/String;)V

    .line 871
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 859
    :pswitch_344
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 860
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 861
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->uninstallAppInVaultProfile(Ljava/lang/String;)V

    .line 862
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 850
    :pswitch_353
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 851
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 852
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->installExistingPackageToVaultProfile(Ljava/lang/String;)V

    .line 853
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 842
    :pswitch_362
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isVaultProfileContext()Z

    move-result p0

    .line 843
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 844
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 835
    :pswitch_36e
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isFullUserContext()Z

    move-result p0

    .line 836
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 837
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 829
    :pswitch_37a
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->removeVaultProfileUser()V

    .line 830
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 821
    :pswitch_382
    sget-object p1, Landroid/content/ComponentName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ComponentName;

    .line 822
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 823
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setupVaultProfileUser(Landroid/content/ComponentName;)V

    .line 824
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 813
    :pswitch_395
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->hasVaultProfile()Z

    move-result p0

    .line 814
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 815
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 806
    :pswitch_3a1
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getVaultProfileActivityInfos()Ljava/util/List;

    move-result-object p0

    .line 807
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 808
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    goto/16 :goto_4ca

    .line 799
    :pswitch_3ad
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getVaultProfileApps()Ljava/util/List;

    move-result-object p0

    .line 800
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 801
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    goto/16 :goto_4ca

    .line 792
    :pswitch_3b9
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getMainUserApps()Ljava/util/List;

    move-result-object p0

    .line 793
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 794
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    goto/16 :goto_4ca

    .line 785
    :pswitch_3c5
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getAvailableAppsToVaultProfile()Ljava/util/List;

    move-result-object p0

    .line 786
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 787
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    goto/16 :goto_4ca

    .line 777
    :pswitch_3d1
    sget-object p1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 778
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 779
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->sendIntentAsVaultProfile(Landroid/content/Intent;)V

    .line 780
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 768
    :pswitch_3e4
    sget-object p1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 769
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 770
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->sendIntentAsParentUser(Landroid/content/Intent;)V

    .line 771
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_4ca

    .line 760
    :pswitch_3f7
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getVaultProfileUid()I

    move-result p0

    .line 761
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 762
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_4ca

    .line 751
    :pswitch_403
    sget-object p1, Landroid/app/Notification;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Notification;

    .line 752
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 753
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->buildSecureVaultAppNotification(Landroid/app/Notification;)Landroid/app/Notification;

    move-result-object p0

    .line 754
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 755
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_4ca

    .line 741
    :pswitch_41a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 742
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 743
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setSecureVaultAppNotificationState(I)Z

    move-result p0

    .line 744
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 745
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 731
    :pswitch_42d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 732
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 733
    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isDeviceSecure(I)Z

    move-result p0

    .line 734
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 735
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 723
    :pswitch_440
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isDeviceEncryptionEnabled()Z

    move-result p0

    .line 724
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 725
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 716
    :pswitch_44c
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isLockScreenSecuredByPin()Z

    move-result p0

    .line 717
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 718
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_4ca

    .line 709
    :pswitch_458
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getSecureVaultName()Ljava/lang/String;

    move-result-object p0

    .line 710
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 711
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_4ca

    .line 702
    :pswitch_463
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getSecureVaultNameId()I

    move-result p0

    .line 703
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 704
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_4ca

    .line 695
    :pswitch_46e
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getSecureVaultIconId()I

    move-result p0

    .line 696
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 697
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_4ca

    .line 682
    :pswitch_479
    sget-object p1, Landroid/content/ComponentName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ComponentName;

    .line 684
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 686
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 687
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 688
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->changeSecureVaultIconAndLabelStr(Landroid/content/ComponentName;ILjava/lang/String;)Z

    move-result p0

    .line 689
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 690
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto :goto_4ca

    .line 668
    :pswitch_497
    sget-object p1, Landroid/content/ComponentName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ComponentName;

    .line 670
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 672
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 673
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 674
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->changeSecureVaultIconAndLabel(Landroid/content/ComponentName;II)Z

    move-result p0

    .line 675
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 676
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto :goto_4ca

    .line 660
    :pswitch_4b5
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isVaultProfileUnlocked()Z

    move-result p0

    .line 661
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 662
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto :goto_4ca

    .line 653
    :pswitch_4c0
    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getMotoSecurityVersion()Ljava/lang/String;

    move-result-object p0

    .line 654
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 655
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :goto_4ca
    return v1

    nop

    :pswitch_data_4cc
    .packed-switch 0x1
        :pswitch_4c0
        :pswitch_4b5
        :pswitch_497
        :pswitch_479
        :pswitch_46e
        :pswitch_463
        :pswitch_458
        :pswitch_44c
        :pswitch_440
        :pswitch_42d
        :pswitch_41a
        :pswitch_403
        :pswitch_3f7
        :pswitch_3e4
        :pswitch_3d1
        :pswitch_3c5
        :pswitch_3b9
        :pswitch_3ad
        :pswitch_3a1
        :pswitch_395
        :pswitch_382
        :pswitch_37a
        :pswitch_36e
        :pswitch_362
        :pswitch_353
        :pswitch_344
        :pswitch_335
        :pswitch_322
        :pswitch_316
        :pswitch_30a
        :pswitch_2f7
        :pswitch_2eb
        :pswitch_2dc
        :pswitch_2cd
        :pswitch_2be
        :pswitch_2b2
        :pswitch_29f
        :pswitch_28c
        :pswitch_27d
        :pswitch_271
        :pswitch_262
        :pswitch_256
        :pswitch_243
        :pswitch_230
        :pswitch_224
        :pswitch_20d
        :pswitch_201
        :pswitch_1f5
        :pswitch_1ca
        :pswitch_1be
        :pswitch_1a7
        :pswitch_19b
        :pswitch_18c
        :pswitch_180
        :pswitch_16d
        :pswitch_161
        :pswitch_14e
        :pswitch_146
        :pswitch_137
        :pswitch_114
        :pswitch_101
        :pswitch_ee
        :pswitch_e2
        :pswitch_da
        :pswitch_c7
        :pswitch_b4
        :pswitch_a1
        :pswitch_95
        :pswitch_89
        :pswitch_7d
        :pswitch_6a
        :pswitch_57
        :pswitch_44
        :pswitch_31
        :pswitch_1e
    .end packed-switch
.end method
