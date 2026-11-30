.class public abstract Landroid/hardware/biometrics/AuthenticationStateListener$Stub;
.super Landroid/os/Binder;
.source "AuthenticationStateListener.java"

# interfaces
.implements Landroid/hardware/biometrics/AuthenticationStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/biometrics/AuthenticationStateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/biometrics/AuthenticationStateListener$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_onAuthenticationAcquired:I = 0x1

.field static final blacklist TRANSACTION_onAuthenticationError:I = 0x2

.field static final blacklist TRANSACTION_onAuthenticationFailed:I = 0x3

.field static final blacklist TRANSACTION_onAuthenticationHelp:I = 0x4

.field static final blacklist TRANSACTION_onAuthenticationStarted:I = 0x5

.field static final blacklist TRANSACTION_onAuthenticationStopped:I = 0x6

.field static final blacklist TRANSACTION_onAuthenticationSucceeded:I = 0x7


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 77
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 78
    const-string v0, "android.hardware.biometrics.AuthenticationStateListener"

    invoke-virtual {p0, p0, v0}, Landroid/hardware/biometrics/AuthenticationStateListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 79
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/hardware/biometrics/AuthenticationStateListener;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 86
    if-nez p0, :cond_4

    .line 87
    const/4 v0, 0x0

    return-object v0

    .line 89
    :cond_4
    const-string v0, "android.hardware.biometrics.AuthenticationStateListener"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 90
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/hardware/biometrics/AuthenticationStateListener;

    if-eqz v1, :cond_14

    .line 91
    move-object v1, v0

    check-cast v1, Landroid/hardware/biometrics/AuthenticationStateListener;

    return-object v1

    .line 93
    :cond_14
    new-instance v1, Landroid/hardware/biometrics/AuthenticationStateListener$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/hardware/biometrics/AuthenticationStateListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 102
    packed-switch p0, :pswitch_data_22

    .line 134
    const/4 v0, 0x0

    return-object v0

    .line 130
    :pswitch_5
    const-string/jumbo v0, "onAuthenticationSucceeded"

    return-object v0

    .line 126
    :pswitch_9
    const-string/jumbo v0, "onAuthenticationStopped"

    return-object v0

    .line 122
    :pswitch_d
    const-string/jumbo v0, "onAuthenticationStarted"

    return-object v0

    .line 118
    :pswitch_11
    const-string/jumbo v0, "onAuthenticationHelp"

    return-object v0

    .line 114
    :pswitch_15
    const-string/jumbo v0, "onAuthenticationFailed"

    return-object v0

    .line 110
    :pswitch_19
    const-string/jumbo v0, "onAuthenticationError"

    return-object v0

    .line 106
    :pswitch_1d
    const-string/jumbo v0, "onAuthenticationAcquired"

    return-object v0

    nop

    :pswitch_data_22
    .packed-switch 0x1
        :pswitch_1d
        :pswitch_19
        :pswitch_15
        :pswitch_11
        :pswitch_d
        :pswitch_9
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 97
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 356
    const/4 v0, 0x6

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 141
    invoke-static {p1}, Landroid/hardware/biometrics/AuthenticationStateListener$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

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

    .line 145
    const-string v0, "android.hardware.biometrics.AuthenticationStateListener"

    .line 146
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 147
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 149
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 150
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 151
    return v1

    .line 153
    :cond_16
    packed-switch p1, :pswitch_data_88

    .line 213
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 206
    :pswitch_1e
    sget-object v2, Landroid/hardware/biometrics/events/AuthenticationSucceededInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/biometrics/events/AuthenticationSucceededInfo;

    .line 207
    .local v2, "_arg0":Landroid/hardware/biometrics/events/AuthenticationSucceededInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 208
    invoke-virtual {p0, v2}, Landroid/hardware/biometrics/AuthenticationStateListener$Stub;->onAuthenticationSucceeded(Landroid/hardware/biometrics/events/AuthenticationSucceededInfo;)V

    .line 209
    goto :goto_87

    .line 198
    .end local v2    # "_arg0":Landroid/hardware/biometrics/events/AuthenticationSucceededInfo;
    :pswitch_2d
    sget-object v2, Landroid/hardware/biometrics/events/AuthenticationStoppedInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/biometrics/events/AuthenticationStoppedInfo;

    .line 199
    .local v2, "_arg0":Landroid/hardware/biometrics/events/AuthenticationStoppedInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 200
    invoke-virtual {p0, v2}, Landroid/hardware/biometrics/AuthenticationStateListener$Stub;->onAuthenticationStopped(Landroid/hardware/biometrics/events/AuthenticationStoppedInfo;)V

    .line 201
    goto :goto_87

    .line 190
    .end local v2    # "_arg0":Landroid/hardware/biometrics/events/AuthenticationStoppedInfo;
    :pswitch_3c
    sget-object v2, Landroid/hardware/biometrics/events/AuthenticationStartedInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/biometrics/events/AuthenticationStartedInfo;

    .line 191
    .local v2, "_arg0":Landroid/hardware/biometrics/events/AuthenticationStartedInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 192
    invoke-virtual {p0, v2}, Landroid/hardware/biometrics/AuthenticationStateListener$Stub;->onAuthenticationStarted(Landroid/hardware/biometrics/events/AuthenticationStartedInfo;)V

    .line 193
    goto :goto_87

    .line 182
    .end local v2    # "_arg0":Landroid/hardware/biometrics/events/AuthenticationStartedInfo;
    :pswitch_4b
    sget-object v2, Landroid/hardware/biometrics/events/AuthenticationHelpInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/biometrics/events/AuthenticationHelpInfo;

    .line 183
    .local v2, "_arg0":Landroid/hardware/biometrics/events/AuthenticationHelpInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 184
    invoke-virtual {p0, v2}, Landroid/hardware/biometrics/AuthenticationStateListener$Stub;->onAuthenticationHelp(Landroid/hardware/biometrics/events/AuthenticationHelpInfo;)V

    .line 185
    goto :goto_87

    .line 174
    .end local v2    # "_arg0":Landroid/hardware/biometrics/events/AuthenticationHelpInfo;
    :pswitch_5a
    sget-object v2, Landroid/hardware/biometrics/events/AuthenticationFailedInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/biometrics/events/AuthenticationFailedInfo;

    .line 175
    .local v2, "_arg0":Landroid/hardware/biometrics/events/AuthenticationFailedInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 176
    invoke-virtual {p0, v2}, Landroid/hardware/biometrics/AuthenticationStateListener$Stub;->onAuthenticationFailed(Landroid/hardware/biometrics/events/AuthenticationFailedInfo;)V

    .line 177
    goto :goto_87

    .line 166
    .end local v2    # "_arg0":Landroid/hardware/biometrics/events/AuthenticationFailedInfo;
    :pswitch_69
    sget-object v2, Landroid/hardware/biometrics/events/AuthenticationErrorInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/biometrics/events/AuthenticationErrorInfo;

    .line 167
    .local v2, "_arg0":Landroid/hardware/biometrics/events/AuthenticationErrorInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 168
    invoke-virtual {p0, v2}, Landroid/hardware/biometrics/AuthenticationStateListener$Stub;->onAuthenticationError(Landroid/hardware/biometrics/events/AuthenticationErrorInfo;)V

    .line 169
    goto :goto_87

    .line 158
    .end local v2    # "_arg0":Landroid/hardware/biometrics/events/AuthenticationErrorInfo;
    :pswitch_78
    sget-object v2, Landroid/hardware/biometrics/events/AuthenticationAcquiredInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/biometrics/events/AuthenticationAcquiredInfo;

    .line 159
    .local v2, "_arg0":Landroid/hardware/biometrics/events/AuthenticationAcquiredInfo;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 160
    invoke-virtual {p0, v2}, Landroid/hardware/biometrics/AuthenticationStateListener$Stub;->onAuthenticationAcquired(Landroid/hardware/biometrics/events/AuthenticationAcquiredInfo;)V

    .line 161
    nop

    .line 216
    .end local v2    # "_arg0":Landroid/hardware/biometrics/events/AuthenticationAcquiredInfo;
    :goto_87
    return v1

    :pswitch_data_88
    .packed-switch 0x1
        :pswitch_78
        :pswitch_69
        :pswitch_5a
        :pswitch_4b
        :pswitch_3c
        :pswitch_2d
        :pswitch_1e
    .end packed-switch
.end method
