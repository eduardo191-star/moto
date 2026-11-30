.class public abstract Lcom/android/server/art/Utils$InitProfileResult;
.super Ljava/lang/Object;
.source "Utils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/Utils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "InitProfileResult"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 649
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static create(Lcom/android/server/art/ProfilePath;ZLjava/util/List;)Lcom/android/server/art/Utils$InitProfileResult;
    .registers 4

    .line 652
    new-instance v0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;

    .line 653
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;-><init>(Lcom/android/server/art/ProfilePath;ZLjava/util/List;)V

    return-object v0
.end method


# virtual methods
.method abstract externalProfileErrors()Ljava/util/List;
.end method

.method abstract isOtherReadable()Z
.end method

.method abstract profile()Lcom/android/server/art/ProfilePath;
.end method
