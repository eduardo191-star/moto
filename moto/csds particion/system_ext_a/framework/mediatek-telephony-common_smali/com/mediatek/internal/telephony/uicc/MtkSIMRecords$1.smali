.class Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$1;
.super Ljava/lang/Object;
.source "MtkSIMRecords.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->dispose()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 292
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 2

    .line 295
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$fgetmPhone(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyCallForwardingIndicator()V

    .line 296
    return-void
.end method
