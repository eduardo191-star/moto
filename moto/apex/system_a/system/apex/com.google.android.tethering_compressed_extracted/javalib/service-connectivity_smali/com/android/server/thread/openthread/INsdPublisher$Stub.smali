.class public abstract Lcom/android/server/thread/openthread/INsdPublisher$Stub;
.super Landroid/os/Binder;
.source "INsdPublisher.java"

# interfaces
.implements Lcom/android/server/thread/openthread/INsdPublisher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/openthread/INsdPublisher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 159
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 160
    const-string v0, "com.android.server.thread.openthread.INsdPublisher"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 16

    .line 184
    const-string v0, "com.android.server.thread.openthread.INsdPublisher"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 185
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 188
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    packed-switch p1, :pswitch_data_d2

    .line 299
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 293
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 294
    invoke-interface {p0, p1}, Lcom/android/server/thread/openthread/INsdPublisher;->stopHostResolution(I)V

    goto/16 :goto_d0

    .line 282
    :pswitch_27
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 284
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p3

    invoke-static {p3}, Lcom/android/server/thread/openthread/INsdResolveHostCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/thread/openthread/INsdResolveHostCallback;

    move-result-object p3

    .line 286
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 287
    invoke-interface {p0, p1, p3, p2}, Lcom/android/server/thread/openthread/INsdPublisher;->resolveHost(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;I)V

    goto/16 :goto_d0

    .line 275
    :pswitch_3c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 276
    invoke-interface {p0, p1}, Lcom/android/server/thread/openthread/INsdPublisher;->stopServiceResolution(I)V

    goto/16 :goto_d0

    .line 262
    :pswitch_45
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 264
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p3

    .line 266
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p4

    invoke-static {p4}, Lcom/android/server/thread/openthread/INsdResolveServiceCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/thread/openthread/INsdResolveServiceCallback;

    move-result-object p4

    .line 268
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 269
    invoke-interface {p0, p1, p3, p4, p2}, Lcom/android/server/thread/openthread/INsdPublisher;->resolveService(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V

    goto/16 :goto_d0

    .line 255
    :pswitch_5e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 256
    invoke-interface {p0, p1}, Lcom/android/server/thread/openthread/INsdPublisher;->stopServiceDiscovery(I)V

    goto :goto_d0

    .line 244
    :pswitch_66
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 246
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p3

    invoke-static {p3}, Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;

    move-result-object p3

    .line 248
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 249
    invoke-interface {p0, p1, p3, p2}, Lcom/android/server/thread/openthread/INsdPublisher;->discoverService(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;I)V

    goto :goto_d0

    .line 238
    :pswitch_7a
    invoke-interface {p0}, Lcom/android/server/thread/openthread/INsdPublisher;->reset()V

    goto :goto_d0

    .line 230
    :pswitch_7e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/thread/openthread/INsdStatusReceiver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/thread/openthread/INsdStatusReceiver;

    move-result-object p1

    .line 232
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 233
    invoke-interface {p0, p1, p2}, Lcom/android/server/thread/openthread/INsdPublisher;->unregister(Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    goto :goto_d0

    .line 217
    :pswitch_8e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 219
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p3

    .line 221
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p4

    invoke-static {p4}, Lcom/android/server/thread/openthread/INsdStatusReceiver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/thread/openthread/INsdStatusReceiver;

    move-result-object p4

    .line 223
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 224
    invoke-interface {p0, p1, p3, p4, p2}, Lcom/android/server/thread/openthread/INsdPublisher;->registerHost(Ljava/lang/String;Ljava/util/List;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    goto :goto_d0

    .line 196
    :pswitch_a6
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 198
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 200
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 202
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v6

    .line 204
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 206
    sget-object p1, Lcom/android/server/thread/openthread/DnsTxtAttribute;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v8

    .line 208
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/thread/openthread/INsdStatusReceiver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/thread/openthread/INsdStatusReceiver;

    move-result-object v9

    .line 210
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v10

    move-object v2, p0

    .line 211
    invoke-interface/range {v2 .. v10}, Lcom/android/server/thread/openthread/INsdPublisher;->registerService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/util/List;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    :goto_d0
    return v1

    nop

    :pswitch_data_d2
    .packed-switch 0x1
        :pswitch_a6
        :pswitch_8e
        :pswitch_7e
        :pswitch_7a
        :pswitch_66
        :pswitch_5e
        :pswitch_45
        :pswitch_3c
        :pswitch_27
        :pswitch_1e
    .end packed-switch
.end method
