.class Lcom/mediatek/internal/os/PolicySelector$BoostMode;
.super Ljava/lang/Object;
.source "PolicySelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/os/PolicySelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BoostMode"
.end annotation


# static fields
.field public static final blacklist ALWAYS_ON:I = 0x1

.field public static final blacklist BLACKLIST:I = 0x3

.field public static final blacklist CUSTOM:I = 0x4

.field public static final blacklist DISABLED:I = 0x0

.field public static final blacklist WHITELIST:I = 0x2


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/os/PolicySelector;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/os/PolicySelector;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 21
    iput-object p1, p0, Lcom/mediatek/internal/os/PolicySelector$BoostMode;->this$0:Lcom/mediatek/internal/os/PolicySelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
