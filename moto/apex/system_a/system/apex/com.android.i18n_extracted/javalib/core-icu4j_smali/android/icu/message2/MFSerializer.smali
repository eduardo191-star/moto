.class public Landroid/icu/message2/MFSerializer;
.super Ljava/lang/Object;
.source "MFSerializer.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final blacklist RE_NUMBER_LITERAL:Ljava/util/regex/Pattern;


# instance fields
.field private blacklist needSpace:Z

.field private final blacklist result:Ljava/lang/StringBuilder;

.field private blacklist shouldDoubleQuotePattern:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 241
    nop

    .line 242
    const-string v0, "^-?(0|[1-9][0-9]*)(\\.[0-9]+)?([eE][+\\-]?[0-9]+)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroid/icu/message2/MFSerializer;->RE_NUMBER_LITERAL:Ljava/util/regex/Pattern;

    .line 241
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->shouldDoubleQuotePattern:Z

    .line 49
    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->needSpace:Z

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    return-void
.end method

.method private blacklist addSpaceIfNeeded()V
    .registers 3

    .line 365
    iget-boolean v0, p0, Landroid/icu/message2/MFSerializer;->needSpace:Z

    if-eqz v0, :cond_e

    .line 366
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 367
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->needSpace:Z

    .line 369
    :cond_e
    return-void
.end method

.method private blacklist annotationToString(Landroid/icu/message2/MFDataModel$Annotation;)V
    .registers 7
    .param p1, "annotation"    # Landroid/icu/message2/MFDataModel$Annotation;

    .line 190
    if-nez p1, :cond_3

    .line 191
    return-void

    .line 193
    :cond_3
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    if-eqz v0, :cond_24

    .line 194
    invoke-direct {p0}, Landroid/icu/message2/MFSerializer;->addSpaceIfNeeded()V

    .line 195
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    move-object v1, p1

    check-cast v1, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    iget-object v1, v1, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    move-object v0, p1

    check-cast v0, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    iget-object v0, v0, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->options:Ljava/util/Map;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->optionsToString(Ljava/util/Map;)V

    goto :goto_5a

    .line 198
    :cond_24
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;

    if-eqz v0, :cond_55

    .line 199
    invoke-direct {p0}, Landroid/icu/message2/MFSerializer;->addSpaceIfNeeded()V

    .line 200
    move-object v0, p1

    check-cast v0, Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;

    iget-object v0, v0, Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;->source:Ljava/lang/String;

    .line 201
    .local v0, "value":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_31
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_54

    .line 202
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 203
    .local v2, "c":C
    const/16 v3, 0x5c

    if-eq v2, v3, :cond_47

    const/16 v4, 0x7b

    if-eq v2, v4, :cond_47

    const/16 v4, 0x7d

    if-ne v2, v4, :cond_4c

    .line 204
    :cond_47
    iget-object v4, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 206
    :cond_4c
    iget-object v3, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 201
    .end local v2    # "c":C
    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    .line 208
    .end local v0    # "value":Ljava/lang/String;
    .end local v1    # "i":I
    :cond_54
    goto :goto_5a

    .line 209
    :cond_55
    const-string v0, "Annotation"

    invoke-direct {p0, v0, p1}, Landroid/icu/message2/MFSerializer;->errorType(Ljava/lang/String;Ljava/lang/Object;)V

    .line 211
    :goto_5a
    return-void
.end method

.method private blacklist attributesToString(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/icu/message2/MFDataModel$Attribute;",
            ">;)V"
        }
    .end annotation

    .line 175
    .local p1, "attributes":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Attribute;>;"
    if-nez p1, :cond_3

    .line 176
    return-void

    .line 178
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/message2/MFDataModel$Attribute;

    .line 179
    .local v1, "attribute":Landroid/icu/message2/MFDataModel$Attribute;
    iget-object v2, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const-string v3, " @"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    iget-object v2, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    iget-object v3, v1, Landroid/icu/message2/MFDataModel$Attribute;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    iget-object v2, v1, Landroid/icu/message2/MFDataModel$Attribute;->value:Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;

    if-eqz v2, :cond_31

    .line 183
    iget-object v2, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 184
    iget-object v2, v1, Landroid/icu/message2/MFDataModel$Attribute;->value:Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;

    invoke-direct {p0, v2}, Landroid/icu/message2/MFSerializer;->literalOrVariableRefToString(Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;)V

    .line 186
    .end local v1    # "attribute":Landroid/icu/message2/MFDataModel$Attribute;
    :cond_31
    goto :goto_7

    .line 187
    :cond_32
    return-void
.end method

.method public static blacklist dataModelToString(Landroid/icu/message2/MFDataModel$Message;)Ljava/lang/String;
    .registers 2
    .param p0, "message"    # Landroid/icu/message2/MFDataModel$Message;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 66
    new-instance v0, Landroid/icu/message2/MFSerializer;

    invoke-direct {v0}, Landroid/icu/message2/MFSerializer;-><init>()V

    invoke-direct {v0, p0}, Landroid/icu/message2/MFSerializer;->messageToString(Landroid/icu/message2/MFDataModel$Message;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist declarationsToString(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/icu/message2/MFDataModel$Declaration;",
            ">;)V"
        }
    .end annotation

    .line 300
    .local p1, "declarations":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Declaration;>;"
    if-eqz p1, :cond_44

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_44

    .line 303
    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->shouldDoubleQuotePattern:Z

    .line 304
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/message2/MFDataModel$Declaration;

    .line 305
    .local v1, "declaration":Landroid/icu/message2/MFDataModel$Declaration;
    instance-of v2, v1, Landroid/icu/message2/MFDataModel$LocalDeclaration;

    if-eqz v2, :cond_27

    .line 306
    move-object v2, v1

    check-cast v2, Landroid/icu/message2/MFDataModel$LocalDeclaration;

    invoke-direct {p0, v2}, Landroid/icu/message2/MFSerializer;->localDeclarationToString(Landroid/icu/message2/MFDataModel$LocalDeclaration;)V

    goto :goto_42

    .line 307
    :cond_27
    instance-of v2, v1, Landroid/icu/message2/MFDataModel$InputDeclaration;

    if-eqz v2, :cond_32

    .line 308
    move-object v2, v1

    check-cast v2, Landroid/icu/message2/MFDataModel$InputDeclaration;

    invoke-direct {p0, v2}, Landroid/icu/message2/MFSerializer;->inputDeclarationToString(Landroid/icu/message2/MFDataModel$InputDeclaration;)V

    goto :goto_42

    .line 309
    :cond_32
    instance-of v2, v1, Landroid/icu/message2/MFDataModel$UnsupportedStatement;

    if-eqz v2, :cond_3d

    .line 310
    move-object v2, v1

    check-cast v2, Landroid/icu/message2/MFDataModel$UnsupportedStatement;

    invoke-direct {p0, v2}, Landroid/icu/message2/MFSerializer;->unsupportedStatementToString(Landroid/icu/message2/MFDataModel$UnsupportedStatement;)V

    goto :goto_42

    .line 312
    :cond_3d
    const-string v2, "Declaration"

    invoke-direct {p0, v2, v1}, Landroid/icu/message2/MFSerializer;->errorType(Ljava/lang/String;Ljava/lang/Object;)V

    .line 314
    .end local v1    # "declaration":Landroid/icu/message2/MFDataModel$Declaration;
    :goto_42
    goto :goto_10

    .line 315
    :cond_43
    return-void

    .line 301
    :cond_44
    :goto_44
    return-void
.end method

.method private blacklist error(Ljava/lang/String;)V
    .registers 3
    .param p1, "text"    # Ljava/lang/String;

    .line 380
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist error(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "obj"    # Ljava/lang/Object;

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->error(Ljava/lang/String;)V

    .line 377
    return-void
.end method

.method private blacklist errorType(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .param p1, "expectedType"    # Ljava/lang/String;
    .param p2, "obj"    # Ljava/lang/Object;

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Landroid/icu/message2/MFSerializer;->error(Ljava/lang/String;Ljava/lang/Object;)V

    .line 373
    return-void
.end method

.method private blacklist expressionToString(Landroid/icu/message2/MFDataModel$Expression;)V
    .registers 3
    .param p1, "expression"    # Landroid/icu/message2/MFDataModel$Expression;

    .line 117
    if-nez p1, :cond_3

    .line 118
    return-void

    .line 120
    :cond_3
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$LiteralExpression;

    if-eqz v0, :cond_e

    .line 121
    move-object v0, p1

    check-cast v0, Landroid/icu/message2/MFDataModel$LiteralExpression;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->literalExpressionToString(Landroid/icu/message2/MFDataModel$LiteralExpression;)V

    goto :goto_3f

    .line 122
    :cond_e
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$VariableExpression;

    if-eqz v0, :cond_19

    .line 123
    move-object v0, p1

    check-cast v0, Landroid/icu/message2/MFDataModel$VariableExpression;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->variableExpressionToString(Landroid/icu/message2/MFDataModel$VariableExpression;)V

    goto :goto_3f

    .line 124
    :cond_19
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$FunctionExpression;

    if-eqz v0, :cond_24

    .line 125
    move-object v0, p1

    check-cast v0, Landroid/icu/message2/MFDataModel$FunctionExpression;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->functionExpressionToString(Landroid/icu/message2/MFDataModel$FunctionExpression;)V

    goto :goto_3f

    .line 126
    :cond_24
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$Markup;

    if-eqz v0, :cond_2f

    .line 127
    move-object v0, p1

    check-cast v0, Landroid/icu/message2/MFDataModel$Markup;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->markupToString(Landroid/icu/message2/MFDataModel$Markup;)V

    goto :goto_3f

    .line 128
    :cond_2f
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$UnsupportedExpression;

    if-eqz v0, :cond_3a

    .line 129
    move-object v0, p1

    check-cast v0, Landroid/icu/message2/MFDataModel$UnsupportedExpression;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->unsupportedExpressionToString(Landroid/icu/message2/MFDataModel$UnsupportedExpression;)V

    goto :goto_3f

    .line 131
    :cond_3a
    const-string v0, "Expression"

    invoke-direct {p0, v0, p1}, Landroid/icu/message2/MFSerializer;->errorType(Ljava/lang/String;Ljava/lang/Object;)V

    .line 133
    :goto_3f
    return-void
.end method

.method private blacklist functionExpressionToString(Landroid/icu/message2/MFDataModel$FunctionExpression;)V
    .registers 4
    .param p1, "fe"    # Landroid/icu/message2/MFDataModel$FunctionExpression;

    .line 168
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 169
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$FunctionExpression;->annotation:Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->annotationToString(Landroid/icu/message2/MFDataModel$Annotation;)V

    .line 170
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$FunctionExpression;->attributes:Ljava/util/List;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->attributesToString(Ljava/util/List;)V

    .line 171
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 172
    return-void
.end method

.method private blacklist inputDeclarationToString(Landroid/icu/message2/MFDataModel$InputDeclaration;)V
    .registers 4
    .param p1, "declaration"    # Landroid/icu/message2/MFDataModel$InputDeclaration;

    .line 336
    invoke-direct {p0}, Landroid/icu/message2/MFSerializer;->addSpaceIfNeeded()V

    .line 337
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const-string v1, ".input "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$InputDeclaration;->value:Landroid/icu/message2/MFDataModel$VariableExpression;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->variableExpressionToString(Landroid/icu/message2/MFDataModel$VariableExpression;)V

    .line 339
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->needSpace:Z

    .line 340
    return-void
.end method

.method private blacklist literalExpressionToString(Landroid/icu/message2/MFDataModel$LiteralExpression;)V
    .registers 4
    .param p1, "le"    # Landroid/icu/message2/MFDataModel$LiteralExpression;

    .line 275
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 276
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$LiteralExpression;->arg:Landroid/icu/message2/MFDataModel$Literal;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->literalOrVariableRefToString(Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;)V

    .line 277
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->needSpace:Z

    .line 278
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$LiteralExpression;->annotation:Landroid/icu/message2/MFDataModel$Annotation;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->annotationToString(Landroid/icu/message2/MFDataModel$Annotation;)V

    .line 279
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$LiteralExpression;->attributes:Ljava/util/List;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->attributesToString(Ljava/util/List;)V

    .line 280
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 281
    return-void
.end method

.method private blacklist literalOrVariableRefToString(Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;)V
    .registers 5
    .param p1, "literalOrVarRef"    # Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;

    .line 227
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$Literal;

    if-eqz v0, :cond_b

    .line 228
    move-object v0, p1

    check-cast v0, Landroid/icu/message2/MFDataModel$Literal;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->literalToString(Landroid/icu/message2/MFDataModel$Literal;)V

    goto :goto_32

    .line 229
    :cond_b
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$VariableRef;

    if-eqz v0, :cond_2d

    .line 230
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "$"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object v2, p1

    check-cast v2, Landroid/icu/message2/MFDataModel$VariableRef;

    iget-object v2, v2, Landroid/icu/message2/MFDataModel$VariableRef;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_32

    .line 232
    :cond_2d
    const-string v0, "LiteralOrVariableRef"

    invoke-direct {p0, v0, p1}, Landroid/icu/message2/MFSerializer;->errorType(Ljava/lang/String;Ljava/lang/Object;)V

    .line 234
    :goto_32
    return-void
.end method

.method private blacklist literalToString(Landroid/icu/message2/MFDataModel$Literal;)V
    .registers 10
    .param p1, "literal"    # Landroid/icu/message2/MFDataModel$Literal;

    .line 245
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$Literal;->value:Ljava/lang/String;

    .line 246
    .local v0, "value":Ljava/lang/String;
    sget-object v1, Landroid/icu/message2/MFSerializer;->RE_NUMBER_LITERAL:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 247
    .local v1, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_14

    .line 248
    iget-object v2, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_64

    .line 250
    :cond_14
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 251
    .local v2, "literalBuffer":Ljava/lang/StringBuilder;
    const/4 v3, 0x1

    .line 252
    .local v3, "wasName":Z
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1b
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x7c

    if-ge v4, v5, :cond_47

    .line 253
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 254
    .local v5, "c":C
    const/16 v7, 0x5c

    if-eq v5, v7, :cond_2d

    if-ne v5, v6, :cond_30

    .line 255
    :cond_2d
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 257
    :cond_30
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 258
    if-nez v4, :cond_3d

    invoke-static {v5}, Landroid/icu/message2/StringUtils;->isNameStart(I)Z

    move-result v6

    if-nez v6, :cond_3d

    .line 259
    const/4 v3, 0x0

    goto :goto_44

    .line 260
    :cond_3d
    invoke-static {v5}, Landroid/icu/message2/StringUtils;->isNameChar(I)Z

    move-result v6

    if-nez v6, :cond_44

    .line 261
    const/4 v3, 0x0

    .line 252
    .end local v5    # "c":C
    :cond_44
    :goto_44
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 264
    .end local v4    # "i":I
    :cond_47
    if-eqz v3, :cond_55

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-eqz v4, :cond_55

    .line 265
    iget-object v4, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_64

    .line 267
    :cond_55
    iget-object v4, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 268
    iget-object v4, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 269
    iget-object v4, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 272
    .end local v2    # "literalBuffer":Ljava/lang/StringBuilder;
    .end local v3    # "wasName":Z
    :goto_64
    return-void
.end method

.method private blacklist localDeclarationToString(Landroid/icu/message2/MFDataModel$LocalDeclaration;)V
    .registers 4
    .param p1, "declaration"    # Landroid/icu/message2/MFDataModel$LocalDeclaration;

    .line 343
    invoke-direct {p0}, Landroid/icu/message2/MFSerializer;->addSpaceIfNeeded()V

    .line 344
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const-string v1, ".local $"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    iget-object v1, p1, Landroid/icu/message2/MFDataModel$LocalDeclaration;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$LocalDeclaration;->value:Landroid/icu/message2/MFDataModel$Expression;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->expressionToString(Landroid/icu/message2/MFDataModel$Expression;)V

    .line 348
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->needSpace:Z

    .line 349
    return-void
.end method

.method private blacklist markupToString(Landroid/icu/message2/MFDataModel$Markup;)V
    .registers 5
    .param p1, "markup"    # Landroid/icu/message2/MFDataModel$Markup;

    .line 143
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 144
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$Markup;->kind:Landroid/icu/message2/MFDataModel$Markup$Kind;

    sget-object v1, Landroid/icu/message2/MFDataModel$Markup$Kind;->CLOSE:Landroid/icu/message2/MFDataModel$Markup$Kind;

    const/16 v2, 0x2f

    if-ne v0, v1, :cond_15

    .line 145
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1c

    .line 147
    :cond_15
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 149
    :goto_1c
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    iget-object v1, p1, Landroid/icu/message2/MFDataModel$Markup;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$Markup;->options:Ljava/util/Map;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->optionsToString(Ljava/util/Map;)V

    .line 151
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$Markup;->attributes:Ljava/util/List;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->attributesToString(Ljava/util/List;)V

    .line 152
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$Markup;->kind:Landroid/icu/message2/MFDataModel$Markup$Kind;

    sget-object v1, Landroid/icu/message2/MFDataModel$Markup$Kind;->STANDALONE:Landroid/icu/message2/MFDataModel$Markup$Kind;

    if-ne v0, v1, :cond_38

    .line 153
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 155
    :cond_38
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 156
    return-void
.end method

.method private blacklist messageToString(Landroid/icu/message2/MFDataModel$Message;)Ljava/lang/String;
    .registers 3
    .param p1, "message"    # Landroid/icu/message2/MFDataModel$Message;

    .line 70
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$PatternMessage;

    if-eqz v0, :cond_b

    .line 71
    move-object v0, p1

    check-cast v0, Landroid/icu/message2/MFDataModel$PatternMessage;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->patternMessageToString(Landroid/icu/message2/MFDataModel$PatternMessage;)V

    goto :goto_1b

    .line 72
    :cond_b
    instance-of v0, p1, Landroid/icu/message2/MFDataModel$SelectMessage;

    if-eqz v0, :cond_16

    .line 73
    move-object v0, p1

    check-cast v0, Landroid/icu/message2/MFDataModel$SelectMessage;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->selectMessageToString(Landroid/icu/message2/MFDataModel$SelectMessage;)V

    goto :goto_1b

    .line 75
    :cond_16
    const-string v0, "Message"

    invoke-direct {p0, v0, p1}, Landroid/icu/message2/MFSerializer;->errorType(Ljava/lang/String;Ljava/lang/Object;)V

    .line 77
    :goto_1b
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist optionsToString(Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/message2/MFDataModel$Option;",
            ">;)V"
        }
    .end annotation

    .line 159
    .local p1, "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/message2/MFDataModel$Option;>;"
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/message2/MFDataModel$Option;

    .line 160
    .local v1, "option":Landroid/icu/message2/MFDataModel$Option;
    iget-object v2, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 161
    iget-object v2, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    iget-object v3, v1, Landroid/icu/message2/MFDataModel$Option;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    iget-object v2, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 163
    iget-object v2, v1, Landroid/icu/message2/MFDataModel$Option;->value:Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;

    invoke-direct {p0, v2}, Landroid/icu/message2/MFSerializer;->literalOrVariableRefToString(Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;)V

    .line 164
    .end local v1    # "option":Landroid/icu/message2/MFDataModel$Option;
    goto :goto_8

    .line 165
    :cond_2f
    return-void
.end method

.method private blacklist patternMessageToString(Landroid/icu/message2/MFDataModel$PatternMessage;)V
    .registers 3
    .param p1, "message"    # Landroid/icu/message2/MFDataModel$PatternMessage;

    .line 95
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$PatternMessage;->declarations:Ljava/util/List;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->declarationsToString(Ljava/util/List;)V

    .line 96
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$PatternMessage;->pattern:Landroid/icu/message2/MFDataModel$Pattern;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->patternToString(Landroid/icu/message2/MFDataModel$Pattern;)V

    .line 97
    return-void
.end method

.method private blacklist patternToString(Landroid/icu/message2/MFDataModel$Pattern;)V
    .registers 5
    .param p1, "pattern"    # Landroid/icu/message2/MFDataModel$Pattern;

    .line 100
    invoke-direct {p0}, Landroid/icu/message2/MFSerializer;->addSpaceIfNeeded()V

    .line 101
    iget-boolean v0, p0, Landroid/icu/message2/MFSerializer;->shouldDoubleQuotePattern:Z

    if-eqz v0, :cond_e

    .line 102
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const-string v1, "{{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    :cond_e
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$Pattern;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/message2/MFDataModel$PatternPart;

    .line 105
    .local v1, "part":Landroid/icu/message2/MFDataModel$PatternPart;
    instance-of v2, v1, Landroid/icu/message2/MFDataModel$StringPart;

    if-eqz v2, :cond_2b

    .line 106
    move-object v2, v1

    check-cast v2, Landroid/icu/message2/MFDataModel$StringPart;

    invoke-direct {p0, v2}, Landroid/icu/message2/MFSerializer;->stringPartToString(Landroid/icu/message2/MFDataModel$StringPart;)V

    goto :goto_31

    .line 108
    :cond_2b
    move-object v2, v1

    check-cast v2, Landroid/icu/message2/MFDataModel$Expression;

    invoke-direct {p0, v2}, Landroid/icu/message2/MFSerializer;->expressionToString(Landroid/icu/message2/MFDataModel$Expression;)V

    .line 110
    .end local v1    # "part":Landroid/icu/message2/MFDataModel$PatternPart;
    :goto_31
    goto :goto_14

    .line 111
    :cond_32
    iget-boolean v0, p0, Landroid/icu/message2/MFSerializer;->shouldDoubleQuotePattern:Z

    if-eqz v0, :cond_3d

    .line 112
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const-string v1, "}}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    :cond_3d
    return-void
.end method

.method private blacklist selectMessageToString(Landroid/icu/message2/MFDataModel$SelectMessage;)V
    .registers 6
    .param p1, "message"    # Landroid/icu/message2/MFDataModel$SelectMessage;

    .line 81
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$SelectMessage;->declarations:Ljava/util/List;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->declarationsToString(Ljava/util/List;)V

    .line 82
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->shouldDoubleQuotePattern:Z

    .line 83
    invoke-direct {p0}, Landroid/icu/message2/MFSerializer;->addSpaceIfNeeded()V

    .line 84
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const-string v1, ".match"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$SelectMessage;->selectors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/message2/MFDataModel$Expression;

    .line 86
    .local v1, "selector":Landroid/icu/message2/MFDataModel$Expression;
    iget-object v2, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 87
    invoke-direct {p0, v1}, Landroid/icu/message2/MFSerializer;->expressionToString(Landroid/icu/message2/MFDataModel$Expression;)V

    .line 88
    .end local v1    # "selector":Landroid/icu/message2/MFDataModel$Expression;
    goto :goto_18

    .line 89
    :cond_2f
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$SelectMessage;->variants:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/message2/MFDataModel$Variant;

    .line 90
    .local v1, "variant":Landroid/icu/message2/MFDataModel$Variant;
    invoke-direct {p0, v1}, Landroid/icu/message2/MFSerializer;->variantToString(Landroid/icu/message2/MFDataModel$Variant;)V

    .line 91
    .end local v1    # "variant":Landroid/icu/message2/MFDataModel$Variant;
    goto :goto_35

    .line 92
    :cond_45
    return-void
.end method

.method private blacklist stringPartToString(Landroid/icu/message2/MFDataModel$StringPart;)V
    .registers 6
    .param p1, "part"    # Landroid/icu/message2/MFDataModel$StringPart;

    .line 284
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$StringPart;->value:Ljava/lang/String;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 285
    iget-boolean v0, p0, Landroid/icu/message2/MFSerializer;->shouldDoubleQuotePattern:Z

    if-nez v0, :cond_18

    .line 286
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->shouldDoubleQuotePattern:Z

    .line 287
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const-string v1, "{{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    :cond_18
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_19
    iget-object v1, p1, Landroid/icu/message2/MFDataModel$StringPart;->value:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_40

    .line 291
    iget-object v1, p1, Landroid/icu/message2/MFDataModel$StringPart;->value:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 292
    .local v1, "c":C
    const/16 v2, 0x5c

    if-eq v1, v2, :cond_33

    const/16 v3, 0x7b

    if-eq v1, v3, :cond_33

    const/16 v3, 0x7d

    if-ne v1, v3, :cond_38

    .line 293
    :cond_33
    iget-object v3, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 295
    :cond_38
    iget-object v2, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 290
    .end local v1    # "c":C
    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 297
    .end local v0    # "i":I
    :cond_40
    return-void
.end method

.method private blacklist unsupportedExpressionToString(Landroid/icu/message2/MFDataModel$UnsupportedExpression;)V
    .registers 4
    .param p1, "ue"    # Landroid/icu/message2/MFDataModel$UnsupportedExpression;

    .line 136
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 137
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$UnsupportedExpression;->annotation:Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->annotationToString(Landroid/icu/message2/MFDataModel$Annotation;)V

    .line 138
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$UnsupportedExpression;->attributes:Ljava/util/List;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->attributesToString(Ljava/util/List;)V

    .line 139
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 140
    return-void
.end method

.method private blacklist unsupportedStatementToString(Landroid/icu/message2/MFDataModel$UnsupportedStatement;)V
    .registers 5
    .param p1, "declaration"    # Landroid/icu/message2/MFDataModel$UnsupportedStatement;

    .line 318
    invoke-direct {p0}, Landroid/icu/message2/MFSerializer;->addSpaceIfNeeded()V

    .line 319
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 320
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    iget-object v1, p1, Landroid/icu/message2/MFDataModel$UnsupportedStatement;->keyword:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$UnsupportedStatement;->body:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_20

    .line 322
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 324
    :cond_20
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 325
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/icu/message2/MFDataModel$UnsupportedStatement;->body:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 327
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->needSpace:Z

    .line 328
    iget-object v1, p1, Landroid/icu/message2/MFDataModel$UnsupportedStatement;->expressions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/icu/message2/MFDataModel$Expression;

    .line 329
    .local v2, "expression":Landroid/icu/message2/MFDataModel$Expression;
    invoke-direct {p0}, Landroid/icu/message2/MFSerializer;->addSpaceIfNeeded()V

    .line 330
    invoke-direct {p0, v2}, Landroid/icu/message2/MFSerializer;->expressionToString(Landroid/icu/message2/MFDataModel$Expression;)V

    .line 331
    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->needSpace:Z

    .line 332
    .end local v2    # "expression":Landroid/icu/message2/MFDataModel$Expression;
    goto :goto_3c

    .line 333
    :cond_51
    return-void
.end method

.method private blacklist variableExpressionToString(Landroid/icu/message2/MFDataModel$VariableExpression;)V
    .registers 4
    .param p1, "ve"    # Landroid/icu/message2/MFDataModel$VariableExpression;

    .line 214
    if-nez p1, :cond_3

    .line 215
    return-void

    .line 217
    :cond_3
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 218
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$VariableExpression;->arg:Landroid/icu/message2/MFDataModel$VariableRef;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->literalOrVariableRefToString(Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;)V

    .line 219
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->needSpace:Z

    .line 220
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$VariableExpression;->annotation:Landroid/icu/message2/MFDataModel$Annotation;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->annotationToString(Landroid/icu/message2/MFDataModel$Annotation;)V

    .line 221
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$VariableExpression;->attributes:Ljava/util/List;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->attributesToString(Ljava/util/List;)V

    .line 222
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 223
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/icu/message2/MFSerializer;->needSpace:Z

    .line 224
    return-void
.end method

.method private blacklist variantToString(Landroid/icu/message2/MFDataModel$Variant;)V
    .registers 6
    .param p1, "variant"    # Landroid/icu/message2/MFDataModel$Variant;

    .line 352
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$Variant;->keys:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/16 v2, 0x20

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;

    .line 353
    .local v1, "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    iget-object v3, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 354
    instance-of v2, v1, Landroid/icu/message2/MFDataModel$CatchallKey;

    if-eqz v2, :cond_25

    .line 355
    iget-object v2, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    const/16 v3, 0x2a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2b

    .line 357
    :cond_25
    move-object v2, v1

    check-cast v2, Landroid/icu/message2/MFDataModel$Literal;

    invoke-direct {p0, v2}, Landroid/icu/message2/MFSerializer;->literalToString(Landroid/icu/message2/MFDataModel$Literal;)V

    .line 359
    .end local v1    # "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    :goto_2b
    goto :goto_6

    .line 360
    :cond_2c
    iget-object v0, p0, Landroid/icu/message2/MFSerializer;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 361
    iget-object v0, p1, Landroid/icu/message2/MFDataModel$Variant;->value:Landroid/icu/message2/MFDataModel$Pattern;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFSerializer;->patternToString(Landroid/icu/message2/MFDataModel$Pattern;)V

    .line 362
    return-void
.end method
