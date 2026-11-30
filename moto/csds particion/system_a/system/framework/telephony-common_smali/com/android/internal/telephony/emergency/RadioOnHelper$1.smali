.class Lcom/android/internal/telephony/emergency/RadioOnHelper$1;
.super Lcom/android/internal/telephony/IIntegerConsumer$Stub;
.source "RadioOnHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/internal/telephony/emergency/RadioOnHelper;->powerOffSatellite(Lcom/android/internal/telephony/Phone;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/emergency/RadioOnHelper;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/emergency/RadioOnHelper;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 179
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnHelper;

    invoke-direct {p0}, Lcom/android/internal/telephony/IIntegerConsumer$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist accept(I)V
    .registers 2

    .line 0
    return-void
.end method
