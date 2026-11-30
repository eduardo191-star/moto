.class public Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;
.super Landroid/net/connectivity/android/util/IndentingPrintWriter;
.source "IndentingPrintWriter.java"


# direct methods
.method public constructor <init>(Ljava/io/Writer;Ljava/lang/String;)V
    .registers 4

    const/4 v0, -0x1

    .line 33
    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/android/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;
    .registers 1

    .line 27
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    move-result-object p0

    return-object p0
.end method

.method public decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;
    .registers 1

    .line 62
    invoke-super {p0}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-object p0
.end method

.method public bridge synthetic increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;
    .registers 1

    .line 27
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    move-result-object p0

    return-object p0
.end method

.method public increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;
    .registers 1

    .line 56
    invoke-super {p0}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-object p0
.end method
