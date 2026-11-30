.class public abstract Lcom/mediatek/common/geofence/IMtkGeofenceCallback$Stub;
.super Landroid/os/Binder;
.source "IMtkGeofenceCallback.java"

# interfaces
.implements Lcom/mediatek/common/geofence/IMtkGeofenceCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/common/geofence/IMtkGeofenceCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/common/geofence/IMtkGeofenceCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_onGeofenceAdd:I = 0x2

.field static final blacklist TRANSACTION_onGeofencePause:I = 0x4

.field static final blacklist TRANSACTION_onGeofenceRemove:I = 0x3

.field static final blacklist TRANSACTION_onGeofenceResume:I = 0x5

.field static final blacklist TRANSACTION_onGeofenceTransition:I = 0x1


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 37
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 38
    const-string v0, "com.mediatek.common.geofence.IMtkGeofenceCallback"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/common/geofence/IMtkGeofenceCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 39
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/common/geofence/IMtkGeofenceCallback;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 46
    if-nez p0, :cond_4

    .line 47
    const/4 v0, 0x0

    return-object v0

    .line 49
    :cond_4
    const-string v0, "com.mediatek.common.geofence.IMtkGeofenceCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 50
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/common/geofence/IMtkGeofenceCallback;

    if-eqz v1, :cond_14

    .line 51
    move-object v1, v0

    check-cast v1, Lcom/mediatek/common/geofence/IMtkGeofenceCallback;

    return-object v1

    .line 53
    :cond_14
    new-instance v1, Lcom/mediatek/common/geofence/IMtkGeofenceCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/common/geofence/IMtkGeofenceCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 57
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 22
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 61
    move-object/from16 v6, p0

    move/from16 v7, p1

    move-object/from16 v8, p2

    const-string v9, "com.mediatek.common.geofence.IMtkGeofenceCallback"

    .line 62
    .local v9, "descriptor":Ljava/lang/String;
    const/4 v10, 0x1

    if-lt v7, v10, :cond_13

    const v0, 0xffffff

    if-gt v7, v0, :cond_13

    .line 63
    invoke-virtual {v8, v9}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 65
    :cond_13
    const v0, 0x5f4e5446

    if-ne v7, v0, :cond_1e

    .line 66
    move-object/from16 v11, p3

    invoke-virtual {v11, v9}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 67
    return v10

    .line 69
    :cond_1e
    move-object/from16 v11, p3

    packed-switch v7, :pswitch_data_88

    .line 127
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 118
    :pswitch_28
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 120
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 121
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 122
    invoke-virtual {v6, v0, v1}, Lcom/mediatek/common/geofence/IMtkGeofenceCallback$Stub;->onGeofenceResume(II)V

    .line 123
    goto :goto_86

    .line 108
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_37
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 110
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 111
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 112
    invoke-virtual {v6, v0, v1}, Lcom/mediatek/common/geofence/IMtkGeofenceCallback$Stub;->onGeofencePause(II)V

    .line 113
    goto :goto_86

    .line 98
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_46
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 100
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 101
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 102
    invoke-virtual {v6, v0, v1}, Lcom/mediatek/common/geofence/IMtkGeofenceCallback$Stub;->onGeofenceRemove(II)V

    .line 103
    goto :goto_86

    .line 88
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_55
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 90
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 91
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 92
    invoke-virtual {v6, v0, v1}, Lcom/mediatek/common/geofence/IMtkGeofenceCallback$Stub;->onGeofenceAdd(II)V

    .line 93
    goto :goto_86

    .line 74
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_64
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v12

    .line 76
    .local v12, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v13

    .line 78
    .local v13, "_arg1":I
    sget-object v0, Landroid/location/Location;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/location/Location;

    .line 80
    .local v14, "_arg2":Landroid/location/Location;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v15

    .line 81
    .local v15, "_arg3":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 82
    move-object/from16 v0, p0

    move v1, v12

    move v2, v13

    move-object v3, v14

    move-wide v4, v15

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/common/geofence/IMtkGeofenceCallback$Stub;->onGeofenceTransition(IILandroid/location/Location;J)V

    .line 83
    nop

    .line 130
    .end local v12    # "_arg0":I
    .end local v13    # "_arg1":I
    .end local v14    # "_arg2":Landroid/location/Location;
    .end local v15    # "_arg3":J
    :goto_86
    return v10

    nop

    :pswitch_data_88
    .packed-switch 0x1
        :pswitch_64
        :pswitch_55
        :pswitch_46
        :pswitch_37
        :pswitch_28
    .end packed-switch
.end method
