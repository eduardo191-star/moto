.class public abstract Landroid/adservices/adid/IAdIdService$Stub;
.super Landroid/os/Binder;
.source "IAdIdService.java"

# interfaces
.implements Landroid/adservices/adid/IAdIdService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/adservices/adid/IAdIdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/adservices/adid/IAdIdService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_deleteAdId:I = 0x4

.field static final blacklist TRANSACTION_getAdId:I = 0x1

.field static final blacklist TRANSACTION_getAdIdSync:I = 0x2

.field static final blacklist TRANSACTION_recreateAdId:I = 0x3


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 49
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 50
    const-string v0, "android.adservices.adid.IAdIdService"

    invoke-virtual {p0, p0, v0}, Landroid/adservices/adid/IAdIdService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 51
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/adservices/adid/IAdIdService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 58
    if-nez p0, :cond_4

    .line 59
    const/4 v0, 0x0

    return-object v0

    .line 61
    :cond_4
    const-string v0, "android.adservices.adid.IAdIdService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 62
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/adservices/adid/IAdIdService;

    if-eqz v1, :cond_14

    .line 63
    move-object v1, v0

    check-cast v1, Landroid/adservices/adid/IAdIdService;

    return-object v1

    .line 65
    :cond_14
    new-instance v1, Landroid/adservices/adid/IAdIdService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/adservices/adid/IAdIdService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 74
    packed-switch p0, :pswitch_data_12

    .line 94
    const/4 v0, 0x0

    return-object v0

    .line 90
    :pswitch_5
    const-string v0, "deleteAdId"

    return-object v0

    .line 86
    :pswitch_8
    const-string v0, "recreateAdId"

    return-object v0

    .line 82
    :pswitch_b
    const-string v0, "getAdIdSync"

    return-object v0

    .line 78
    :pswitch_e
    const-string v0, "getAdId"

    return-object v0

    nop

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 69
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 246
    const/4 v0, 0x3

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 101
    invoke-static {p1}, Landroid/adservices/adid/IAdIdService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 10
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 105
    const-string v0, "android.adservices.adid.IAdIdService"

    .line 106
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 107
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 109
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 110
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 111
    return v1

    .line 113
    :cond_16
    packed-switch p1, :pswitch_data_5c

    .line 149
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 143
    :pswitch_1e
    invoke-virtual {p0}, Landroid/adservices/adid/IAdIdService$Stub;->deleteAdId()V

    .line 144
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 145
    goto :goto_5a

    .line 136
    :pswitch_25
    invoke-virtual {p0}, Landroid/adservices/adid/IAdIdService$Stub;->recreateAdId()Landroid/adservices/adid/RecreateAdIdResult;

    move-result-object v2

    .line 137
    .local v2, "_result":Landroid/adservices/adid/RecreateAdIdResult;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 138
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 139
    goto :goto_5a

    .line 129
    .end local v2    # "_result":Landroid/adservices/adid/RecreateAdIdResult;
    :pswitch_30
    invoke-virtual {p0}, Landroid/adservices/adid/IAdIdService$Stub;->getAdIdSync()Landroid/adservices/adid/GetAdIdResult;

    move-result-object v2

    .line 130
    .local v2, "_result":Landroid/adservices/adid/GetAdIdResult;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 131
    invoke-virtual {p3, v2, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 132
    goto :goto_5a

    .line 118
    .end local v2    # "_result":Landroid/adservices/adid/GetAdIdResult;
    :pswitch_3b
    sget-object v2, Landroid/adservices/adid/GetAdIdParam;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/adservices/adid/GetAdIdParam;

    .line 120
    .local v2, "_arg0":Landroid/adservices/adid/GetAdIdParam;
    sget-object v3, Landroid/adservices/common/CallerMetadata;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/adservices/common/CallerMetadata;

    .line 122
    .local v3, "_arg1":Landroid/adservices/common/CallerMetadata;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/adservices/adid/IGetAdIdCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/adservices/adid/IGetAdIdCallback;

    move-result-object v4

    .line 123
    .local v4, "_arg2":Landroid/adservices/adid/IGetAdIdCallback;
    invoke-virtual {p0, v2, v3, v4}, Landroid/adservices/adid/IAdIdService$Stub;->getAdId(Landroid/adservices/adid/GetAdIdParam;Landroid/adservices/common/CallerMetadata;Landroid/adservices/adid/IGetAdIdCallback;)V

    .line 124
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 125
    nop

    .line 152
    .end local v2    # "_arg0":Landroid/adservices/adid/GetAdIdParam;
    .end local v3    # "_arg1":Landroid/adservices/common/CallerMetadata;
    .end local v4    # "_arg2":Landroid/adservices/adid/IGetAdIdCallback;
    :goto_5a
    return v1

    nop

    :pswitch_data_5c
    .packed-switch 0x1
        :pswitch_3b
        :pswitch_30
        :pswitch_25
        :pswitch_1e
    .end packed-switch
.end method
