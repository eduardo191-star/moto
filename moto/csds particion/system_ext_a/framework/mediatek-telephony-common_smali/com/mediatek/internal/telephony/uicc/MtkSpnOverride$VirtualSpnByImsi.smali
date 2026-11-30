.class public Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;
.super Ljava/lang/Object;
.source "MtkSpnOverride.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "VirtualSpnByImsi"
.end annotation


# instance fields
.field public blacklist name:Ljava/lang/String;

.field public blacklist pattern:Ljava/lang/String;

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;
    .param p2, "pattern"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    iput-object p2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;->pattern:Ljava/lang/String;

    .line 107
    iput-object p3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;->name:Ljava/lang/String;

    .line 108
    return-void
.end method
