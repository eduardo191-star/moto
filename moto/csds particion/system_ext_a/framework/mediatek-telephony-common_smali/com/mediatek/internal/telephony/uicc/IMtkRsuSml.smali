.class public abstract Lcom/mediatek/internal/telephony/uicc/IMtkRsuSml;
.super Ljava/lang/Object;
.source "IMtkRsuSml.java"


# static fields
.field protected static final blacklist SIMLOCK_ERROR:I = 0x1

.field protected static final blacklist SIMLOCK_SUCCESS:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "IMtkRsuSml"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[RSU-SIMLOCK] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "IMtkRsuSml"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    return-void
.end method


# virtual methods
.method public blacklist remoteSimlockGetSimlockStatusEx(Ljava/lang/Object;)I
    .registers 3
    .param p1, "cb"    # Ljava/lang/Object;

    .line 27
    const-string v0, "default remoteSimlockGetSimlockStatusEx, user should override this API"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/IMtkRsuSml;->loge(Ljava/lang/String;)V

    .line 28
    const/4 v0, 0x1

    return v0
.end method
