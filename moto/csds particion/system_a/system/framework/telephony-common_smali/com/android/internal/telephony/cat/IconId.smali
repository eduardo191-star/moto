.class public Lcom/android/internal/telephony/cat/IconId;
.super Lcom/android/internal/telephony/cat/ValueObject;
.source "IconId.java"


# instance fields
.field public greylist-max-r recordNumber:I
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation
.end field

.field public blacklist selfExplanatory:Z


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Lcom/android/internal/telephony/cat/ValueObject;-><init>()V

    return-void
.end method
