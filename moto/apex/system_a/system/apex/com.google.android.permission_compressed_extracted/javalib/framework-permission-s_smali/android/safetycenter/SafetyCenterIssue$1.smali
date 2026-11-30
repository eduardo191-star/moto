.class Landroid/safetycenter/SafetyCenterIssue$1;
.super Ljava/lang/Object;
.source "SafetyCenterIssue.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/safetycenter/SafetyCenterIssue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/safetycenter/SafetyCenterIssue;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/safetycenter/SafetyCenterIssue;
    .registers 13
    .param p1, "in"    # Landroid/os/Parcel;

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 104
    .local v1, "id":Ljava/lang/String;
    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    .line 105
    .local v2, "title":Ljava/lang/CharSequence;
    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/CharSequence;

    .line 106
    .local v8, "subtitle":Ljava/lang/CharSequence;
    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    .line 108
    .local v3, "summary":Ljava/lang/CharSequence;
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 109
    sget-object v0, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/os/UserHandle;

    .line 110
    .local v4, "user":Landroid/os/UserHandle;
    new-instance v5, Landroid/util/ArraySet;

    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-direct {v5, v0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 111
    .local v5, "safetySourceIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 112
    .local v6, "issueTypeId":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 113
    .local v7, "safetySourceIssueId":Ljava/lang/String;
    if-eqz v4, :cond_4f

    if-eqz v6, :cond_4f

    if-eqz v7, :cond_4f

    .line 114
    new-instance v0, Landroid/safetycenter/SafetyCenterIssue$Builder;

    invoke-direct/range {v0 .. v7}, Landroid/safetycenter/SafetyCenterIssue$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    move-object v9, v6

    move-object v10, v7

    move-object v6, v4

    move-object v7, v5

    .end local v4    # "user":Landroid/os/UserHandle;
    .end local v5    # "safetySourceIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v0, "builder":Landroid/safetycenter/SafetyCenterIssue$Builder;
    .local v6, "user":Landroid/os/UserHandle;
    .local v7, "safetySourceIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v9, "issueTypeId":Ljava/lang/String;
    .local v10, "safetySourceIssueId":Ljava/lang/String;
    goto :goto_5a

    .line 113
    .end local v0    # "builder":Landroid/safetycenter/SafetyCenterIssue$Builder;
    .end local v9    # "issueTypeId":Ljava/lang/String;
    .end local v10    # "safetySourceIssueId":Ljava/lang/String;
    .restart local v4    # "user":Landroid/os/UserHandle;
    .restart local v5    # "safetySourceIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v6, "issueTypeId":Ljava/lang/String;
    .local v7, "safetySourceIssueId":Ljava/lang/String;
    :cond_4f
    move-object v9, v6

    move-object v10, v7

    move-object v6, v4

    move-object v7, v5

    .line 124
    .end local v4    # "user":Landroid/os/UserHandle;
    .end local v5    # "safetySourceIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v6, "user":Landroid/os/UserHandle;
    .local v7, "safetySourceIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v9    # "issueTypeId":Ljava/lang/String;
    .restart local v10    # "safetySourceIssueId":Ljava/lang/String;
    new-instance v0, Landroid/safetycenter/SafetyCenterIssue$Builder;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Landroid/safetycenter/SafetyCenterIssue$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLandroid/safetycenter/SafetyCenterIssue-IA;)V

    .line 126
    .end local v6    # "user":Landroid/os/UserHandle;
    .end local v7    # "safetySourceIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v9    # "issueTypeId":Ljava/lang/String;
    .end local v10    # "safetySourceIssueId":Ljava/lang/String;
    .restart local v0    # "builder":Landroid/safetycenter/SafetyCenterIssue$Builder;
    :goto_5a
    goto :goto_60

    .line 127
    .end local v0    # "builder":Landroid/safetycenter/SafetyCenterIssue$Builder;
    :cond_5b
    new-instance v0, Landroid/safetycenter/SafetyCenterIssue$Builder;

    invoke-direct {v0, v1, v2, v3}, Landroid/safetycenter/SafetyCenterIssue$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 130
    .restart local v0    # "builder":Landroid/safetycenter/SafetyCenterIssue$Builder;
    :goto_60
    invoke-virtual {v0, v8}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterIssue$Builder;

    move-result-object v4

    .line 131
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setSeverityLevel(I)Landroid/safetycenter/SafetyCenterIssue$Builder;

    move-result-object v4

    .line 132
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setDismissible(Z)Landroid/safetycenter/SafetyCenterIssue$Builder;

    move-result-object v4

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setShouldConfirmDismissal(Z)Landroid/safetycenter/SafetyCenterIssue$Builder;

    move-result-object v4

    sget-object v5, Landroid/safetycenter/SafetyCenterIssue$Action;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 134
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setActions(Ljava/util/List;)Landroid/safetycenter/SafetyCenterIssue$Builder;

    .line 135
    invoke-static {}, Landroid/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v4

    if-eqz v4, :cond_9d

    .line 136
    sget-object v4, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    .line 137
    invoke-interface {v4, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    .line 136
    invoke-virtual {v0, v4}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setAttributionTitle(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterIssue$Builder;

    .line 138
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setGroupId(Ljava/lang/String;)Landroid/safetycenter/SafetyCenterIssue$Builder;

    .line 141
    :cond_9d
    invoke-virtual {v0}, Landroid/safetycenter/SafetyCenterIssue$Builder;->build()Landroid/safetycenter/SafetyCenterIssue;

    move-result-object v4

    return-object v4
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

    .line 98
    invoke-virtual {p0, p1}, Landroid/safetycenter/SafetyCenterIssue$1;->createFromParcel(Landroid/os/Parcel;)Landroid/safetycenter/SafetyCenterIssue;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/safetycenter/SafetyCenterIssue;
    .registers 3
    .param p1, "size"    # I

    .line 146
    new-array v0, p1, [Landroid/safetycenter/SafetyCenterIssue;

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

    .line 98
    invoke-virtual {p0, p1}, Landroid/safetycenter/SafetyCenterIssue$1;->newArray(I)[Landroid/safetycenter/SafetyCenterIssue;

    move-result-object p1

    return-object p1
.end method
