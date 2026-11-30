.class public final Landroid/graphics/pdf/logging/PdfEventLogger$OperationTypes;
.super Ljava/lang/Object;
.source "PdfEventLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/graphics/pdf/logging/PdfEventLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OperationTypes"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/graphics/pdf/logging/PdfEventLogger$OperationTypes$OperationType;
    }
.end annotation


# static fields
.field public static final blacklist ADD:I = 0x1

.field public static final blacklist GET:I = 0x4

.field public static final blacklist GET_TOP_PAGE_OBJECT_AT_POSITION:I = 0x5

.field public static final blacklist REMOVE:I = 0x2

.field public static final blacklist UNKNOWN:I = 0x0

.field public static final blacklist UPDATE:I = 0x3


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
