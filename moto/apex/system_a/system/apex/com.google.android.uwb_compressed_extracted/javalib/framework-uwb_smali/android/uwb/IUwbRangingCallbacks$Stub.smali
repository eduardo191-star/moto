.class public abstract Landroid/uwb/IUwbRangingCallbacks$Stub;
.super Landroid/os/Binder;
.source "IUwbRangingCallbacks.java"

# interfaces
.implements Landroid/uwb/IUwbRangingCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/IUwbRangingCallbacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/IUwbRangingCallbacks$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_onControleeAddFailed:I = 0xc

.field static final blacklist TRANSACTION_onControleeAdded:I = 0xb

.field static final blacklist TRANSACTION_onControleeRemoveFailed:I = 0xe

.field static final blacklist TRANSACTION_onControleeRemoved:I = 0xd

.field static final blacklist TRANSACTION_onControleeRoleChanged:I = 0x1c

.field static final blacklist TRANSACTION_onDataReceiveFailed:I = 0x18

.field static final blacklist TRANSACTION_onDataReceived:I = 0x17

.field static final blacklist TRANSACTION_onDataSendFailed:I = 0x14

.field static final blacklist TRANSACTION_onDataSent:I = 0x13

.field static final blacklist TRANSACTION_onDataTransferPhaseConfigFailed:I = 0x16

.field static final blacklist TRANSACTION_onDataTransferPhaseConfigured:I = 0x15

.field static final blacklist TRANSACTION_onHybridSessionControleeConfigurationFailed:I = 0x1d

.field static final blacklist TRANSACTION_onHybridSessionControleeConfigured:I = 0x1b

.field static final blacklist TRANSACTION_onHybridSessionControllerConfigurationFailed:I = 0x1a

.field static final blacklist TRANSACTION_onHybridSessionControllerConfigured:I = 0x19

.field static final blacklist TRANSACTION_onLogicalLinkClosed:I = 0x20

.field static final blacklist TRANSACTION_onLogicalLinkClosureFailed:I = 0x21

.field static final blacklist TRANSACTION_onLogicalLinkCreated:I = 0x1e

.field static final blacklist TRANSACTION_onLogicalLinkCreationFailed:I = 0x1f

.field static final blacklist TRANSACTION_onRangingClosed:I = 0x9

.field static final blacklist TRANSACTION_onRangingOpenFailed:I = 0x2

.field static final blacklist TRANSACTION_onRangingOpened:I = 0x1

.field static final blacklist TRANSACTION_onRangingPauseFailed:I = 0x10

.field static final blacklist TRANSACTION_onRangingPaused:I = 0xf

.field static final blacklist TRANSACTION_onRangingReconfigureFailed:I = 0x6

.field static final blacklist TRANSACTION_onRangingReconfigured:I = 0x5

.field static final blacklist TRANSACTION_onRangingResult:I = 0xa

.field static final blacklist TRANSACTION_onRangingResumeFailed:I = 0x12

.field static final blacklist TRANSACTION_onRangingResumed:I = 0x11

.field static final blacklist TRANSACTION_onRangingRoundsUpdateDtTagStatus:I = 0x25

.field static final blacklist TRANSACTION_onRangingStartFailed:I = 0x4

.field static final blacklist TRANSACTION_onRangingStarted:I = 0x3

.field static final blacklist TRANSACTION_onRangingStopFailed:I = 0x8

.field static final blacklist TRANSACTION_onRangingStopped:I = 0x7

.field static final blacklist TRANSACTION_onRemoteLogicalLinkRequested:I = 0x22

.field static final blacklist TRANSACTION_onServiceConnected:I = 0x24

.field static final blacklist TRANSACTION_onServiceDiscovered:I = 0x23


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 450
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 451
    const-string v0, "android.uwb.IUwbRangingCallbacks"

    invoke-virtual {p0, p0, v0}, Landroid/uwb/IUwbRangingCallbacks$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 452
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/uwb/IUwbRangingCallbacks;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 459
    if-nez p0, :cond_4

    .line 460
    const/4 v0, 0x0

    return-object v0

    .line 462
    :cond_4
    const-string v0, "android.uwb.IUwbRangingCallbacks"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 463
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/uwb/IUwbRangingCallbacks;

    if-eqz v1, :cond_14

    .line 464
    move-object v1, v0

    check-cast v1, Landroid/uwb/IUwbRangingCallbacks;

    return-object v1

    .line 466
    :cond_14
    new-instance v1, Landroid/uwb/IUwbRangingCallbacks$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/uwb/IUwbRangingCallbacks$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 475
    packed-switch p0, :pswitch_data_74

    .line 627
    const/4 v0, 0x0

    return-object v0

    .line 623
    :pswitch_5
    const-string v0, "onRangingRoundsUpdateDtTagStatus"

    return-object v0

    .line 619
    :pswitch_8
    const-string v0, "onServiceConnected"

    return-object v0

    .line 615
    :pswitch_b
    const-string v0, "onServiceDiscovered"

    return-object v0

    .line 611
    :pswitch_e
    const-string v0, "onRemoteLogicalLinkRequested"

    return-object v0

    .line 607
    :pswitch_11
    const-string v0, "onLogicalLinkClosureFailed"

    return-object v0

    .line 603
    :pswitch_14
    const-string v0, "onLogicalLinkClosed"

    return-object v0

    .line 599
    :pswitch_17
    const-string v0, "onLogicalLinkCreationFailed"

    return-object v0

    .line 595
    :pswitch_1a
    const-string v0, "onLogicalLinkCreated"

    return-object v0

    .line 591
    :pswitch_1d
    const-string v0, "onHybridSessionControleeConfigurationFailed"

    return-object v0

    .line 587
    :pswitch_20
    const-string v0, "onControleeRoleChanged"

    return-object v0

    .line 583
    :pswitch_23
    const-string v0, "onHybridSessionControleeConfigured"

    return-object v0

    .line 579
    :pswitch_26
    const-string v0, "onHybridSessionControllerConfigurationFailed"

    return-object v0

    .line 575
    :pswitch_29
    const-string v0, "onHybridSessionControllerConfigured"

    return-object v0

    .line 571
    :pswitch_2c
    const-string v0, "onDataReceiveFailed"

    return-object v0

    .line 567
    :pswitch_2f
    const-string v0, "onDataReceived"

    return-object v0

    .line 563
    :pswitch_32
    const-string v0, "onDataTransferPhaseConfigFailed"

    return-object v0

    .line 559
    :pswitch_35
    const-string v0, "onDataTransferPhaseConfigured"

    return-object v0

    .line 555
    :pswitch_38
    const-string v0, "onDataSendFailed"

    return-object v0

    .line 551
    :pswitch_3b
    const-string v0, "onDataSent"

    return-object v0

    .line 547
    :pswitch_3e
    const-string v0, "onRangingResumeFailed"

    return-object v0

    .line 543
    :pswitch_41
    const-string v0, "onRangingResumed"

    return-object v0

    .line 539
    :pswitch_44
    const-string v0, "onRangingPauseFailed"

    return-object v0

    .line 535
    :pswitch_47
    const-string v0, "onRangingPaused"

    return-object v0

    .line 531
    :pswitch_4a
    const-string v0, "onControleeRemoveFailed"

    return-object v0

    .line 527
    :pswitch_4d
    const-string v0, "onControleeRemoved"

    return-object v0

    .line 523
    :pswitch_50
    const-string v0, "onControleeAddFailed"

    return-object v0

    .line 519
    :pswitch_53
    const-string v0, "onControleeAdded"

    return-object v0

    .line 515
    :pswitch_56
    const-string v0, "onRangingResult"

    return-object v0

    .line 511
    :pswitch_59
    const-string v0, "onRangingClosed"

    return-object v0

    .line 507
    :pswitch_5c
    const-string v0, "onRangingStopFailed"

    return-object v0

    .line 503
    :pswitch_5f
    const-string v0, "onRangingStopped"

    return-object v0

    .line 499
    :pswitch_62
    const-string v0, "onRangingReconfigureFailed"

    return-object v0

    .line 495
    :pswitch_65
    const-string v0, "onRangingReconfigured"

    return-object v0

    .line 491
    :pswitch_68
    const-string v0, "onRangingStartFailed"

    return-object v0

    .line 487
    :pswitch_6b
    const-string v0, "onRangingStarted"

    return-object v0

    .line 483
    :pswitch_6e
    const-string v0, "onRangingOpenFailed"

    return-object v0

    .line 479
    :pswitch_71
    const-string v0, "onRangingOpened"

    return-object v0

    :pswitch_data_74
    .packed-switch 0x1
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 470
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 1940
    const/16 v0, 0x24

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 634
    invoke-static {p1}, Landroid/uwb/IUwbRangingCallbacks$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 11
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 638
    const-string v0, "android.uwb.IUwbRangingCallbacks"

    .line 639
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 640
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 642
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 643
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 644
    return v1

    .line 646
    :cond_16
    packed-switch p1, :pswitch_data_3ee

    .line 1066
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 1057
    :pswitch_1e
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1059
    .local v2, "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 1060
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1061
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingRoundsUpdateDtTagStatus(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1062
    goto/16 :goto_3ec

    .line 1047
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_36
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1049
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 1050
    .restart local v3    # "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1051
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onServiceConnected(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1052
    goto/16 :goto_3ec

    .line 1037
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_4e
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1039
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 1040
    .restart local v3    # "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1041
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onServiceDiscovered(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1042
    goto/16 :goto_3ec

    .line 1027
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_66
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1029
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/uwb/LogicalLinkConnectionRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/LogicalLinkConnectionRequest;

    .line 1030
    .local v3, "_arg1":Landroid/uwb/LogicalLinkConnectionRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1031
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRemoteLogicalLinkRequested(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkConnectionRequest;)V

    .line 1032
    goto/16 :goto_3ec

    .line 1015
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/uwb/LogicalLinkConnectionRequest;
    :pswitch_7e
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1017
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1019
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 1020
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1021
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onLogicalLinkClosureFailed(Landroid/uwb/SessionHandle;II)V

    .line 1022
    goto/16 :goto_3ec

    .line 1003
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    :pswitch_96
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 1005
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1007
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 1008
    .restart local v4    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1009
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onLogicalLinkClosed(Landroid/uwb/SessionHandle;II)V

    .line 1010
    goto/16 :goto_3ec

    .line 991
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    :pswitch_ae
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 993
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/uwb/LogicalLinkCreationParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/LogicalLinkCreationParams;

    .line 995
    .local v3, "_arg1":Landroid/uwb/LogicalLinkCreationParams;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 996
    .restart local v4    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 997
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onLogicalLinkCreationFailed(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;I)V

    .line 998
    goto/16 :goto_3ec

    .line 979
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/uwb/LogicalLinkCreationParams;
    .end local v4    # "_arg2":I
    :pswitch_ca
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 981
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/uwb/LogicalLinkCreationParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/LogicalLinkCreationParams;

    .line 983
    .restart local v3    # "_arg1":Landroid/uwb/LogicalLinkCreationParams;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 984
    .restart local v4    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 985
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onLogicalLinkCreated(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;I)V

    .line 986
    goto/16 :goto_3ec

    .line 967
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/uwb/LogicalLinkCreationParams;
    .end local v4    # "_arg2":I
    :pswitch_e6
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 969
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 971
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 972
    .local v4, "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 973
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onHybridSessionControleeConfigurationFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 974
    goto/16 :goto_3ec

    .line 957
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_102
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 959
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 960
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 961
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onControleeRoleChanged(Landroid/uwb/SessionHandle;I)V

    .line 962
    goto/16 :goto_3ec

    .line 947
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    :pswitch_116
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 949
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 950
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 951
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onHybridSessionControleeConfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 952
    goto/16 :goto_3ec

    .line 935
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_12e
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 937
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 939
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 940
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 941
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onHybridSessionControllerConfigurationFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 942
    goto/16 :goto_3ec

    .line 925
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_14a
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 927
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 928
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 929
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onHybridSessionControllerConfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 930
    goto/16 :goto_3ec

    .line 911
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_162
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 913
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/uwb/UwbAddress;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/UwbAddress;

    .line 915
    .local v3, "_arg1":Landroid/uwb/UwbAddress;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 917
    .local v4, "_arg2":I
    sget-object v5, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/PersistableBundle;

    .line 918
    .local v5, "_arg3":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 919
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onDataReceiveFailed(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    .line 920
    goto/16 :goto_3ec

    .line 897
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/uwb/UwbAddress;
    .end local v4    # "_arg2":I
    .end local v5    # "_arg3":Landroid/os/PersistableBundle;
    :pswitch_186
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 899
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/uwb/UwbAddress;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/UwbAddress;

    .line 901
    .restart local v3    # "_arg1":Landroid/uwb/UwbAddress;
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 903
    .local v4, "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 904
    .local v5, "_arg3":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 905
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onDataReceived(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    .line 906
    goto/16 :goto_3ec

    .line 885
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/uwb/UwbAddress;
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    .end local v5    # "_arg3":[B
    :pswitch_1aa
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 887
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 889
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 890
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 891
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onDataTransferPhaseConfigFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 892
    goto/16 :goto_3ec

    .line 875
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_1c6
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 877
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 878
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 879
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onDataTransferPhaseConfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 880
    goto/16 :goto_3ec

    .line 861
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_1de
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 863
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/uwb/UwbAddress;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/UwbAddress;

    .line 865
    .local v3, "_arg1":Landroid/uwb/UwbAddress;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 867
    .local v4, "_arg2":I
    sget-object v5, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/PersistableBundle;

    .line 868
    .local v5, "_arg3":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 869
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onDataSendFailed(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    .line 870
    goto/16 :goto_3ec

    .line 849
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/uwb/UwbAddress;
    .end local v4    # "_arg2":I
    .end local v5    # "_arg3":Landroid/os/PersistableBundle;
    :pswitch_202
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 851
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/uwb/UwbAddress;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/UwbAddress;

    .line 853
    .restart local v3    # "_arg1":Landroid/uwb/UwbAddress;
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 854
    .local v4, "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 855
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onDataSent(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V

    .line 856
    goto/16 :goto_3ec

    .line 837
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/uwb/UwbAddress;
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_222
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 839
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 841
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 842
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 843
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingResumeFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 844
    goto/16 :goto_3ec

    .line 827
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_23e
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 829
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 830
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 831
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingResumed(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 832
    goto/16 :goto_3ec

    .line 815
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_256
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 817
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 819
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 820
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 821
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingPauseFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 822
    goto/16 :goto_3ec

    .line 805
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_272
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 807
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 808
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 809
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingPaused(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 810
    goto/16 :goto_3ec

    .line 793
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_28a
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 795
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 797
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 798
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 799
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onControleeRemoveFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 800
    goto/16 :goto_3ec

    .line 783
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_2a6
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 785
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 786
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 787
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onControleeRemoved(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 788
    goto/16 :goto_3ec

    .line 771
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_2be
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 773
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 775
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 776
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 777
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onControleeAddFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 778
    goto/16 :goto_3ec

    .line 761
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_2da
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 763
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 764
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 765
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onControleeAdded(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 766
    goto/16 :goto_3ec

    .line 751
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_2f2
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 753
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/uwb/RangingReport;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/RangingReport;

    .line 754
    .local v3, "_arg1":Landroid/uwb/RangingReport;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 755
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingResult(Landroid/uwb/SessionHandle;Landroid/uwb/RangingReport;)V

    .line 756
    goto/16 :goto_3ec

    .line 739
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/uwb/RangingReport;
    :pswitch_30a
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 741
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 743
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 744
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 745
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingClosed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 746
    goto/16 :goto_3ec

    .line 727
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_326
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 729
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 731
    .restart local v3    # "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 732
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 733
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingStopFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 734
    goto/16 :goto_3ec

    .line 715
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_342
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 717
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 719
    .restart local v3    # "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 720
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 721
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingStopped(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 722
    goto/16 :goto_3ec

    .line 703
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_35e
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 705
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 707
    .restart local v3    # "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 708
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 709
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingReconfigureFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 710
    goto :goto_3ec

    .line 693
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_379
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 695
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 696
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 697
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingReconfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 698
    goto :goto_3ec

    .line 681
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_390
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 683
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 685
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 686
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 687
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingStartFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 688
    goto :goto_3ec

    .line 671
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_3ab
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 673
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    sget-object v3, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PersistableBundle;

    .line 674
    .local v3, "_arg1":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 675
    invoke-virtual {p0, v2, v3}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingStarted(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 676
    goto :goto_3ec

    .line 659
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":Landroid/os/PersistableBundle;
    :pswitch_3c2
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 661
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 663
    .local v3, "_arg1":I
    sget-object v4, Landroid/os/PersistableBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PersistableBundle;

    .line 664
    .restart local v4    # "_arg2":Landroid/os/PersistableBundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 665
    invoke-virtual {p0, v2, v3, v4}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingOpenFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 666
    goto :goto_3ec

    .line 651
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/PersistableBundle;
    :pswitch_3dd
    sget-object v2, Landroid/uwb/SessionHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/uwb/SessionHandle;

    .line 652
    .restart local v2    # "_arg0":Landroid/uwb/SessionHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 653
    invoke-virtual {p0, v2}, Landroid/uwb/IUwbRangingCallbacks$Stub;->onRangingOpened(Landroid/uwb/SessionHandle;)V

    .line 654
    nop

    .line 1069
    .end local v2    # "_arg0":Landroid/uwb/SessionHandle;
    :goto_3ec
    return v1

    nop

    :pswitch_data_3ee
    .packed-switch 0x1
        :pswitch_3dd
        :pswitch_3c2
        :pswitch_3ab
        :pswitch_390
        :pswitch_379
        :pswitch_35e
        :pswitch_342
        :pswitch_326
        :pswitch_30a
        :pswitch_2f2
        :pswitch_2da
        :pswitch_2be
        :pswitch_2a6
        :pswitch_28a
        :pswitch_272
        :pswitch_256
        :pswitch_23e
        :pswitch_222
        :pswitch_202
        :pswitch_1de
        :pswitch_1c6
        :pswitch_1aa
        :pswitch_186
        :pswitch_162
        :pswitch_14a
        :pswitch_12e
        :pswitch_116
        :pswitch_102
        :pswitch_e6
        :pswitch_ca
        :pswitch_ae
        :pswitch_96
        :pswitch_7e
        :pswitch_66
        :pswitch_4e
        :pswitch_36
        :pswitch_1e
    .end packed-switch
.end method
