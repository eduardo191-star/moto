.class public Landroid/icu/message2/MFDataModel$UnsupportedStatement;
.super Ljava/lang/Object;
.source "MFDataModel.java"

# interfaces
.implements Landroid/icu/message2/MFDataModel$Declaration;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/message2/MFDataModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnsupportedStatement"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field public final blacklist body:Ljava/lang/String;

.field public final blacklist expressions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/icu/message2/MFDataModel$Expression;",
            ">;"
        }
    .end annotation
.end field

.field public final blacklist keyword:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .registers 4
    .param p1, "keyword"    # Ljava/lang/String;
    .param p2, "body"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/icu/message2/MFDataModel$Expression;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 157
    .local p3, "expressions":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Expression;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    iput-object p1, p0, Landroid/icu/message2/MFDataModel$UnsupportedStatement;->keyword:Ljava/lang/String;

    .line 159
    iput-object p2, p0, Landroid/icu/message2/MFDataModel$UnsupportedStatement;->body:Ljava/lang/String;

    .line 160
    iput-object p3, p0, Landroid/icu/message2/MFDataModel$UnsupportedStatement;->expressions:Ljava/util/List;

    .line 161
    return-void
.end method
