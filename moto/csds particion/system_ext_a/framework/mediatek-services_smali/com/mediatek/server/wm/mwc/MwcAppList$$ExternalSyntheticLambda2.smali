.class public final synthetic Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mediatek/server/wm/mwc/MwcAppList;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/mediatek/server/wm/mwc/MwcAppList;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda2;->f$0:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iput-object p2, p0, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda2;->f$0:Lcom/mediatek/server/wm/mwc/MwcAppList;

    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda2;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/mediatek/server/wm/mwc/MwcAppList;->$r8$lambda$a3E6Zie6mQiJXYR6RrfrZ4dPED8(Lcom/mediatek/server/wm/mwc/MwcAppList;Ljava/lang/String;I)V

    return-void
.end method
