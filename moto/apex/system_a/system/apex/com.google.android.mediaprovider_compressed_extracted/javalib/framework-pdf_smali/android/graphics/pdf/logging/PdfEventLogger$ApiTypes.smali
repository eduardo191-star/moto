.class public final Landroid/graphics/pdf/logging/PdfEventLogger$ApiTypes;
.super Ljava/lang/Object;
.source "PdfEventLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/graphics/pdf/logging/PdfEventLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ApiTypes"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/graphics/pdf/logging/PdfEventLogger$ApiTypes$ApiType;
    }
.end annotation


# static fields
.field public static final blacklist FREE_TEXT_ANNOTATION:I = 0x5

.field public static final blacklist HIGHLIGHT_ANNOTATION:I = 0x6

.field public static final blacklist IMAGE_PAGE_OBJECT:I = 0x3

.field public static final blacklist PATH_PAGE_OBJECT:I = 0x4

.field public static final blacklist SELECT_CONTENT:I = 0x1

.field public static final blacklist STAMP_ANNOTATION:I = 0x7

.field public static final blacklist TEXT_PAGE_OBJECT:I = 0x2

.field public static final blacklist UNKNOWN:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
