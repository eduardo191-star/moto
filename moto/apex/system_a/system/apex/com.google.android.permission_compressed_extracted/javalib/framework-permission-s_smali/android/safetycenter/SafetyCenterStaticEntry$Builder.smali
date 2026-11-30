.class public final Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
.super Ljava/lang/Object;
.source "SafetyCenterStaticEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/safetycenter/SafetyCenterStaticEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mPendingIntent:Landroid/app/PendingIntent;

.field private blacklist mSafetySourceId:Ljava/lang/String;

.field private blacklist mSummary:Ljava/lang/CharSequence;

.field private blacklist mTitle:Ljava/lang/CharSequence;

.field private blacklist mUser:Landroid/os/UserHandle;


# direct methods
.method public constructor whitelist <init>(Landroid/safetycenter/SafetyCenterStaticEntry;)V
    .registers 3
    .param p1, "safetyCenterStaticEntry"    # Landroid/safetycenter/SafetyCenterStaticEntry;

    .line 260
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 261
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterStaticEntry;->-$$Nest$fgetmTitle(Landroid/safetycenter/SafetyCenterStaticEntry;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 262
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterStaticEntry;->-$$Nest$fgetmSummary(Landroid/safetycenter/SafetyCenterStaticEntry;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mSummary:Ljava/lang/CharSequence;

    .line 263
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterStaticEntry;->-$$Nest$fgetmPendingIntent(Landroid/safetycenter/SafetyCenterStaticEntry;)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mPendingIntent:Landroid/app/PendingIntent;

    .line 264
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 265
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterStaticEntry;->-$$Nest$fgetmSafetySourceId(Landroid/safetycenter/SafetyCenterStaticEntry;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mSafetySourceId:Ljava/lang/String;

    .line 266
    invoke-static {p1}, Landroid/safetycenter/SafetyCenterStaticEntry;->-$$Nest$fgetmUser(Landroid/safetycenter/SafetyCenterStaticEntry;)Landroid/os/UserHandle;

    move-result-object v0

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mUser:Landroid/os/UserHandle;

    .line 268
    :cond_27
    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/CharSequence;)V
    .registers 3
    .param p1, "title"    # Ljava/lang/CharSequence;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 219
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;-><init>(Ljava/lang/CharSequence;Z)V

    .line 220
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)V
    .registers 5
    .param p1, "title"    # Ljava/lang/CharSequence;
    .param p2, "user"    # Landroid/os/UserHandle;
    .param p3, "safetySourceId"    # Ljava/lang/String;

    .line 251
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 252
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 253
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mUser:Landroid/os/UserHandle;

    .line 254
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mSafetySourceId:Ljava/lang/String;

    .line 255
    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/CharSequence;Z)V
    .registers 5
    .param p1, "title"    # Ljava/lang/CharSequence;
    .param p2, "checkTargetSdk"    # Z

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 230
    if-eqz p2, :cond_1d

    .line 231
    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 232
    const-wide/32 v0, 0x1947258b

    invoke-static {v0, v1}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_1d

    .line 234
    :cond_15
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Deprecated constructor no longer accessible."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 237
    :cond_1d
    :goto_1d
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 238
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/CharSequence;ZLandroid/safetycenter/SafetyCenterStaticEntry-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;-><init>(Ljava/lang/CharSequence;Z)V

    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/safetycenter/SafetyCenterStaticEntry;
    .registers 8

    .line 318
    new-instance v0, Landroid/safetycenter/SafetyCenterStaticEntry;

    iget-object v1, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mTitle:Ljava/lang/CharSequence;

    iget-object v2, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mSummary:Ljava/lang/CharSequence;

    iget-object v3, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mPendingIntent:Landroid/app/PendingIntent;

    iget-object v4, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mSafetySourceId:Ljava/lang/String;

    iget-object v5, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mUser:Landroid/os/UserHandle;

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Landroid/safetycenter/SafetyCenterStaticEntry;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;Ljava/lang/String;Landroid/os/UserHandle;Landroid/safetycenter/SafetyCenterStaticEntry-IA;)V

    return-object v0
.end method

.method public whitelist setPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    .registers 2
    .param p1, "pendingIntent"    # Landroid/app/PendingIntent;

    .line 287
    iput-object p1, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mPendingIntent:Landroid/app/PendingIntent;

    .line 288
    return-object p0
.end method

.method public blacklist setSafetySourceId(Ljava/lang/String;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    .registers 3
    .param p1, "safetySourceId"    # Ljava/lang/String;

    .line 299
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mSafetySourceId:Ljava/lang/String;

    .line 300
    return-object p0
.end method

.method public whitelist setSummary(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    .registers 2
    .param p1, "summary"    # Ljava/lang/CharSequence;

    .line 280
    iput-object p1, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mSummary:Ljava/lang/CharSequence;

    .line 281
    return-object p0
.end method

.method public whitelist setTitle(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    .registers 3
    .param p1, "title"    # Ljava/lang/CharSequence;

    .line 273
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 274
    return-object p0
.end method

.method public blacklist setUser(Landroid/os/UserHandle;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    .registers 3
    .param p1, "user"    # Landroid/os/UserHandle;

    .line 311
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    iput-object v0, p0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->mUser:Landroid/os/UserHandle;

    .line 312
    return-object p0
.end method
