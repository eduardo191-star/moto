.class Landroid/bluetooth/le/ScanFilter$1;
.super Ljava/lang/Object;
.source "ScanFilter.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/le/ScanFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/bluetooth/le/ScanFilter;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 215
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/bluetooth/le/ScanFilter;
    .registers 11
    .param p1, "in"    # Landroid/os/Parcel;

    .line 224
    new-instance v0, Landroid/bluetooth/le/ScanFilter$Builder;

    invoke-direct {v0}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    .line 225
    .local v0, "builder":Landroid/bluetooth/le/ScanFilter$Builder;
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_13

    .line 226
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/ScanFilter$Builder;->setDeviceName(Ljava/lang/String;)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 228
    :cond_13
    const/4 v1, 0x0

    .line 230
    .local v1, "address":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-ne v3, v2, :cond_1e

    .line 231
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 233
    :cond_1e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-ne v3, v2, :cond_48

    .line 234
    const-class v3, Landroid/os/ParcelUuid;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelUuid;

    .line 235
    .local v3, "uuid":Landroid/os/ParcelUuid;
    invoke-virtual {v0, v3}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceUuid(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 236
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-ne v4, v2, :cond_48

    .line 237
    const-class v4, Landroid/os/ParcelUuid;

    .line 238
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/os/ParcelUuid;

    .line 239
    .local v4, "uuidMask":Landroid/os/ParcelUuid;
    invoke-virtual {v0, v3, v4}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceUuid(Landroid/os/ParcelUuid;Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 242
    .end local v3    # "uuid":Landroid/os/ParcelUuid;
    .end local v4    # "uuidMask":Landroid/os/ParcelUuid;
    :cond_48
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-ne v3, v2, :cond_72

    .line 243
    const-class v3, Landroid/os/ParcelUuid;

    .line 244
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelUuid;

    .line 245
    .local v3, "solicitationUuid":Landroid/os/ParcelUuid;
    invoke-virtual {v0, v3}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceSolicitationUuid(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 246
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-ne v4, v2, :cond_72

    .line 247
    const-class v4, Landroid/os/ParcelUuid;

    .line 248
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/os/ParcelUuid;

    .line 249
    .local v4, "solicitationUuidMask":Landroid/os/ParcelUuid;
    invoke-virtual {v0, v3, v4}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceSolicitationUuid(Landroid/os/ParcelUuid;Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 253
    .end local v3    # "solicitationUuid":Landroid/os/ParcelUuid;
    .end local v4    # "solicitationUuidMask":Landroid/os/ParcelUuid;
    :cond_72
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-ne v3, v2, :cond_a9

    .line 254
    const-class v3, Landroid/os/ParcelUuid;

    .line 255
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelUuid;

    .line 256
    .local v3, "serviceDataUuid":Landroid/os/ParcelUuid;
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-ne v4, v2, :cond_a9

    .line 257
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 258
    .local v4, "serviceDataLength":I
    new-array v5, v4, [B

    .line 259
    .local v5, "serviceData":[B
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->readByteArray([B)V

    .line 260
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    if-nez v6, :cond_9d

    .line 261
    invoke-virtual {v0, v3, v5}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceData(Landroid/os/ParcelUuid;[B)Landroid/bluetooth/le/ScanFilter$Builder;

    goto :goto_a9

    .line 263
    :cond_9d
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 264
    .local v6, "serviceDataMaskLength":I
    new-array v7, v6, [B

    .line 265
    .local v7, "serviceDataMask":[B
    invoke-virtual {p1, v7}, Landroid/os/Parcel;->readByteArray([B)V

    .line 266
    invoke-virtual {v0, v3, v5, v7}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceData(Landroid/os/ParcelUuid;[B[B)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 272
    .end local v3    # "serviceDataUuid":Landroid/os/ParcelUuid;
    .end local v4    # "serviceDataLength":I
    .end local v5    # "serviceData":[B
    .end local v6    # "serviceDataMaskLength":I
    .end local v7    # "serviceDataMask":[B
    :cond_a9
    :goto_a9
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 273
    .local v3, "manufacturerId":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-ne v4, v2, :cond_d2

    .line 274
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 275
    .local v4, "manufacturerDataLength":I
    new-array v5, v4, [B

    .line 276
    .local v5, "manufacturerData":[B
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->readByteArray([B)V

    .line 277
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    if-nez v6, :cond_c6

    .line 278
    invoke-virtual {v0, v3, v5}, Landroid/bluetooth/le/ScanFilter$Builder;->setManufacturerData(I[B)Landroid/bluetooth/le/ScanFilter$Builder;

    goto :goto_d2

    .line 280
    :cond_c6
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 281
    .local v6, "manufacturerDataMaskLength":I
    new-array v7, v6, [B

    .line 282
    .local v7, "manufacturerDataMask":[B
    invoke-virtual {p1, v7}, Landroid/os/Parcel;->readByteArray([B)V

    .line 283
    invoke-virtual {v0, v3, v5, v7}, Landroid/bluetooth/le/ScanFilter$Builder;->setManufacturerData(I[B[B)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 289
    .end local v4    # "manufacturerDataLength":I
    .end local v5    # "manufacturerData":[B
    .end local v6    # "manufacturerDataMaskLength":I
    .end local v7    # "manufacturerDataMask":[B
    :cond_d2
    :goto_d2
    if-eqz v1, :cond_ec

    .line 290
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 291
    .local v4, "addressType":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-ne v5, v2, :cond_e9

    .line 292
    const/16 v5, 0x10

    new-array v5, v5, [B

    .line 293
    .local v5, "irk":[B
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->readByteArray([B)V

    .line 294
    invoke-virtual {v0, v1, v4, v5}, Landroid/bluetooth/le/ScanFilter$Builder;->setDeviceAddress(Ljava/lang/String;I[B)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 295
    .end local v5    # "irk":[B
    goto :goto_ec

    .line 296
    :cond_e9
    invoke-virtual {v0, v1, v4}, Landroid/bluetooth/le/ScanFilter$Builder;->setDeviceAddress(Ljava/lang/String;I)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 301
    .end local v4    # "addressType":I
    :cond_ec
    :goto_ec
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 302
    .local v4, "advertisingDataType":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-ne v5, v2, :cond_113

    .line 303
    const/4 v5, 0x0

    .line 304
    .local v5, "advertisingData":[B
    const/4 v6, 0x0

    .line 306
    .local v6, "advertisingDataMask":[B
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 307
    .local v7, "advertisingDataLength":I
    new-array v5, v7, [B

    .line 308
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->readByteArray([B)V

    .line 309
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v8

    if-ne v8, v2, :cond_110

    .line 310
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 311
    .local v8, "advertisingDataMaskLength":I
    new-array v6, v8, [B

    .line 312
    invoke-virtual {p1, v6}, Landroid/os/Parcel;->readByteArray([B)V

    .line 314
    .end local v8    # "advertisingDataMaskLength":I
    :cond_110
    invoke-virtual {v0, v4, v5, v6}, Landroid/bluetooth/le/ScanFilter$Builder;->setAdvertisingDataTypeWithData(I[B[B)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 318
    .end local v5    # "advertisingData":[B
    .end local v6    # "advertisingDataMask":[B
    .end local v7    # "advertisingDataLength":I
    :cond_113
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-ne v5, v2, :cond_124

    .line 319
    sget-object v2, Landroid/bluetooth/le/TransportBlockFilter;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 320
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/le/TransportBlockFilter;

    .line 319
    invoke-virtual {v0, v2}, Landroid/bluetooth/le/ScanFilter$Builder;->setTransportBlockFilter(Landroid/bluetooth/le/TransportBlockFilter;)Landroid/bluetooth/le/ScanFilter$Builder;

    .line 323
    :cond_124
    invoke-virtual {v0}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    move-result-object v2

    return-object v2
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 215
    invoke-virtual {p0, p1}, Landroid/bluetooth/le/ScanFilter$1;->createFromParcel(Landroid/os/Parcel;)Landroid/bluetooth/le/ScanFilter;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/bluetooth/le/ScanFilter;
    .registers 3
    .param p1, "size"    # I

    .line 219
    new-array v0, p1, [Landroid/bluetooth/le/ScanFilter;

    return-object v0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 215
    invoke-virtual {p0, p1}, Landroid/bluetooth/le/ScanFilter$1;->newArray(I)[Landroid/bluetooth/le/ScanFilter;

    move-result-object p1

    return-object p1
.end method
