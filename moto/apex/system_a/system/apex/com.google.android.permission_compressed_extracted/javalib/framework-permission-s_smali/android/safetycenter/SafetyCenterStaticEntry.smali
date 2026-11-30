.class public final Landroid/safetycenter/SafetyCenterStaticEntry;
.super Ljava/lang/Object;
.source "SafetyCenterStaticEntry.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/safetycenter/SafetyCenterStaticEntry;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mPendingIntent:Landroid/app/PendingIntent;

.field private final blacklist mSafetySourceId:Ljava/lang/String;

.field private final blacklist mSummary:Ljava/lang/CharSequence;

.field private final blacklist mTitle:Ljava/lang/CharSequence;

.field private final blacklist mUser:Landroid/os/UserHandle;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmPendingIntent(Landroid/safetycenter/SafetyCenterStaticEntry;)Landroid/app/PendingIntent;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mPendingIntent:Landroid/app/PendingIntent;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSafetySourceId(Landroid/safetycenter/SafetyCenterStaticEntry;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSafetySourceId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSummary(Landroid/safetycenter/SafetyCenterStaticEntry;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSummary:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTitle(Landroid/safetycenter/SafetyCenterStaticEntry;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUser(Landroid/safetycenter/SafetyCenterStaticEntry;)Landroid/os/UserHandle;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mUser:Landroid/os/UserHandle;

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 52
    new-instance v0, Landroid/safetycenter/SafetyCenterStaticEntry$1;

    invoke-direct {v0}, Landroid/safetycenter/SafetyCenterStaticEntry$1;-><init>()V

    sput-object v0, Landroid/safetycenter/SafetyCenterStaticEntry;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;Ljava/lang/String;Landroid/os/UserHandle;)V
    .registers 6
    .param p1, "title"    # Ljava/lang/CharSequence;
    .param p2, "summary"    # Ljava/lang/CharSequence;
    .param p3, "pendingIntent"    # Landroid/app/PendingIntent;
    .param p4, "safetySourceId"    # Ljava/lang/String;
    .param p5, "user"    # Landroid/os/UserHandle;

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mTitle:Ljava/lang/CharSequence;

    .line 97
    iput-object p2, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSummary:Ljava/lang/CharSequence;

    .line 98
    iput-object p3, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mPendingIntent:Landroid/app/PendingIntent;

    .line 99
    iput-object p4, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSafetySourceId:Ljava/lang/String;

    .line 100
    iput-object p5, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mUser:Landroid/os/UserHandle;

    .line 101
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;Ljava/lang/String;Landroid/os/UserHandle;Landroid/safetycenter/SafetyCenterStaticEntry-IA;)V
    .registers 7

    invoke-direct/range {p0 .. p5}, Landroid/safetycenter/SafetyCenterStaticEntry;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;Ljava/lang/String;Landroid/os/UserHandle;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 184
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 153
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 154
    :cond_4
    instance-of v1, p1, Landroid/safetycenter/SafetyCenterStaticEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 155
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/safetycenter/SafetyCenterStaticEntry;

    .line 156
    .local v1, "that":Landroid/safetycenter/SafetyCenterStaticEntry;
    iget-object v3, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mTitle:Ljava/lang/CharSequence;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterStaticEntry;->mTitle:Ljava/lang/CharSequence;

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_40

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSummary:Ljava/lang/CharSequence;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterStaticEntry;->mSummary:Ljava/lang/CharSequence;

    .line 157
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_40

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mPendingIntent:Landroid/app/PendingIntent;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterStaticEntry;->mPendingIntent:Landroid/app/PendingIntent;

    .line 158
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSafetySourceId:Ljava/lang/String;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterStaticEntry;->mSafetySourceId:Ljava/lang/String;

    .line 159
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mUser:Landroid/os/UserHandle;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterStaticEntry;->mUser:Landroid/os/UserHandle;

    .line 160
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    goto :goto_41

    :cond_40
    move v0, v2

    .line 156
    :goto_41
    return v0
.end method

.method public whitelist getPendingIntent()Landroid/app/PendingIntent;
    .registers 2

    .line 124
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mPendingIntent:Landroid/app/PendingIntent;

    return-object v0
.end method

.method public blacklist getSafetySourceId()Ljava/lang/String;
    .registers 2

    .line 136
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSafetySourceId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getSummary()Ljava/lang/CharSequence;
    .registers 2

    .line 115
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSummary:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public whitelist getTitle()Ljava/lang/CharSequence;
    .registers 2

    .line 106
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mTitle:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public blacklist getUser()Landroid/os/UserHandle;
    .registers 2

    .line 148
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mUser:Landroid/os/UserHandle;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 165
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mTitle:Ljava/lang/CharSequence;

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSummary:Ljava/lang/CharSequence;

    iget-object v2, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mPendingIntent:Landroid/app/PendingIntent;

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSafetySourceId:Ljava/lang/String;

    iget-object v4, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mUser:Landroid/os/UserHandle;

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 5

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SafetyCenterStaticEntry{mTitle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSummary="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSummary:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPendingIntent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mPendingIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 177
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_47

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", mSafetySourceId="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSafetySourceId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_48

    :cond_47
    move-object v1, v2

    :goto_48
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 178
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v1

    if-eqz v1, :cond_67

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ", mUser="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_67
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 170
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 189
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mTitle:Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    .line 190
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 191
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSafetySourceId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 192
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mUser:Landroid/os/UserHandle;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 194
    :cond_15
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mSummary:Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    .line 195
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry;->mPendingIntent:Landroid/app/PendingIntent;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 196
    return-void
.end method
