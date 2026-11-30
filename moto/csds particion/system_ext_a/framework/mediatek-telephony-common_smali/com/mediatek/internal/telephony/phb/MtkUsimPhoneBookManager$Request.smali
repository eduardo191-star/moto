.class public final Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;
.super Ljava/lang/Object;
.source "MtkUsimPhoneBookManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Request"
.end annotation


# instance fields
.field public blacklist mResult:Ljava/lang/Object;

.field public blacklist mStatus:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;->mStatus:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 173
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;->mResult:Ljava/lang/Object;

    return-void
.end method
