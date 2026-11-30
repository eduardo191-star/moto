.class public abstract Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;
.super Landroid/os/Binder;
.source "IMediaProcessingService.java"

# interfaces
.implements Landroid/provider/mediaprocessingservice/IMediaProcessingService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/mediaprocessingservice/IMediaProcessingService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_getEmbeddingVectorForSearchText:I = 0x4

.field static final blacklist TRANSACTION_getProcessingLimit:I = 0x2

.field static final blacklist TRANSACTION_getProcessingRequestedPerMediaType:I = 0x1

.field static final blacklist TRANSACTION_processMedia:I = 0x3


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 74
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 75
    const-string v0, "android.provider.mediaprocessingservice.IMediaProcessingService"

    invoke-virtual {p0, p0, v0}, Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 76
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/provider/mediaprocessingservice/IMediaProcessingService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 83
    if-nez p0, :cond_4

    .line 84
    const/4 v0, 0x0

    return-object v0

    .line 86
    :cond_4
    const-string v0, "android.provider.mediaprocessingservice.IMediaProcessingService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 87
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/provider/mediaprocessingservice/IMediaProcessingService;

    if-eqz v1, :cond_14

    .line 88
    move-object v1, v0

    check-cast v1, Landroid/provider/mediaprocessingservice/IMediaProcessingService;

    return-object v1

    .line 90
    :cond_14
    new-instance v1, Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 99
    packed-switch p0, :pswitch_data_12

    .line 119
    const/4 v0, 0x0

    return-object v0

    .line 115
    :pswitch_5
    const-string v0, "getEmbeddingVectorForSearchText"

    return-object v0

    .line 111
    :pswitch_8
    const-string v0, "processMedia"

    return-object v0

    .line 107
    :pswitch_b
    const-string v0, "getProcessingLimit"

    return-object v0

    .line 103
    :pswitch_e
    const-string v0, "getProcessingRequestedPerMediaType"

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

    .line 94
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 296
    const/4 v0, 0x3

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 126
    invoke-static {p1}, Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 9
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 130
    const-string v0, "android.provider.mediaprocessingservice.IMediaProcessingService"

    .line 131
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 132
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 134
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 135
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 136
    return v1

    .line 138
    :cond_16
    packed-switch p1, :pswitch_data_58

    .line 174
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 166
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 168
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;

    move-result-object v3

    .line 169
    .local v3, "_arg1":Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;
    invoke-virtual {p0, v2, v3}, Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;->getEmbeddingVectorForSearchText(Ljava/lang/String;Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;)V

    .line 170
    goto :goto_56

    .line 157
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;
    :pswitch_2e
    sget-object v2, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v2

    .line 159
    .local v2, "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/provider/mediaprocessingservice/MediaProcessingRequest;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/provider/mediaprocessingservice/IMediaProcessingCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;

    move-result-object v3

    .line 160
    .local v3, "_arg1":Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;
    invoke-virtual {p0, v2, v3}, Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;->processMedia(Ljava/util/List;Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;)V

    .line 161
    goto :goto_56

    .line 149
    .end local v2    # "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/provider/mediaprocessingservice/MediaProcessingRequest;>;"
    .end local v3    # "_arg1":Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;
    :pswitch_40
    invoke-virtual {p0}, Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;->getProcessingLimit()I

    move-result v2

    .line 150
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 151
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 152
    goto :goto_56

    .line 142
    .end local v2    # "_result":I
    :pswitch_4b
    invoke-virtual {p0}, Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;->getProcessingRequestedPerMediaType()Ljava/util/Map;

    move-result-object v2

    .line 143
    .local v2, "_result":Ljava/util/Map;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 144
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 145
    nop

    .line 177
    .end local v2    # "_result":Ljava/util/Map;
    :goto_56
    return v1

    nop

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_4b
        :pswitch_40
        :pswitch_2e
        :pswitch_1e
    .end packed-switch
.end method
