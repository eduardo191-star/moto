.class public abstract Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;
.super Landroid/os/Binder;
.source "IMtkIccPhoneBook.java"

# interfaces
.implements Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_addContactToGroup:I = 0xf

.field static final blacklist TRANSACTION_getAdnRecordsCapacityExt:I = 0x24

.field static final blacklist TRANSACTION_getAdnRecordsCapacityForSubscriber:I = 0x25

.field static final blacklist TRANSACTION_getAdnRecordsInEf:I = 0x1

.field static final blacklist TRANSACTION_getAdnRecordsInEfForSubscriber:I = 0x2

.field static final blacklist TRANSACTION_getAnrCount:I = 0x19

.field static final blacklist TRANSACTION_getEmailCount:I = 0x1a

.field static final blacklist TRANSACTION_getPhonebookMemStorageExt:I = 0x22

.field static final blacklist TRANSACTION_getSneRecordLen:I = 0x20

.field static final blacklist TRANSACTION_getUpbDone:I = 0x23

.field static final blacklist TRANSACTION_getUsimAasById:I = 0x17

.field static final blacklist TRANSACTION_getUsimAasList:I = 0x16

.field static final blacklist TRANSACTION_getUsimAasMaxCount:I = 0x1b

.field static final blacklist TRANSACTION_getUsimAasMaxNameLen:I = 0x1c

.field static final blacklist TRANSACTION_getUsimGroupById:I = 0xb

.field static final blacklist TRANSACTION_getUsimGroups:I = 0xa

.field static final blacklist TRANSACTION_getUsimGrpMaxCount:I = 0x15

.field static final blacklist TRANSACTION_getUsimGrpMaxNameLen:I = 0x14

.field static final blacklist TRANSACTION_hasExistGroup:I = 0x13

.field static final blacklist TRANSACTION_hasSne:I = 0x1f

.field static final blacklist TRANSACTION_insertUsimAas:I = 0x18

.field static final blacklist TRANSACTION_insertUsimGroup:I = 0xd

.field static final blacklist TRANSACTION_isAdnAccessible:I = 0x21

.field static final blacklist TRANSACTION_isPhbReady:I = 0x9

.field static final blacklist TRANSACTION_moveContactFromGroupsToGroups:I = 0x12

.field static final blacklist TRANSACTION_removeContactFromGroup:I = 0x10

.field static final blacklist TRANSACTION_removeUsimAasById:I = 0x1e

.field static final blacklist TRANSACTION_removeUsimGroupById:I = 0xc

.field static final blacklist TRANSACTION_updateAdnRecordsInEfByIndexWithError:I = 0x5

.field static final blacklist TRANSACTION_updateAdnRecordsInEfBySearchWithError:I = 0x3

.field static final blacklist TRANSACTION_updateContactToGroups:I = 0x11

.field static final blacklist TRANSACTION_updateUsimAas:I = 0x1d

.field static final blacklist TRANSACTION_updateUsimGroup:I = 0xe

.field static final blacklist TRANSACTION_updateUsimPBRecordsByIndexWithError:I = 0x7

.field static final blacklist TRANSACTION_updateUsimPBRecordsBySearchWithError:I = 0x8

.field static final blacklist TRANSACTION_updateUsimPBRecordsInEfByIndexWithError:I = 0x6

.field static final blacklist TRANSACTION_updateUsimPBRecordsInEfBySearchWithError:I = 0x4


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 654
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 655
    const-string v0, "com.mediatek.internal.telephony.phb.IMtkIccPhoneBook"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 656
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 663
    if-nez p0, :cond_4

    .line 664
    const/4 v0, 0x0

    return-object v0

    .line 666
    :cond_4
    const-string v0, "com.mediatek.internal.telephony.phb.IMtkIccPhoneBook"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 667
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    if-eqz v1, :cond_14

    .line 668
    move-object v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    return-object v1

    .line 670
    :cond_14
    new-instance v1, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 674
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 34
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 678
    move-object/from16 v13, p0

    move/from16 v14, p1

    move-object/from16 v15, p2

    move-object/from16 v12, p3

    const-string v11, "com.mediatek.internal.telephony.phb.IMtkIccPhoneBook"

    .line 679
    .local v11, "descriptor":Ljava/lang/String;
    const/4 v10, 0x1

    if-lt v14, v10, :cond_15

    const v0, 0xffffff

    if-gt v14, v0, :cond_15

    .line 680
    invoke-virtual {v15, v11}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 682
    :cond_15
    const v0, 0x5f4e5446

    if-ne v14, v0, :cond_1e

    .line 683
    invoke-virtual {v12, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 684
    return v10

    .line 686
    :cond_1e
    packed-switch v14, :pswitch_data_4a8

    .line 1173
    move-object v14, v12

    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 1164
    :pswitch_27
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1165
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1166
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getAdnRecordsCapacityForSubscriber(I)[I

    move-result-object v1

    .line 1167
    .local v1, "_result":[I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1168
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 1169
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1156
    .end local v0    # "_arg0":I
    .end local v1    # "_result":[I
    :pswitch_3e
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getAdnRecordsCapacityExt()[I

    move-result-object v0

    .line 1157
    .local v0, "_result":[I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1158
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 1159
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1147
    .end local v0    # "_result":[I
    :pswitch_4e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1148
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1149
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getUpbDone(I)I

    move-result v1

    .line 1150
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1151
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1152
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1137
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_65
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1138
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1139
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getPhonebookMemStorageExt(I)[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;

    move-result-object v1

    .line 1140
    .local v1, "_result":[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1141
    invoke-virtual {v12, v1, v10}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1142
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1127
    .end local v0    # "_arg0":I
    .end local v1    # "_result":[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;
    :pswitch_7c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1128
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1129
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->isAdnAccessible(I)Z

    move-result v1

    .line 1130
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1131
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1132
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1117
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_93
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1118
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1119
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getSneRecordLen(I)I

    move-result v1

    .line 1120
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1121
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1122
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1107
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_aa
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1108
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1109
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->hasSne(I)Z

    move-result v1

    .line 1110
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1111
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1112
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1093
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_c1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1095
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1097
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1098
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1099
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->removeUsimAasById(III)Z

    move-result v3

    .line 1100
    .local v3, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1101
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1102
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1077
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_result":Z
    :pswitch_e0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1079
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1081
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1083
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1084
    .local v3, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1085
    invoke-virtual {v13, v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->updateUsimAas(IIILjava/lang/String;)Z

    move-result v4

    .line 1086
    .local v4, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1087
    invoke-virtual {v12, v4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1088
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1067
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":Ljava/lang/String;
    .end local v4    # "_result":Z
    :pswitch_103
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1068
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1069
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getUsimAasMaxNameLen(I)I

    move-result v1

    .line 1070
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1071
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1072
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1057
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_11a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1058
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1059
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getUsimAasMaxCount(I)I

    move-result v1

    .line 1060
    .restart local v1    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1061
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1062
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1047
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_131
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1048
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1049
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getEmailCount(I)I

    move-result v1

    .line 1050
    .restart local v1    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1051
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1052
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1037
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_148
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1038
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1039
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getAnrCount(I)I

    move-result v1

    .line 1040
    .restart local v1    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1041
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1042
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1025
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_15f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1027
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1028
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1029
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->insertUsimAas(ILjava/lang/String;)I

    move-result v2

    .line 1030
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1031
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1032
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1013
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_result":I
    :pswitch_17a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1015
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1016
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1017
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getUsimAasById(II)Ljava/lang/String;

    move-result-object v2

    .line 1018
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1019
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1020
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 1003
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_195
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1004
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1005
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getUsimAasList(I)Ljava/util/List;

    move-result-object v1

    .line 1006
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/internal/telephony/phb/AlphaTag;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1007
    invoke-virtual {v12, v1, v10}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 1008
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 993
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/internal/telephony/phb/AlphaTag;>;"
    :pswitch_1ac
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 994
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 995
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getUsimGrpMaxCount(I)I

    move-result v1

    .line 996
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 997
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 998
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 983
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_1c3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 984
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 985
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getUsimGrpMaxNameLen(I)I

    move-result v1

    .line 986
    .restart local v1    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 987
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 988
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 971
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_1da
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 973
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 974
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 975
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->hasExistGroup(ILjava/lang/String;)I

    move-result v2

    .line 976
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 977
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 978
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 955
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_result":I
    :pswitch_1f5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 957
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 959
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 961
    .local v2, "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 962
    .local v3, "_arg3":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 963
    invoke-virtual {v13, v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->moveContactFromGroupsToGroups(II[I[I)Z

    move-result v4

    .line 964
    .restart local v4    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 965
    invoke-virtual {v12, v4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 966
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 941
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":[I
    .end local v3    # "_arg3":[I
    .end local v4    # "_result":Z
    :pswitch_218
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 943
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 945
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 946
    .restart local v2    # "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 947
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->updateContactToGroups(II[I)Z

    move-result v3

    .line 948
    .local v3, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 949
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 950
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 927
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":[I
    .end local v3    # "_result":Z
    :pswitch_237
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 929
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 931
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 932
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 933
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->removeContactFromGroup(III)Z

    move-result v3

    .line 934
    .restart local v3    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 935
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 936
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 913
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_result":Z
    :pswitch_256
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 915
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 917
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 918
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 919
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->addContactToGroup(III)Z

    move-result v3

    .line 920
    .restart local v3    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 921
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 922
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 899
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_result":Z
    :pswitch_275
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 901
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 903
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 904
    .local v2, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 905
    invoke-virtual {v13, v0, v1, v2}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->updateUsimGroup(IILjava/lang/String;)I

    move-result v3

    .line 906
    .local v3, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 907
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 908
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 887
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":Ljava/lang/String;
    .end local v3    # "_result":I
    :pswitch_294
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 889
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 890
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 891
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->insertUsimGroup(ILjava/lang/String;)I

    move-result v2

    .line 892
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 893
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 894
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 875
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_result":I
    :pswitch_2af
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 877
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 878
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 879
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->removeUsimGroupById(II)Z

    move-result v2

    .line 880
    .local v2, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 881
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 882
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 863
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Z
    :pswitch_2ca
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 865
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 866
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 867
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getUsimGroupById(II)Ljava/lang/String;

    move-result-object v2

    .line 868
    .local v2, "_result":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 869
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 870
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 853
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Ljava/lang/String;
    :pswitch_2e5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 854
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 855
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getUsimGroups(I)Ljava/util/List;

    move-result-object v1

    .line 856
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/internal/telephony/phb/UsimGroup;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 857
    invoke-virtual {v12, v1, v10}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 858
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 843
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/internal/telephony/phb/UsimGroup;>;"
    :pswitch_2fc
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 844
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 845
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->isPhbReady(I)Z

    move-result v1

    .line 846
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 847
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 848
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 827
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_313
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 829
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 831
    .local v1, "_arg1":I
    sget-object v2, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v15, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 833
    .local v2, "_arg2":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    sget-object v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v15, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 834
    .local v3, "_arg3":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 835
    invoke-virtual {v13, v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->updateUsimPBRecordsBySearchWithError(IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;)I

    move-result v4

    .line 836
    .local v4, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 837
    invoke-virtual {v12, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 838
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 811
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v3    # "_arg3":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v4    # "_result":I
    :pswitch_33e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 813
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 815
    .restart local v1    # "_arg1":I
    sget-object v2, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v15, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 817
    .restart local v2    # "_arg2":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 818
    .local v3, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 819
    invoke-virtual {v13, v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->updateUsimPBRecordsByIndexWithError(IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)I

    move-result v4

    .line 820
    .restart local v4    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 821
    invoke-virtual {v12, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 822
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 787
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v3    # "_arg3":I
    .end local v4    # "_result":I
    :pswitch_365
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 789
    .local v9, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 791
    .local v16, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v17

    .line 793
    .local v17, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v18

    .line 795
    .local v18, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v19

    .line 797
    .local v19, "_arg4":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v20

    .line 799
    .local v20, "_arg5":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v21

    .line 801
    .local v21, "_arg6":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v22

    .line 802
    .local v22, "_arg7":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 803
    move-object/from16 v0, p0

    move v1, v9

    move/from16 v2, v16

    move-object/from16 v3, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    move-object/from16 v7, v21

    move/from16 v8, v22

    invoke-virtual/range {v0 .. v8}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->updateUsimPBRecordsInEfByIndexWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I

    move-result v0

    .line 804
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 805
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 806
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 767
    .end local v0    # "_result":I
    .end local v9    # "_arg0":I
    .end local v16    # "_arg1":I
    .end local v17    # "_arg2":Ljava/lang/String;
    .end local v18    # "_arg3":Ljava/lang/String;
    .end local v19    # "_arg4":Ljava/lang/String;
    .end local v20    # "_arg5":Ljava/lang/String;
    .end local v21    # "_arg6":[Ljava/lang/String;
    .end local v22    # "_arg7":I
    :pswitch_3a9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 769
    .local v7, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 771
    .local v8, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v9

    .line 773
    .local v9, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v16

    .line 775
    .local v16, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 777
    .local v17, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v18

    .line 778
    .local v18, "_arg5":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 779
    move-object/from16 v0, p0

    move v1, v7

    move v2, v8

    move-object v3, v9

    move-object/from16 v4, v16

    move/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->updateAdnRecordsInEfByIndexWithError(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)I

    move-result v0

    .line 780
    .restart local v0    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 781
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 782
    move v2, v10

    move-object/from16 v28, v11

    move-object v14, v12

    goto/16 :goto_4a7

    .line 735
    .end local v0    # "_result":I
    .end local v7    # "_arg0":I
    .end local v8    # "_arg1":I
    .end local v9    # "_arg2":Ljava/lang/String;
    .end local v16    # "_arg3":Ljava/lang/String;
    .end local v17    # "_arg4":I
    .end local v18    # "_arg5":Ljava/lang/String;
    :pswitch_3df
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 737
    .local v16, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 739
    .local v17, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v18

    .line 741
    .local v18, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v19

    .line 743
    .local v19, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v20

    .line 745
    .local v20, "_arg4":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v21

    .line 747
    .local v21, "_arg5":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v22

    .line 749
    .local v22, "_arg6":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v23

    .line 751
    .local v23, "_arg7":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v24

    .line 753
    .local v24, "_arg8":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v25

    .line 755
    .local v25, "_arg9":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v26

    .line 757
    .local v26, "_arg10":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v27

    .line 758
    .local v27, "_arg11":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 759
    move-object/from16 v0, p0

    move/from16 v1, v16

    move/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v5, v20

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move-object/from16 v8, v23

    move-object/from16 v9, v24

    move v14, v10

    move-object/from16 v10, v25

    move-object/from16 v28, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .local v28, "descriptor":Ljava/lang/String;
    move-object/from16 v11, v26

    move-object v14, v12

    move-object/from16 v12, v27

    invoke-virtual/range {v0 .. v12}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->updateUsimPBRecordsInEfBySearchWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 760
    .restart local v0    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 761
    invoke-virtual {v14, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 762
    const/4 v2, 0x1

    goto/16 :goto_4a7

    .line 713
    .end local v0    # "_result":I
    .end local v16    # "_arg0":I
    .end local v17    # "_arg1":I
    .end local v18    # "_arg2":Ljava/lang/String;
    .end local v19    # "_arg3":Ljava/lang/String;
    .end local v20    # "_arg4":Ljava/lang/String;
    .end local v21    # "_arg5":Ljava/lang/String;
    .end local v22    # "_arg6":[Ljava/lang/String;
    .end local v23    # "_arg7":Ljava/lang/String;
    .end local v24    # "_arg8":Ljava/lang/String;
    .end local v25    # "_arg9":Ljava/lang/String;
    .end local v26    # "_arg10":Ljava/lang/String;
    .end local v27    # "_arg11":[Ljava/lang/String;
    .end local v28    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_43d
    move-object/from16 v28, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v28    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 715
    .local v8, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 717
    .local v9, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v10

    .line 719
    .local v10, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v11

    .line 721
    .local v11, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v12

    .line 723
    .local v12, "_arg4":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v16

    .line 725
    .local v16, "_arg5":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v17

    .line 726
    .local v17, "_arg6":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 727
    move-object/from16 v0, p0

    move v1, v8

    move v2, v9

    move-object v3, v10

    move-object v4, v11

    move-object v5, v12

    move-object/from16 v6, v16

    move-object/from16 v7, v17

    invoke-virtual/range {v0 .. v7}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->updateAdnRecordsInEfBySearchWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 728
    .restart local v0    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 729
    invoke-virtual {v14, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 730
    const/4 v2, 0x1

    goto :goto_4a7

    .line 701
    .end local v0    # "_result":I
    .end local v8    # "_arg0":I
    .end local v9    # "_arg1":I
    .end local v10    # "_arg2":Ljava/lang/String;
    .end local v12    # "_arg4":Ljava/lang/String;
    .end local v16    # "_arg5":Ljava/lang/String;
    .end local v17    # "_arg6":Ljava/lang/String;
    .end local v28    # "descriptor":Ljava/lang/String;
    .local v11, "descriptor":Ljava/lang/String;
    :pswitch_476
    move-object/from16 v28, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v28    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 703
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 704
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 705
    invoke-virtual {v13, v0, v1}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getAdnRecordsInEfForSubscriber(II)Ljava/util/List;

    move-result-object v2

    .line 706
    .local v2, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 707
    const/4 v3, 0x1

    invoke-virtual {v14, v2, v3}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 708
    const/4 v2, 0x1

    goto :goto_4a7

    .line 691
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    .end local v28    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_491
    move-object/from16 v28, v11

    move-object v14, v12

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v28    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 692
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 693
    invoke-virtual {v13, v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->getAdnRecordsInEf(I)Ljava/util/List;

    move-result-object v1

    .line 694
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 695
    const/4 v2, 0x1

    invoke-virtual {v14, v1, v2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 696
    nop

    .line 1176
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    :goto_4a7
    return v2

    :pswitch_data_4a8
    .packed-switch 0x1
        :pswitch_491
        :pswitch_476
        :pswitch_43d
        :pswitch_3df
        :pswitch_3a9
        :pswitch_365
        :pswitch_33e
        :pswitch_313
        :pswitch_2fc
        :pswitch_2e5
        :pswitch_2ca
        :pswitch_2af
        :pswitch_294
        :pswitch_275
        :pswitch_256
        :pswitch_237
        :pswitch_218
        :pswitch_1f5
        :pswitch_1da
        :pswitch_1c3
        :pswitch_1ac
        :pswitch_195
        :pswitch_17a
        :pswitch_15f
        :pswitch_148
        :pswitch_131
        :pswitch_11a
        :pswitch_103
        :pswitch_e0
        :pswitch_c1
        :pswitch_aa
        :pswitch_93
        :pswitch_7c
        :pswitch_65
        :pswitch_4e
        :pswitch_3e
        :pswitch_27
    .end packed-switch
.end method
