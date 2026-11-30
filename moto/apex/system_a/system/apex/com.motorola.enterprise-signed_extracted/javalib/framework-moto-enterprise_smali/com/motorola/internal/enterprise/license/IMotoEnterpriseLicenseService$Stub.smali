.class public abstract Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService$Stub;
.super Landroid/os/Binder;
.source "IMotoEnterpriseLicenseService.java"

# interfaces
.implements Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_checkLicense:I = 0x2

.field static final blacklist TRANSACTION_enforceLicense:I = 0x6

.field static final blacklist TRANSACTION_enroll:I = 0x1

.field static final blacklist TRANSACTION_isCallerLicensed:I = 0x3

.field static final blacklist TRANSACTION_onEnrollSucceeded:I = 0x5

.field static final blacklist TRANSACTION_storeLicense:I = 0x4


# direct methods
.method public constructor whitelist <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 42
    const-string v0, "com.motorola.internal.enterprise.license.IMotoEnterpriseLicenseService"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static whitelist asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 53
    :cond_4
    const-string v0, "com.motorola.internal.enterprise.license.IMotoEnterpriseLicenseService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 54
    instance-of v1, v0, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    if-eqz v1, :cond_13

    .line 55
    check-cast v0, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    return-object v0

    .line 57
    :cond_13
    new-instance v0, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_18

    const/4 p0, 0x0

    return-object p0

    .line 90
    :pswitch_5
    const-string p0, "enforceLicense"

    return-object p0

    .line 86
    :pswitch_8
    const-string p0, "onEnrollSucceeded"

    return-object p0

    .line 82
    :pswitch_b
    const-string p0, "storeLicense"

    return-object p0

    .line 78
    :pswitch_e
    const-string p0, "isCallerLicensed"

    return-object p0

    .line 74
    :pswitch_11
    const-string p0, "checkLicense"

    return-object p0

    .line 70
    :pswitch_14
    const-string p0, "enroll"

    return-object p0

    nop

    :pswitch_data_18
    .packed-switch 0x1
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
    const/4 p0, 0x5

    return p0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 2

    .line 101
    invoke-static {p1}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 106
    const-string v0, "com.motorola.internal.enterprise.license.IMotoEnterpriseLicenseService"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 107
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 110
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    packed-switch p1, :pswitch_data_74

    .line 171
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 163
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p1

    .line 164
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 165
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->enforceLicense(Ljava/util/List;)V

    .line 166
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_72

    .line 156
    :pswitch_2c
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->onEnrollSucceeded()V

    .line 157
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_72

    .line 148
    :pswitch_33
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 149
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 150
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->storeLicense(Ljava/lang/String;)V

    .line 151
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_72

    .line 136
    :pswitch_41
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 138
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 139
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 140
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->isCallerLicensed(ILjava/lang/String;)Z

    move-result p0

    .line 141
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 142
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto :goto_72

    .line 127
    :pswitch_57
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 128
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 129
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->checkLicense(Ljava/lang/String;)V

    .line 130
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_72

    .line 118
    :pswitch_65
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 119
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 120
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->enroll(Ljava/lang/String;)V

    .line 121
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :goto_72
    return v1

    nop

    :pswitch_data_74
    .packed-switch 0x1
        :pswitch_65
        :pswitch_57
        :pswitch_41
        :pswitch_33
        :pswitch_2c
        :pswitch_1e
    .end packed-switch
.end method
