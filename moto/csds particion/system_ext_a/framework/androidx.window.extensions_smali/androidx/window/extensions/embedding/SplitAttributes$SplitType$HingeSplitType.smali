.class public final Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;
.super Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
.source "SplitAttributes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HingeSplitType"
.end annotation


# instance fields
.field private final mFallbackSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;


# direct methods
.method public constructor <init>(Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)V
    .registers 4
    .param p1, "fallbackSplitType"    # Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hinge, fallbackType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;-><init>(Ljava/lang/String;)V

    .line 233
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;->mFallbackSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 234
    return-void
.end method


# virtual methods
.method public getFallbackSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    .registers 2

    .line 242
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;->mFallbackSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    return-object v0
.end method
