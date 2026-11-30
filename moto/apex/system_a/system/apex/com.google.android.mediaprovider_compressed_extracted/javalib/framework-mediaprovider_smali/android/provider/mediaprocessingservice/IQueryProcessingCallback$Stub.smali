.class public abstract Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Stub;
.super Landroid/os/Binder;
.source "IQueryProcessingCallback.java"

# interfaces
.implements Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_onError:I = 0x2

.field static final blacklist TRANSACTION_onResult:I = 0x1


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 46
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 47
    const-string v0, "android.provider.mediaprocessingservice.IQueryProcessingCallback"

    invoke-virtual {p0, p0, v0}, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 48
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 55
    if-nez p0, :cond_4

    .line 56
    const/4 v0, 0x0

    return-object v0

    .line 58
    :cond_4
    const-string v0, "android.provider.mediaprocessingservice.IQueryProcessingCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 59
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;

    if-eqz v1, :cond_14

    .line 60
    move-object v1, v0

    check-cast v1, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;

    return-object v1

    .line 62
    :cond_14
    new-instance v1, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 71
    packed-switch p0, :pswitch_data_c

    .line 83
    const/4 v0, 0x0

    return-object v0

    .line 79
    :pswitch_5
    const-string v0, "onError"

    return-object v0

    .line 75
    :pswitch_8
    const-string v0, "onResult"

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

    .line 66
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 180
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 90
    invoke-static {p1}, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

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

    .line 94
    const-string v0, "android.provider.mediaprocessingservice.IQueryProcessingCallback"

    .line 95
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 96
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 98
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 99
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 100
    return v1

    .line 102
    :cond_16
    packed-switch p1, :pswitch_data_38

    .line 120
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 114
    :pswitch_1e
    sget-object v2, Landroid/provider/mediaprocessingservice/ErrorMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/provider/mediaprocessingservice/ErrorMessage;

    .line 115
    .local v2, "_arg0":Landroid/provider/mediaprocessingservice/ErrorMessage;
    invoke-virtual {p0, v2}, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Stub;->onError(Landroid/provider/mediaprocessingservice/ErrorMessage;)V

    .line 116
    goto :goto_36

    .line 107
    .end local v2    # "_arg0":Landroid/provider/mediaprocessingservice/ErrorMessage;
    :pswitch_2a
    sget-object v2, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;

    .line 108
    .local v2, "_arg0":Landroid/provider/mediaprocessingservice/QueryProcessingResponse;
    invoke-virtual {p0, v2}, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Stub;->onResult(Landroid/provider/mediaprocessingservice/QueryProcessingResponse;)V

    .line 109
    nop

    .line 123
    .end local v2    # "_arg0":Landroid/provider/mediaprocessingservice/QueryProcessingResponse;
    :goto_36
    return v1

    nop

    :pswitch_data_38
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method
