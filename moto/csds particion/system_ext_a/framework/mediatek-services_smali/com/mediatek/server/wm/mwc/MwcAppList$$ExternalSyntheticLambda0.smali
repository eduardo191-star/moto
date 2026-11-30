.class public final synthetic Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mediatek/server/wm/mwc/MwcAppList;

.field public final synthetic f$1:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;


# direct methods
.method public synthetic constructor <init>(Lcom/mediatek/server/wm/mwc/MwcAppList;Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda0;->f$0:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iput-object p2, p0, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda0;->f$1:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda0;->f$0:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda0;->f$1:Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    invoke-static {v0, v1}, Lcom/mediatek/server/wm/mwc/MwcAppList;->$r8$lambda$-chZJ0_vr3kAcZG16s49RWgdqm8(Lcom/mediatek/server/wm/mwc/MwcAppList;Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;)V

    return-void
.end method
