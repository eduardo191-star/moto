.class public Lcom/android/internal/widget/remotecompose/core/operations/RootContentDescription$Companion;
.super Ljava/lang/Object;
.source "RootContentDescription.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/CompanionOperation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/widget/remotecompose/core/operations/RootContentDescription;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Companion"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/internal/widget/remotecompose/core/operations/RootContentDescription$Companion-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/operations/RootContentDescription$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;I)V
    .registers 4
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .param p2, "contentDescription"    # I

    .line 78
    const/16 v0, 0x67

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->start(I)V

    .line 79
    invoke-virtual {p1, p2}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 80
    return-void
.end method

.method public blacklist id()I
    .registers 2

    .line 74
    const/16 v0, 0x67

    return v0
.end method

.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 69
    const-string v0, "RootContentDescription"

    return-object v0
.end method

.method public blacklist read(Lcom/android/internal/widget/remotecompose/core/WireBuffer;Ljava/util/List;)V
    .registers 5
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/widget/remotecompose/core/WireBuffer;",
            "Ljava/util/List<",
            "Lcom/android/internal/widget/remotecompose/core/Operation;",
            ">;)V"
        }
    .end annotation

    .line 84
    .local p2, "operations":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v0

    .line 85
    .local v0, "contentDescription":I
    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/RootContentDescription;

    invoke-direct {v1, v0}, Lcom/android/internal/widget/remotecompose/core/operations/RootContentDescription;-><init>(I)V

    .line 86
    .local v1, "header":Lcom/android/internal/widget/remotecompose/core/operations/RootContentDescription;
    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    return-void
.end method
