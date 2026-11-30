.class Lcom/mediatek/internal/telephony/phb/MtkIccProvider$PhbReadyRunnable;
.super Ljava/lang/Object;
.source "MtkIccProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/phb/MtkIccProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PhbReadyRunnable"
.end annotation


# instance fields
.field blacklist mSubId:I

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/phb/MtkIccProvider;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;I)V
    .registers 3
    .param p2, "subId"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1054
    iput-object p1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$PhbReadyRunnable;->this$0:Lcom/mediatek/internal/telephony/phb/MtkIccProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1055
    iput p2, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$PhbReadyRunnable;->mSubId:I

    .line 1056
    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 1060
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$PhbReadyRunnable;->this$0:Lcom/mediatek/internal/telephony/phb/MtkIccProvider;

    const/16 v1, 0x6f3b

    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$PhbReadyRunnable;->mSubId:I

    invoke-static {v0, v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->-$$Nest$mloadFromEf(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;II)Landroid/database/MatrixCursor;

    .line 1061
    return-void
.end method
