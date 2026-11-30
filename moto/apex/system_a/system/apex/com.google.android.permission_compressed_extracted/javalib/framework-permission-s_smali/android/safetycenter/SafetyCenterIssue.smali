.class public final Landroid/safetycenter/SafetyCenterIssue;
.super Ljava/lang/Object;
.source "SafetyCenterIssue.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/safetycenter/SafetyCenterIssue$Action;,
        Landroid/safetycenter/SafetyCenterIssue$Builder;,
        Landroid/safetycenter/SafetyCenterIssue$IssueSeverityLevel;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/safetycenter/SafetyCenterIssue;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist ISSUE_SEVERITY_LEVEL_CRITICAL_WARNING:I = 0x8fc

.field public static final whitelist ISSUE_SEVERITY_LEVEL_OK:I = 0x834

.field public static final whitelist ISSUE_SEVERITY_LEVEL_RECOMMENDATION:I = 0x898


# instance fields
.field private final blacklist mActions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/safetycenter/SafetyCenterIssue$Action;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mAttributionTitle:Ljava/lang/CharSequence;

.field private final blacklist mDismissible:Z

.field private final blacklist mGroupId:Ljava/lang/String;

.field private final blacklist mId:Ljava/lang/String;

.field private final blacklist mIssueTypeId:Ljava/lang/String;

.field private final blacklist mSafetySourceIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSafetySourceIssueId:Ljava/lang/String;

.field private final blacklist mSeverityLevel:I

.field private final blacklist mShouldConfirmDismissal:Z

.field private final blacklist mSubtitle:Ljava/lang/CharSequence;

.field private final blacklist mSummary:Ljava/lang/CharSequence;

.field private final blacklist mTitle:Ljava/lang/CharSequence;

.field private final blacklist mUser:Landroid/os/UserHandle;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmActions(Landroid/safetycenter/SafetyCenterIssue;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mActions:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAttributionTitle(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mAttributionTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDismissible(Landroid/safetycenter/SafetyCenterIssue;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mDismissible:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGroupId(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mGroupId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmId(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIssueTypeId(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mIssueTypeId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSafetySourceIds(Landroid/safetycenter/SafetyCenterIssue;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIds:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSafetySourceIssueId(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIssueId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSeverityLevel(Landroid/safetycenter/SafetyCenterIssue;)I
    .registers 1

    iget p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSeverityLevel:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmShouldConfirmDismissal(Landroid/safetycenter/SafetyCenterIssue;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mShouldConfirmDismissal:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSubtitle(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSubtitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSummary(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSummary:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTitle(Landroid/safetycenter/SafetyCenterIssue;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUser(Landroid/safetycenter/SafetyCenterIssue;)Landroid/os/UserHandle;
    .registers 1

    iget-object p0, p0, Landroid/safetycenter/SafetyCenterIssue;->mUser:Landroid/os/UserHandle;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smvalidateIssueSeverityLevel(I)I
    .registers 1

    invoke-static {p0}, Landroid/safetycenter/SafetyCenterIssue;->validateIssueSeverityLevel(I)I

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 97
    new-instance v0, Landroid/safetycenter/SafetyCenterIssue$1;

    invoke-direct {v0}, Landroid/safetycenter/SafetyCenterIssue$1;-><init>()V

    sput-object v0, Landroid/safetycenter/SafetyCenterIssue;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;IZZLjava/util/List;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/CharSequence;
    .param p3, "subtitle"    # Ljava/lang/CharSequence;
    .param p4, "summary"    # Ljava/lang/CharSequence;
    .param p5, "severityLevel"    # I
    .param p6, "isDismissible"    # Z
    .param p7, "shouldConfirmDismissal"    # Z
    .param p9, "attributionTitle"    # Ljava/lang/CharSequence;
    .param p10, "groupId"    # Ljava/lang/String;
    .param p11, "user"    # Landroid/os/UserHandle;
    .param p13, "issueTypeId"    # Ljava/lang/String;
    .param p14, "safetySourceIssueId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "IZZ",
            "Ljava/util/List<",
            "Landroid/safetycenter/SafetyCenterIssue$Action;",
            ">;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 179
    .local p8, "actions":Ljava/util/List;, "Ljava/util/List<Landroid/safetycenter/SafetyCenterIssue$Action;>;"
    .local p12, "safetySourceIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    iput-object p1, p0, Landroid/safetycenter/SafetyCenterIssue;->mId:Ljava/lang/String;

    .line 181
    iput-object p2, p0, Landroid/safetycenter/SafetyCenterIssue;->mTitle:Ljava/lang/CharSequence;

    .line 182
    iput-object p3, p0, Landroid/safetycenter/SafetyCenterIssue;->mSubtitle:Ljava/lang/CharSequence;

    .line 183
    iput-object p4, p0, Landroid/safetycenter/SafetyCenterIssue;->mSummary:Ljava/lang/CharSequence;

    .line 184
    iput p5, p0, Landroid/safetycenter/SafetyCenterIssue;->mSeverityLevel:I

    .line 185
    iput-boolean p6, p0, Landroid/safetycenter/SafetyCenterIssue;->mDismissible:Z

    .line 186
    iput-boolean p7, p0, Landroid/safetycenter/SafetyCenterIssue;->mShouldConfirmDismissal:Z

    .line 187
    iput-object p8, p0, Landroid/safetycenter/SafetyCenterIssue;->mActions:Ljava/util/List;

    .line 188
    iput-object p9, p0, Landroid/safetycenter/SafetyCenterIssue;->mAttributionTitle:Ljava/lang/CharSequence;

    .line 189
    iput-object p10, p0, Landroid/safetycenter/SafetyCenterIssue;->mGroupId:Ljava/lang/String;

    .line 190
    iput-object p11, p0, Landroid/safetycenter/SafetyCenterIssue;->mUser:Landroid/os/UserHandle;

    .line 191
    iput-object p12, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIds:Ljava/util/Set;

    .line 192
    iput-object p13, p0, Landroid/safetycenter/SafetyCenterIssue;->mIssueTypeId:Ljava/lang/String;

    .line 193
    iput-object p14, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIssueId:Ljava/lang/String;

    .line 194
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;IZZLjava/util/List;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;Landroid/safetycenter/SafetyCenterIssue-IA;)V
    .registers 16

    invoke-direct/range {p0 .. p14}, Landroid/safetycenter/SafetyCenterIssue;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;IZZLjava/util/List;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static blacklist validateIssueSeverityLevel(I)I
    .registers 4
    .param p0, "value"    # I

    .line 1155
    sparse-switch p0, :sswitch_data_1e

    .line 1162
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected IssueSeverityLevel for SafetyCenterIssue: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1159
    :sswitch_1c
    return p0

    nop

    :sswitch_data_1e
    .sparse-switch
        0x834 -> :sswitch_1c
        0x898 -> :sswitch_1c
        0x8fc -> :sswitch_1c
    .end sparse-switch
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 400
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 328
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 329
    :cond_4
    instance-of v1, p1, Landroid/safetycenter/SafetyCenterIssue;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 330
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/safetycenter/SafetyCenterIssue;

    .line 331
    .local v1, "that":Landroid/safetycenter/SafetyCenterIssue;
    iget v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mSeverityLevel:I

    iget v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mSeverityLevel:I

    if-ne v3, v4, :cond_8e

    iget-boolean v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mDismissible:Z

    iget-boolean v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mDismissible:Z

    if-ne v3, v4, :cond_8e

    iget-boolean v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mShouldConfirmDismissal:Z

    iget-boolean v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mShouldConfirmDismissal:Z

    if-ne v3, v4, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mId:Ljava/lang/String;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mId:Ljava/lang/String;

    .line 334
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mTitle:Ljava/lang/CharSequence;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mTitle:Ljava/lang/CharSequence;

    .line 335
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mSubtitle:Ljava/lang/CharSequence;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mSubtitle:Ljava/lang/CharSequence;

    .line 336
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mSummary:Ljava/lang/CharSequence;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mSummary:Ljava/lang/CharSequence;

    .line 337
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mActions:Ljava/util/List;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mActions:Ljava/util/List;

    .line 338
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIds:Ljava/util/Set;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIds:Ljava/util/Set;

    .line 339
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mAttributionTitle:Ljava/lang/CharSequence;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mAttributionTitle:Ljava/lang/CharSequence;

    .line 340
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mGroupId:Ljava/lang/String;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mGroupId:Ljava/lang/String;

    .line 341
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mUser:Landroid/os/UserHandle;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mUser:Landroid/os/UserHandle;

    .line 342
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mIssueTypeId:Ljava/lang/String;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mIssueTypeId:Ljava/lang/String;

    .line 343
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIssueId:Ljava/lang/String;

    iget-object v4, v1, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIssueId:Ljava/lang/String;

    .line 344
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8e

    goto :goto_8f

    :cond_8e
    move v0, v2

    .line 331
    :goto_8f
    return v0
.end method

.method public whitelist getActions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/safetycenter/SafetyCenterIssue$Action;",
            ">;"
        }
    .end annotation

    .line 268
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mActions:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getAttributionTitle()Ljava/lang/CharSequence;
    .registers 3

    .line 237
    invoke-static {}, Landroid/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 241
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mAttributionTitle:Ljava/lang/CharSequence;

    return-object v0

    .line 238
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Method not supported on versions lower than UPSIDE_DOWN_CAKE"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getGroupId()Ljava/lang/String;
    .registers 3

    .line 284
    invoke-static {}, Landroid/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 288
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mGroupId:Ljava/lang/String;

    return-object v0

    .line 285
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Method not supported on versions lower than UPSIDE_DOWN_CAKE"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getId()Ljava/lang/String;
    .registers 2

    .line 202
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mId:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getIssueTypeId()Ljava/lang/String;
    .registers 2

    .line 309
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mIssueTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSafetySourceIds()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 302
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIds:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getSafetySourceIssueId()Ljava/lang/String;
    .registers 2

    .line 323
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIssueId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getSeverityLevel()I
    .registers 2

    .line 247
    iget v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSeverityLevel:I

    return v0
.end method

.method public whitelist getSubtitle()Ljava/lang/CharSequence;
    .registers 2

    .line 214
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSubtitle:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public whitelist getSummary()Ljava/lang/CharSequence;
    .registers 2

    .line 220
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSummary:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public whitelist getTitle()Ljava/lang/CharSequence;
    .registers 2

    .line 208
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mTitle:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public blacklist getUser()Landroid/os/UserHandle;
    .registers 2

    .line 295
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mUser:Landroid/os/UserHandle;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 15

    .line 349
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mId:Ljava/lang/String;

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mTitle:Ljava/lang/CharSequence;

    iget-object v2, p0, Landroid/safetycenter/SafetyCenterIssue;->mSubtitle:Ljava/lang/CharSequence;

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mSummary:Ljava/lang/CharSequence;

    iget v4, p0, Landroid/safetycenter/SafetyCenterIssue;->mSeverityLevel:I

    .line 354
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-boolean v5, p0, Landroid/safetycenter/SafetyCenterIssue;->mDismissible:Z

    .line 355
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget-boolean v6, p0, Landroid/safetycenter/SafetyCenterIssue;->mShouldConfirmDismissal:Z

    .line 356
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget-object v7, p0, Landroid/safetycenter/SafetyCenterIssue;->mActions:Ljava/util/List;

    iget-object v8, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIds:Ljava/util/Set;

    iget-object v9, p0, Landroid/safetycenter/SafetyCenterIssue;->mAttributionTitle:Ljava/lang/CharSequence;

    iget-object v10, p0, Landroid/safetycenter/SafetyCenterIssue;->mGroupId:Ljava/lang/String;

    iget-object v11, p0, Landroid/safetycenter/SafetyCenterIssue;->mUser:Landroid/os/UserHandle;

    iget-object v12, p0, Landroid/safetycenter/SafetyCenterIssue;->mIssueTypeId:Ljava/lang/String;

    iget-object v13, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIssueId:Ljava/lang/String;

    filled-new-array/range {v0 .. v13}, [Ljava/lang/Object;

    move-result-object v0

    .line 349
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist isDismissible()Z
    .registers 2

    .line 252
    iget-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mDismissible:Z

    return v0
.end method

.method public whitelist shouldConfirmDismissal()Z
    .registers 2

    .line 257
    iget-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mShouldConfirmDismissal:Z

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 5

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SafetyCenterIssue{mId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTitle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSubtitle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mSubtitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSummary="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mSummary:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSeverityLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mSeverityLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDismissible="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mDismissible:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mConfirmDismissal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mShouldConfirmDismissal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mActions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mActions:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAttributionTitle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mAttributionTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mGroupId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mGroupId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 389
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_9b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", mUser="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_9c

    :cond_9b
    move-object v1, v2

    :goto_9c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 390
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v1

    if-eqz v1, :cond_bc

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", mSafetySourceIds="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIds:Ljava/util/Set;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_bd

    :cond_bc
    move-object v1, v2

    :goto_bd
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 391
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v1

    if-eqz v1, :cond_dd

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", mIssueTypeId="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterIssue;->mIssueTypeId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_de

    :cond_dd
    move-object v1, v2

    :goto_de
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 392
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v1

    if-eqz v1, :cond_fe

    .line 393
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ", mSafetySourceIssueId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIssueId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_ff

    .line 394
    :cond_fe
    nop

    :goto_ff
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 368
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 405
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 406
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mTitle:Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    .line 407
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSubtitle:Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    .line 408
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSummary:Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    .line 409
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 410
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mUser:Landroid/os/UserHandle;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 411
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIds:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 412
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mIssueTypeId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 413
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSafetySourceIssueId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 415
    :cond_33
    iget v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mSeverityLevel:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 416
    iget-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mDismissible:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 417
    iget-boolean v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mShouldConfirmDismissal:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 418
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mActions:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 419
    invoke-static {}, Landroid/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 420
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mAttributionTitle:Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    .line 421
    iget-object v0, p0, Landroid/safetycenter/SafetyCenterIssue;->mGroupId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 423
    :cond_57
    return-void
.end method
