.class Landroid/safetycenter/SafetyCenterStaticEntry$1;
.super Ljava/lang/Object;
.source "SafetyCenterStaticEntry.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/safetycenter/SafetyCenterStaticEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/safetycenter/SafetyCenterStaticEntry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/safetycenter/SafetyCenterStaticEntry;
    .registers 8
    .param p1, "in"    # Landroid/os/Parcel;

    .line 57
    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 58
    .local v0, "title":Ljava/lang/CharSequence;
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 60
    .local v1, "safetySourceId":Ljava/lang/String;
    sget-object v2, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 61
    .local v2, "user":Landroid/os/UserHandle;
    if-eqz v1, :cond_25

    if-nez v2, :cond_1f

    goto :goto_25

    .line 66
    :cond_1f
    new-instance v3, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    invoke-direct {v3, v0, v2, v1}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;-><init>(Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)V

    .local v3, "builder":Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    goto :goto_2c

    .line 62
    .end local v3    # "builder":Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    :cond_25
    :goto_25
    new-instance v3, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v3, v0, v4, v5}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;-><init>(Ljava/lang/CharSequence;ZLandroid/safetycenter/SafetyCenterStaticEntry-IA;)V

    .line 70
    .end local v1    # "safetySourceId":Ljava/lang/String;
    .end local v2    # "user":Landroid/os/UserHandle;
    .restart local v3    # "builder":Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    :goto_2c
    goto :goto_33

    .line 71
    .end local v3    # "builder":Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    :cond_2d
    new-instance v1, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    invoke-direct {v1, v0}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;-><init>(Ljava/lang/CharSequence;)V

    move-object v3, v1

    .line 73
    .restart local v3    # "builder":Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    :goto_33
    sget-object v1, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v3, v1}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->setSummary(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    move-result-object v1

    sget-object v2, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 74
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/PendingIntent;

    invoke-virtual {v1, v2}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->setPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    move-result-object v1

    .line 75
    invoke-virtual {v1}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->build()Landroid/safetycenter/SafetyCenterStaticEntry;

    move-result-object v1

    .line 73
    return-object v1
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

    .line 53
    invoke-virtual {p0, p1}, Landroid/safetycenter/SafetyCenterStaticEntry$1;->createFromParcel(Landroid/os/Parcel;)Landroid/safetycenter/SafetyCenterStaticEntry;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/safetycenter/SafetyCenterStaticEntry;
    .registers 3
    .param p1, "size"    # I

    .line 80
    new-array v0, p1, [Landroid/safetycenter/SafetyCenterStaticEntry;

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

    .line 53
    invoke-virtual {p0, p1}, Landroid/safetycenter/SafetyCenterStaticEntry$1;->newArray(I)[Landroid/safetycenter/SafetyCenterStaticEntry;

    move-result-object p1

    return-object p1
.end method
