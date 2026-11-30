.class Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher$1;
.super Ljava/lang/ThreadLocal;
.source "MtkGsmSMSDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ThreadLocal<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher$1;->this$0:Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;

    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected blacklist initialValue()Ljava/lang/Integer;
    .registers 2

    .line 141
    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic whitelist test-api initialValue()Ljava/lang/Object;
    .registers 2

    .line 138
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher$1;->initialValue()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
