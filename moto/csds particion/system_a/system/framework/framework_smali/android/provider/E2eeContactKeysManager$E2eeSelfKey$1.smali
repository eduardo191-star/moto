.class Landroid/provider/E2eeContactKeysManager$E2eeSelfKey$1;
.super Ljava/lang/Object;
.source "E2eeContactKeysManager.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 1021
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;
    .registers 20
    .param p1, "source"    # Landroid/os/Parcel;

    .line 1024
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v8

    .line 1025
    .local v8, "deviceId":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v9

    .line 1026
    .local v9, "accountId":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString8()Ljava/lang/String;

    move-result-object v10

    .line 1027
    .local v10, "ownerPackageName":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v11

    .line 1028
    .local v11, "timeUpdated":J
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v13

    .line 1030
    .local v13, "keyValueLength":I
    if-lez v13, :cond_1f

    .line 1031
    new-array v0, v13, [B

    .line 1032
    .local v0, "keyValue":[B
    move-object/from16 v14, p1

    invoke-virtual {v14, v0}, Landroid/os/Parcel;->readByteArray([B)V

    move-object v15, v0

    goto :goto_23

    .line 1034
    .end local v0    # "keyValue":[B
    :cond_1f
    move-object/from16 v14, p1

    const/4 v0, 0x0

    move-object v15, v0

    .line 1036
    .local v15, "keyValue":[B
    :goto_23
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 1037
    .local v16, "remoteVerificationState":I
    new-instance v17, Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;

    move-object/from16 v0, v17

    move-object v1, v8

    move-object v2, v9

    move-object v3, v10

    move-wide v4, v11

    move-object v6, v15

    move/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[BI)V

    return-object v17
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

    .line 1021
    invoke-virtual {p0, p1}, Landroid/provider/E2eeContactKeysManager$E2eeSelfKey$1;->createFromParcel(Landroid/os/Parcel;)Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;
    .registers 3
    .param p1, "size"    # I

    .line 1043
    new-array v0, p1, [Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;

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

    .line 1021
    invoke-virtual {p0, p1}, Landroid/provider/E2eeContactKeysManager$E2eeSelfKey$1;->newArray(I)[Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;

    move-result-object p1

    return-object p1
.end method
