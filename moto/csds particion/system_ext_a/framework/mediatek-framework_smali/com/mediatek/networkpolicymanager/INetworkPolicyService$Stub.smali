.class public abstract Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub;
.super Landroid/os/Binder;
.source "INetworkPolicyService.java"

# interfaces
.implements Lcom/mediatek/networkpolicymanager/INetworkPolicyService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_addFastSwitchListener:I = 0x3

.field static final blacklist TRANSACTION_configBoosterInfo:I = 0x2

.field static final blacklist TRANSACTION_configFastSwitchInfo:I = 0x4

.field static final blacklist TRANSACTION_configFastSwitchInfoWithIntResult:I = 0x5

.field static final blacklist TRANSACTION_versionSupported:I = 0x1


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 116
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 117
    const-string v0, "com.mediatek.networkpolicymanager.INetworkPolicyService"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 118
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 125
    if-nez p0, :cond_4

    .line 126
    const/4 v0, 0x0

    return-object v0

    .line 128
    :cond_4
    const-string v0, "com.mediatek.networkpolicymanager.INetworkPolicyService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 129
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    if-eqz v1, :cond_14

    .line 130
    move-object v1, v0

    check-cast v1, Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    return-object v1

    .line 132
    :cond_14
    new-instance v1, Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 136
    return-object p0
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

    .line 140
    const-string v0, "com.mediatek.networkpolicymanager.INetworkPolicyService"

    .line 141
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 142
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 144
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 145
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 146
    return v1

    .line 148
    :cond_16
    packed-switch p1, :pswitch_data_84

    .line 200
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 191
    :pswitch_1e
    sget-object v2, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 192
    .local v2, "_arg0":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 193
    invoke-virtual {p0, v2}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v3

    .line 194
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 195
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 196
    goto :goto_82

    .line 183
    .end local v2    # "_arg0":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .end local v3    # "_result":I
    :pswitch_34
    sget-object v2, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 184
    .restart local v2    # "_arg0":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 185
    invoke-virtual {p0, v2}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 186
    goto :goto_82

    .line 173
    .end local v2    # "_arg0":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :pswitch_43
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;

    move-result-object v2

    .line 175
    .local v2, "_arg0":Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 176
    .local v3, "_arg1":Landroid/os/Bundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 177
    invoke-virtual {p0, v2, v3}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub;->addFastSwitchListener(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;Landroid/os/Bundle;)V

    .line 178
    goto :goto_82

    .line 163
    .end local v2    # "_arg0":Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    .end local v3    # "_arg1":Landroid/os/Bundle;
    :pswitch_5a
    sget-object v2, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    .line 164
    .local v2, "_arg0":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 165
    invoke-virtual {p0, v2}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v3

    .line 166
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 167
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 168
    goto :goto_82

    .line 153
    .end local v2    # "_arg0":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    .end local v3    # "_result":Z
    :pswitch_70
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 154
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 155
    invoke-virtual {p0, v2}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub;->versionSupported(Ljava/lang/String;)I

    move-result v3

    .line 156
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 157
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 158
    nop

    .line 203
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":I
    :goto_82
    return v1

    nop

    :pswitch_data_84
    .packed-switch 0x1
        :pswitch_70
        :pswitch_5a
        :pswitch_43
        :pswitch_34
        :pswitch_1e
    .end packed-switch
.end method
