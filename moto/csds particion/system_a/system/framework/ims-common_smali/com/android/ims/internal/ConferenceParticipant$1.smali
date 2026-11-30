.class Lcom/android/ims/internal/ConferenceParticipant$1;
.super Ljava/lang/Object;
.source "ConferenceParticipant.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/ims/internal/ConferenceParticipant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/android/ims/internal/ConferenceParticipant;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Lcom/android/ims/internal/ConferenceParticipant;
    .registers 20
    .param p1, "source"    # Landroid/os/Parcel;

    .line 109
    move-object/from16 v0, p1

    const-class v1, Lcom/android/ims/internal/ConferenceParticipant;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 110
    .local v1, "classLoader":Ljava/lang/ClassLoader;
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 111
    .local v2, "handle":Landroid/net/Uri;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v9

    .line 112
    .local v9, "displayName":Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Landroid/net/Uri;

    .line 113
    .local v10, "endpoint":Landroid/net/Uri;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v11

    .line 114
    .local v11, "state":I
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v12

    .line 115
    .local v12, "connectTime":J
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v14

    .line 116
    .local v14, "elapsedRealTime":J
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 117
    .local v16, "callDirection":I
    new-instance v17, Lcom/android/ims/internal/ConferenceParticipant;

    move-object/from16 v3, v17

    move-object v4, v2

    move-object v5, v9

    move-object v6, v10

    move v7, v11

    move/from16 v8, v16

    invoke-direct/range {v3 .. v8}, Lcom/android/ims/internal/ConferenceParticipant;-><init>(Landroid/net/Uri;Ljava/lang/String;Landroid/net/Uri;II)V

    .line 120
    .local v3, "participant":Lcom/android/ims/internal/ConferenceParticipant;
    invoke-virtual {v3, v12, v13}, Lcom/android/ims/internal/ConferenceParticipant;->setConnectTime(J)V

    .line 121
    invoke-virtual {v3, v14, v15}, Lcom/android/ims/internal/ConferenceParticipant;->setConnectElapsedTime(J)V

    .line 122
    return-object v3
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

    .line 105
    invoke-virtual {p0, p1}, Lcom/android/ims/internal/ConferenceParticipant$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/ims/internal/ConferenceParticipant;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Lcom/android/ims/internal/ConferenceParticipant;
    .registers 3
    .param p1, "size"    # I

    .line 127
    new-array v0, p1, [Lcom/android/ims/internal/ConferenceParticipant;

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

    .line 105
    invoke-virtual {p0, p1}, Lcom/android/ims/internal/ConferenceParticipant$1;->newArray(I)[Lcom/android/ims/internal/ConferenceParticipant;

    move-result-object p1

    return-object p1
.end method
