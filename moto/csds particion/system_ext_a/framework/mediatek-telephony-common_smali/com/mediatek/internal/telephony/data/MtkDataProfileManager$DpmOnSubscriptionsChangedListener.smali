.class Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "MtkDataProfileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DpmOnSubscriptionsChangedListener"
.end annotation


# instance fields
.field private final blacklist mCurrentSubId:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 141
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    .line 142
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, -0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;->mCurrentSubId:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    return-void
.end method


# virtual methods
.method public whitelist onSubscriptionsChanged()V
    .registers 5

    .line 147
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    # getter for: Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->access$000(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 148
    .local v0, "subId":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSubscriptionsChanged: subId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", mPreviousSubId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;->mCurrentSubId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Ljava/lang/String;)V

    .line 150
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 151
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;->mCurrentSubId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    move-result v1

    if-eq v1, v0, :cond_54

    .line 152
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$monSubIdReady(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    goto :goto_54

    .line 154
    :cond_42
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;->mCurrentSubId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v1

    if-eqz v1, :cond_54

    .line 155
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;->mCurrentSubId:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 157
    :cond_54
    :goto_54
    return-void
.end method
