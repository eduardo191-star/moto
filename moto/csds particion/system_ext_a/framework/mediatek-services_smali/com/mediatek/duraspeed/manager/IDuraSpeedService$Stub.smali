.class public abstract Lcom/mediatek/duraspeed/manager/IDuraSpeedService$Stub;
.super Landroid/os/Binder;
.source "IDuraSpeedService.java"

# interfaces
.implements Lcom/mediatek/duraspeed/manager/IDuraSpeedService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/manager/IDuraSpeedService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/duraspeed/manager/IDuraSpeedService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_getPlatformWhitelist:I = 0x1

.field static final TRANSACTION_getRestrictList:I = 0x3

.field static final TRANSACTION_setAppWhitelist:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 34
    const-string v0, "com.mediatek.duraspeed.manager.IDuraSpeedService"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/duraspeed/manager/IDuraSpeedService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 35
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/mediatek/duraspeed/manager/IDuraSpeedService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 42
    if-nez p0, :cond_4

    .line 43
    const/4 v0, 0x0

    return-object v0

    .line 45
    :cond_4
    const-string v0, "com.mediatek.duraspeed.manager.IDuraSpeedService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 46
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/duraspeed/manager/IDuraSpeedService;

    if-eqz v1, :cond_14

    .line 47
    move-object v1, v0

    check-cast v1, Lcom/mediatek/duraspeed/manager/IDuraSpeedService;

    return-object v1

    .line 49
    :cond_14
    new-instance v1, Lcom/mediatek/duraspeed/manager/IDuraSpeedService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/duraspeed/manager/IDuraSpeedService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 53
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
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

    .line 57
    const-string v0, "com.mediatek.duraspeed.manager.IDuraSpeedService"

    .line 58
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 59
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 61
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 62
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 63
    return v1

    .line 65
    :cond_16
    packed-switch p1, :pswitch_data_44

    .line 92
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 85
    :pswitch_1e
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/IDuraSpeedService$Stub;->getRestrictList()Ljava/util/List;

    move-result-object v2

    .line 86
    .local v2, "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 87
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 88
    goto :goto_42

    .line 77
    .end local v2    # "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :pswitch_29
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v2

    .line 78
    .local v2, "_arg0":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 79
    invoke-virtual {p0, v2}, Lcom/mediatek/duraspeed/manager/IDuraSpeedService$Stub;->setAppWhitelist(Ljava/util/List;)V

    .line 80
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 81
    goto :goto_42

    .line 69
    .end local v2    # "_arg0":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :pswitch_37
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/IDuraSpeedService$Stub;->getPlatformWhitelist()Ljava/util/List;

    move-result-object v2

    .line 70
    .local v2, "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 71
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 72
    nop

    .line 95
    .end local v2    # "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_42
    return v1

    nop

    :pswitch_data_44
    .packed-switch 0x1
        :pswitch_37
        :pswitch_29
        :pswitch_1e
    .end packed-switch
.end method
