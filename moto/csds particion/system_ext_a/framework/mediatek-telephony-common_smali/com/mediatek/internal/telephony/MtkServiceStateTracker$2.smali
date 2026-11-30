.class Lcom/mediatek/internal/telephony/MtkServiceStateTracker$2;
.super Ljava/lang/Object;
.source "MtkServiceStateTracker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->updateLocatedPlmn(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

.field final synthetic blacklist val$old_plmn:Ljava/lang/String;

.field final synthetic blacklist val$plmn:Ljava/lang/String;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1304
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$2;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$2;->val$old_plmn:Ljava/lang/String;

    iput-object p3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$2;->val$plmn:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 1306
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$2;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$2;->val$old_plmn:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$2;->val$plmn:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$mbroadcastLocatedPlmnChanged(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Ljava/lang/String;Ljava/lang/String;)V

    .line 1307
    return-void
.end method
