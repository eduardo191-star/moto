.class Landroid/safetycenter/SafetyCenterEntry$1;
.super Ljava/lang/Object;
.source "SafetyCenterEntry.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/safetycenter/SafetyCenterEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/safetycenter/SafetyCenterEntry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/safetycenter/SafetyCenterEntry;
    .registers 9
    .param p1, "in"    # Landroid/os/Parcel;

    .line 142
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 143
    .local v0, "id":Ljava/lang/String;
    sget-object v1, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 144
    .local v1, "title":Ljava/lang/CharSequence;
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v2

    if-eqz v2, :cond_30

    .line 145
    sget-object v2, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 146
    .local v2, "user":Landroid/os/UserHandle;
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 147
    .local v3, "safetySourceId":Ljava/lang/String;
    if-eqz v2, :cond_28

    if-eqz v3, :cond_28

    .line 148
    new-instance v4, Landroid/safetycenter/SafetyCenterEntry$Builder;

    invoke-direct {v4, v0, v1, v2, v3}, Landroid/safetycenter/SafetyCenterEntry$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)V

    .local v4, "builder":Landroid/safetycenter/SafetyCenterEntry$Builder;
    goto :goto_2f

    .line 150
    .end local v4    # "builder":Landroid/safetycenter/SafetyCenterEntry$Builder;
    :cond_28
    new-instance v4, Landroid/safetycenter/SafetyCenterEntry$Builder;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct {v4, v0, v1, v5, v6}, Landroid/safetycenter/SafetyCenterEntry$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;ZLandroid/safetycenter/SafetyCenterEntry-IA;)V

    .line 152
    .end local v2    # "user":Landroid/os/UserHandle;
    .end local v3    # "safetySourceId":Ljava/lang/String;
    .restart local v4    # "builder":Landroid/safetycenter/SafetyCenterEntry$Builder;
    :goto_2f
    goto :goto_36

    .line 153
    .end local v4    # "builder":Landroid/safetycenter/SafetyCenterEntry$Builder;
    :cond_30
    new-instance v2, Landroid/safetycenter/SafetyCenterEntry$Builder;

    invoke-direct {v2, v0, v1}, Landroid/safetycenter/SafetyCenterEntry$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;)V

    move-object v4, v2

    .line 156
    .restart local v4    # "builder":Landroid/safetycenter/SafetyCenterEntry$Builder;
    :goto_36
    sget-object v2, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v4, v2}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setSummary(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v2

    .line 157
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setSeverityLevel(I)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v2

    .line 158
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setSeverityUnspecifiedIconType(I)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v2

    .line 159
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setEnabled(Z)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v2

    sget-object v3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 160
    invoke-virtual {p1, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/PendingIntent;

    invoke-virtual {v2, v3}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v2

    sget-object v3, Landroid/safetycenter/SafetyCenterEntry$IconAction;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 161
    invoke-virtual {p1, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/safetycenter/SafetyCenterEntry$IconAction;

    invoke-virtual {v2, v3}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setIconAction(Landroid/safetycenter/SafetyCenterEntry$IconAction;)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v2

    .line 162
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setHasError(Z)Landroid/safetycenter/SafetyCenterEntry$Builder;

    .line 164
    invoke-virtual {v4}, Landroid/safetycenter/SafetyCenterEntry$Builder;->build()Landroid/safetycenter/SafetyCenterEntry;

    move-result-object v2

    return-object v2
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

    .line 137
    invoke-virtual {p0, p1}, Landroid/safetycenter/SafetyCenterEntry$1;->createFromParcel(Landroid/os/Parcel;)Landroid/safetycenter/SafetyCenterEntry;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/safetycenter/SafetyCenterEntry;
    .registers 3
    .param p1, "size"    # I

    .line 169
    new-array v0, p1, [Landroid/safetycenter/SafetyCenterEntry;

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

    .line 137
    invoke-virtual {p0, p1}, Landroid/safetycenter/SafetyCenterEntry$1;->newArray(I)[Landroid/safetycenter/SafetyCenterEntry;

    move-result-object p1

    return-object p1
.end method
