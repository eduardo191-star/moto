.class public final Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;
.super Ljava/lang/Object;
.source "PersistedSafetyCenterIssue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mDismissCount:I

.field private mDismissedAt:Ljava/time/Instant;

.field private mFirstSeenAt:Ljava/time/Instant;

.field private mKey:Ljava/lang/String;

.field private mNotificationDismissedAt:Ljava/time/Instant;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 121
    iput v0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mDismissCount:I

    return-void
.end method


# virtual methods
.method public build()Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;
    .registers 10

    .line 166
    iget-object v0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mKey:Ljava/lang/String;

    const-string v1, "key"

    invoke-static {v0, v1}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->-$$Nest$smvalidateRequiredAttribute(Ljava/lang/Object;Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mFirstSeenAt:Ljava/time/Instant;

    const-string v1, "firstSeenAt"

    invoke-static {v0, v1}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->-$$Nest$smvalidateRequiredAttribute(Ljava/lang/Object;Ljava/lang/String;)V

    .line 169
    iget-object v5, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mDismissedAt:Ljava/time/Instant;

    if-eqz v5, :cond_1f

    iget v0, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mDismissCount:I

    if-eqz v0, :cond_17

    goto :goto_1f

    .line 170
    :cond_17
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "dismissCount cannot be 0 if dismissedAt is present"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 173
    :cond_1f
    :goto_1f
    iget v6, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mDismissCount:I

    if-lez v6, :cond_2e

    if-eqz v5, :cond_26

    goto :goto_2e

    .line 174
    :cond_26
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "dismissedAt must be present if dismissCount is greater than 0"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 178
    :cond_2e
    :goto_2e
    new-instance v2, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;

    iget-object v3, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mKey:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mFirstSeenAt:Ljava/time/Instant;

    iget-object v7, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mNotificationDismissedAt:Ljava/time/Instant;

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;-><init>(Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;ILjava/time/Instant;Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue-IA;)V

    return-object v2
.end method

.method public setDismissCount(I)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;
    .registers 2

    if-ltz p1, :cond_5

    .line 150
    iput p1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mDismissCount:I

    return-object p0

    .line 148
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Dismiss count cannot be negative"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setDismissedAt(Ljava/time/Instant;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;
    .registers 2

    .line 141
    iput-object p1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mDismissedAt:Ljava/time/Instant;

    return-object p0
.end method

.method public setFirstSeenAt(Ljava/time/Instant;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;
    .registers 2

    .line 135
    iput-object p1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mFirstSeenAt:Ljava/time/Instant;

    return-object p0
.end method

.method public setKey(Ljava/lang/String;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;
    .registers 2

    .line 129
    iput-object p1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mKey:Ljava/lang/String;

    return-object p0
.end method

.method public setNotificationDismissedAt(Ljava/time/Instant;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;
    .registers 2

    .line 156
    iput-object p1, p0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->mNotificationDismissedAt:Ljava/time/Instant;

    return-object p0
.end method
