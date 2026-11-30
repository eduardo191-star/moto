.class public Landroid/icu/message2/MFDataModel$LiteralExpression;
.super Ljava/lang/Object;
.source "MFDataModel.java"

# interfaces
.implements Landroid/icu/message2/MFDataModel$Expression;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/message2/MFDataModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LiteralExpression"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field public final blacklist annotation:Landroid/icu/message2/MFDataModel$Annotation;

.field public final blacklist arg:Landroid/icu/message2/MFDataModel$Literal;

.field public final blacklist attributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/icu/message2/MFDataModel$Attribute;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Landroid/icu/message2/MFDataModel$Literal;Landroid/icu/message2/MFDataModel$Annotation;Ljava/util/List;)V
    .registers 4
    .param p1, "arg"    # Landroid/icu/message2/MFDataModel$Literal;
    .param p2, "annotation"    # Landroid/icu/message2/MFDataModel$Annotation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/message2/MFDataModel$Literal;",
            "Landroid/icu/message2/MFDataModel$Annotation;",
            "Ljava/util/List<",
            "Landroid/icu/message2/MFDataModel$Attribute;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 273
    .local p3, "attributes":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Attribute;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 274
    iput-object p1, p0, Landroid/icu/message2/MFDataModel$LiteralExpression;->arg:Landroid/icu/message2/MFDataModel$Literal;

    .line 275
    iput-object p2, p0, Landroid/icu/message2/MFDataModel$LiteralExpression;->annotation:Landroid/icu/message2/MFDataModel$Annotation;

    .line 276
    iput-object p3, p0, Landroid/icu/message2/MFDataModel$LiteralExpression;->attributes:Ljava/util/List;

    .line 277
    return-void
.end method
