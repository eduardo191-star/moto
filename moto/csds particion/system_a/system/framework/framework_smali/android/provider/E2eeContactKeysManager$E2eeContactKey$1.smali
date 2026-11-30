.class Landroid/provider/E2eeContactKeysManager$E2eeContactKey$1;
.super Ljava/lang/Object;
.source "E2eeContactKeysManager.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/E2eeContactKeysManager$E2eeContactKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/provider/E2eeContactKeysManager$E2eeContactKey;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 932
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/provider/E2eeContactKeysManager$E2eeContactKey;
    .registers 27
    .param p1, "source"    # Landroid/os/Parcel;

    .line 935
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v12

    .line 936
    .local v12, "deviceId":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v13

    .line 937
    .local v13, "accountId":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v14

    .line 938
    .local v14, "ownerPackageName":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v15

    .line 939
    .local v15, "timeUpdated":J
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v11

    .line 941
    .local v11, "keyValueLength":I
    if-lez v11, :cond_20

    .line 942
    new-array v0, v11, [B

    .line 943
    .local v0, "keyValue":[B
    move-object/from16 v10, p1

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->readByteArray([B)V

    move-object/from16 v17, v0

    goto :goto_25

    .line 945
    .end local v0    # "keyValue":[B
    :cond_20
    move-object/from16 v10, p1

    const/4 v0, 0x0

    move-object/from16 v17, v0

    .line 947
    .local v17, "keyValue":[B
    :goto_25
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 948
    .local v18, "localVerificationState":I
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v19

    .line 949
    .local v19, "remoteVerificationState":I
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v20

    .line 950
    .local v20, "displayName":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v21

    .line 951
    .local v21, "number":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v22

    .line 952
    .local v22, "address":Ljava/lang/String;
    new-instance v23, Landroid/provider/E2eeContactKeysManager$E2eeContactKey;

    move-object/from16 v0, v23

    move-object v1, v12

    move-object v2, v13

    move-object v3, v14

    move-wide v4, v15

    move-object/from16 v6, v17

    move/from16 v7, v18

    move/from16 v8, v19

    move-object/from16 v9, v20

    move-object/from16 v10, v21

    move/from16 v24, v11

    .end local v11    # "keyValueLength":I
    .local v24, "keyValueLength":I
    move-object/from16 v11, v22

    invoke-direct/range {v0 .. v11}, Landroid/provider/E2eeContactKeysManager$E2eeContactKey;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[BIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23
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

    .line 932
    invoke-virtual {p0, p1}, Landroid/provider/E2eeContactKeysManager$E2eeContactKey$1;->createFromParcel(Landroid/os/Parcel;)Landroid/provider/E2eeContactKeysManager$E2eeContactKey;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/provider/E2eeContactKeysManager$E2eeContactKey;
    .registers 3
    .param p1, "size"    # I

    .line 959
    new-array v0, p1, [Landroid/provider/E2eeContactKeysManager$E2eeContactKey;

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

    .line 932
    invoke-virtual {p0, p1}, Landroid/provider/E2eeContactKeysManager$E2eeContactKey$1;->newArray(I)[Landroid/provider/E2eeContactKeysManager$E2eeContactKey;

    move-result-object p1

    return-object p1
.end method
