.class public abstract Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub;
.super Landroid/os/Binder;
.source "IMotoPayJoyDynamicManager.java"

# interfaces
.implements Lcom/payjoy/service/IMotoPayJoyDynamicManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/payjoy/service/IMotoPayJoyDynamicManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_enableAccess:I = 0x2

.field static final blacklist TRANSACTION_isAccessSupported:I = 0x1


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 30
    const-string v0, "com.payjoy.service.IMotoPayJoyDynamicManager"

    invoke-virtual {p0, p0, v0}, Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 31
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/payjoy/service/IMotoPayJoyDynamicManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 38
    if-nez p0, :cond_4

    .line 39
    const/4 v0, 0x0

    return-object v0

    .line 41
    :cond_4
    const-string v0, "com.payjoy.service.IMotoPayJoyDynamicManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 42
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/payjoy/service/IMotoPayJoyDynamicManager;

    if-eqz v1, :cond_14

    .line 43
    move-object v1, v0

    check-cast v1, Lcom/payjoy/service/IMotoPayJoyDynamicManager;

    return-object v1

    .line 45
    :cond_14
    new-instance v1, Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 54
    packed-switch p0, :pswitch_data_c

    .line 66
    const/4 v0, 0x0

    return-object v0

    .line 62
    :pswitch_5
    const-string v0, "enableAccess"

    return-object v0

    .line 58
    :pswitch_8
    const-string v0, "isAccessSupported"

    return-object v0

    nop

    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 49
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 159
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 73
    invoke-static {p1}, Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 77
    const-string v0, "com.payjoy.service.IMotoPayJoyDynamicManager"

    .line 78
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 79
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 81
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 82
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 83
    return v1

    .line 85
    :cond_16
    packed-switch p1, :pswitch_data_32

    .line 102
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 96
    :pswitch_1e
    invoke-virtual {p0}, Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub;->enableAccess()V

    .line 97
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 98
    goto :goto_30

    .line 89
    :pswitch_25
    invoke-virtual {p0}, Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub;->isAccessSupported()Z

    move-result v2

    .line 90
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 91
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 92
    nop

    .line 105
    .end local v2    # "_result":Z
    :goto_30
    return v1

    nop

    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_25
        :pswitch_1e
    .end packed-switch
.end method
