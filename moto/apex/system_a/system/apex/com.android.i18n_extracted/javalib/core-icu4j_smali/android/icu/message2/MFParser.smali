.class public Landroid/icu/message2/MFParser;
.super Ljava/lang/Object;
.source "MFParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/message2/MFParser$MatchDeclaration;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final blacklist EOF:I = -0x1

.field private static final blacklist RE_NUMBER_LITERAL:Ljava/util/regex/Pattern;


# instance fields
.field private final blacklist input:Landroid/icu/message2/InputSource;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 505
    nop

    .line 506
    const-string v0, "^-?(0|[1-9][0-9]*)(\\.[0-9]+)?([eE][+\\-]?[0-9]+)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroid/icu/message2/MFParser;->RE_NUMBER_LITERAL:Ljava/util/regex/Pattern;

    .line 505
    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "text"    # Ljava/lang/String;

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/icu/message2/InputSource;

    invoke-direct {v0, p1}, Landroid/icu/message2/InputSource;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    .line 30
    return-void
.end method

.method private blacklist checkCondition(ZLjava/lang/String;)V
    .registers 3
    .param p1, "condition"    # Z
    .param p2, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 752
    if-nez p1, :cond_5

    .line 753
    invoke-direct {p0, p2}, Landroid/icu/message2/MFParser;->error(Ljava/lang/String;)V

    .line 755
    :cond_5
    return-void
.end method

.method private blacklist error(Ljava/lang/String;)V
    .registers 7
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 758
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 759
    .local v0, "finalMsg":Ljava/lang/StringBuilder;
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    if-eqz v1, :cond_64

    .line 763
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->getPosition()I

    move-result v1

    .line 764
    .local v1, "position":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Parse error ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3}, Landroid/icu/message2/InputSource;->getPosition()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 765
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 766
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 767
    const/4 v2, -0x1

    const-string v3, "^^^"

    if-eq v1, v2, :cond_59

    .line 768
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    iget-object v2, v2, Landroid/icu/message2/InputSource;->buffer:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 769
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 770
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    iget-object v2, v2, Landroid/icu/message2/InputSource;->buffer:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6c

    .line 772
    :cond_59
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    iget-object v2, v2, Landroid/icu/message2/InputSource;->buffer:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 773
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6c

    .line 760
    .end local v1    # "position":I
    :cond_64
    const-string v1, "Parse error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 761
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 776
    :goto_6c
    new-instance v1, Landroid/icu/message2/MFParseException;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3}, Landroid/icu/message2/InputSource;->getPosition()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/icu/message2/MFParseException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method private blacklist getAnnotation()Landroid/icu/message2/MFDataModel$Annotation;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 180
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->getPosition()I

    move-result v0

    .line 181
    .local v0, "position":I
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 183
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v1

    .line 184
    .local v1, "cp":I
    const/4 v2, 0x0

    sparse-switch v1, :sswitch_data_7c

    .line 195
    invoke-static {v1}, Landroid/icu/message2/StringUtils;->isReservedAnnotationSigil(I)Z

    move-result v3

    if-nez v3, :cond_44

    .line 196
    invoke-static {v1}, Landroid/icu/message2/StringUtils;->isPrivateAnnotationSigil(I)Z

    move-result v3

    if-eqz v3, :cond_3e

    goto :goto_44

    .line 186
    :sswitch_20
    return-object v2

    .line 189
    :sswitch_21
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->readCodePoint()I

    .line 190
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getIdentifier()Ljava/lang/String;

    move-result-object v2

    .line 191
    .local v2, "identifier":Ljava/lang/String;
    if-eqz v2, :cond_2e

    const/4 v3, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v3, 0x0

    :goto_2f
    const-string v4, "Annotation / function name missing"

    invoke-direct {p0, v3, v4}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 192
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getOptions()Ljava/util/Map;

    move-result-object v3

    .line 193
    .local v3, "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/message2/MFDataModel$Option;>;"
    new-instance v4, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    invoke-direct {v4, v2, v3}, Landroid/icu/message2/MFDataModel$FunctionAnnotation;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-object v4

    .line 205
    .end local v2    # "identifier":Ljava/lang/String;
    .end local v3    # "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/message2/MFDataModel$Option;>;"
    :cond_3e
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3, v0}, Landroid/icu/message2/InputSource;->gotoPosition(I)V

    .line 206
    return-object v2

    .line 197
    :cond_44
    :goto_44
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 200
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    int-to-char v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getIdentifier()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 201
    .restart local v2    # "identifier":Ljava/lang/String;
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getReservedBody()Ljava/lang/String;

    move-result-object v3

    .line 202
    .local v3, "body":Ljava/lang/String;
    new-instance v4, Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;-><init>(Ljava/lang/String;)V

    return-object v4

    nop

    :sswitch_data_7c
    .sparse-switch
        0x3a -> :sswitch_21
        0x7d -> :sswitch_20
    .end sparse-switch
.end method

.method private blacklist getAnnotationExpression()Landroid/icu/message2/MFDataModel$Expression;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 264
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getAnnotation()Landroid/icu/message2/MFDataModel$Annotation;

    move-result-object v0

    .line 265
    .local v0, "annotation":Landroid/icu/message2/MFDataModel$Annotation;
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getAttributes()Ljava/util/List;

    move-result-object v1

    .line 267
    .local v1, "attributes":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Attribute;>;"
    instance-of v2, v0, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    if-eqz v2, :cond_15

    .line 268
    new-instance v2, Landroid/icu/message2/MFDataModel$FunctionExpression;

    move-object v3, v0

    check-cast v3, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    invoke-direct {v2, v3, v1}, Landroid/icu/message2/MFDataModel$FunctionExpression;-><init>(Landroid/icu/message2/MFDataModel$FunctionAnnotation;Ljava/util/List;)V

    return-object v2

    .line 270
    :cond_15
    instance-of v2, v0, Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;

    if-eqz v2, :cond_22

    .line 271
    new-instance v2, Landroid/icu/message2/MFDataModel$UnsupportedExpression;

    move-object v3, v0

    check-cast v3, Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;

    invoke-direct {v2, v3, v1}, Landroid/icu/message2/MFDataModel$UnsupportedExpression;-><init>(Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;Ljava/util/List;)V

    return-object v2

    .line 274
    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected annotation : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Landroid/icu/message2/MFParser;->error(Ljava/lang/String;)V

    .line 276
    const/4 v2, 0x0

    return-object v2
.end method

.method private blacklist getAttribute()Landroid/icu/message2/MFDataModel$Attribute;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 319
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->getPosition()I

    move-result v0

    .line 320
    .local v0, "position":I
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipWhitespaces()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_13

    .line 321
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1, v0}, Landroid/icu/message2/InputSource;->gotoPosition(I)V

    .line 322
    return-object v2

    .line 324
    :cond_13
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v1

    .line 325
    .local v1, "cp":I
    const/16 v3, 0x40

    if-ne v1, v3, :cond_57

    .line 326
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->readCodePoint()I

    .line 327
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getIdentifier()Ljava/lang/String;

    move-result-object v2

    .line 328
    .local v2, "id":Ljava/lang/String;
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipWhitespaces()I

    move-result v3

    .line 329
    .local v3, "wsCount":I
    iget-object v4, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v4}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v1

    .line 330
    const/4 v4, 0x0

    .line 331
    .local v4, "literalOrVariable":Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;
    const/16 v5, 0x3d

    if-ne v1, v5, :cond_4c

    .line 332
    iget-object v5, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v5}, Landroid/icu/message2/InputSource;->readCodePoint()I

    .line 333
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 334
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getLiteralOrVariableRef()Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;

    move-result-object v4

    .line 335
    if-eqz v4, :cond_45

    const/4 v5, 0x1

    goto :goto_46

    :cond_45
    const/4 v5, 0x0

    :goto_46
    const-string v6, "Attributes must have a value after `=`"

    invoke-direct {p0, v5, v6}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    goto :goto_51

    .line 338
    :cond_4c
    iget-object v5, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v5, v3}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 340
    :goto_51
    new-instance v5, Landroid/icu/message2/MFDataModel$Attribute;

    invoke-direct {v5, v2, v4}, Landroid/icu/message2/MFDataModel$Attribute;-><init>(Ljava/lang/String;Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;)V

    return-object v5

    .line 342
    .end local v2    # "id":Ljava/lang/String;
    .end local v3    # "wsCount":I
    .end local v4    # "literalOrVariable":Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;
    :cond_57
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3, v0}, Landroid/icu/message2/InputSource;->gotoPosition(I)V

    .line 344
    return-object v2
.end method

.method private blacklist getAttributes()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/icu/message2/MFDataModel$Attribute;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 306
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 308
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Attribute;>;"
    :goto_5
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getAttribute()Landroid/icu/message2/MFDataModel$Attribute;

    move-result-object v1

    .line 309
    .local v1, "attribute":Landroid/icu/message2/MFDataModel$Attribute;
    if-nez v1, :cond_d

    .line 310
    nop

    .line 314
    .end local v1    # "attribute":Landroid/icu/message2/MFDataModel$Attribute;
    return-object v0

    .line 312
    .restart local v1    # "attribute":Landroid/icu/message2/MFDataModel$Attribute;
    :cond_d
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 313
    .end local v1    # "attribute":Landroid/icu/message2/MFDataModel$Attribute;
    goto :goto_5
.end method

.method private blacklist getComplexMessage()Landroid/icu/message2/MFDataModel$Message;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 541
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 542
    .local v0, "declarations":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Declaration;>;"
    const/4 v1, 0x0

    .line 544
    .local v1, "foundMatch":Z
    :goto_6
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getDeclaration()Landroid/icu/message2/MFDataModel$Declaration;

    move-result-object v2

    .line 545
    .local v2, "declaration":Landroid/icu/message2/MFDataModel$Declaration;
    if-nez v2, :cond_d

    .line 546
    goto :goto_13

    .line 548
    :cond_d
    instance-of v3, v2, Landroid/icu/message2/MFParser$MatchDeclaration;

    if-eqz v3, :cond_37

    .line 549
    const/4 v1, 0x1

    .line 550
    nop

    .line 554
    .end local v2    # "declaration":Landroid/icu/message2/MFDataModel$Declaration;
    :goto_13
    if-eqz v1, :cond_1a

    .line 555
    invoke-direct {p0, v0}, Landroid/icu/message2/MFParser;->getMatch(Ljava/util/List;)Landroid/icu/message2/MFDataModel$SelectMessage;

    move-result-object v2

    return-object v2

    .line 557
    :cond_1a
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 558
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v2

    .line 559
    .local v2, "cp":I
    const/4 v3, -0x1

    if-ne v2, v3, :cond_2d

    .line 561
    new-instance v3, Landroid/icu/message2/MFDataModel$PatternMessage;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Landroid/icu/message2/MFDataModel$PatternMessage;-><init>(Ljava/util/List;Landroid/icu/message2/MFDataModel$Pattern;)V

    return-object v3

    .line 563
    :cond_2d
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getQuotedPattern()Landroid/icu/message2/MFDataModel$Pattern;

    move-result-object v3

    .line 564
    .local v3, "pattern":Landroid/icu/message2/MFDataModel$Pattern;
    new-instance v4, Landroid/icu/message2/MFDataModel$PatternMessage;

    invoke-direct {v4, v0, v3}, Landroid/icu/message2/MFDataModel$PatternMessage;-><init>(Ljava/util/List;Landroid/icu/message2/MFDataModel$Pattern;)V

    return-object v4

    .line 552
    .end local v3    # "pattern":Landroid/icu/message2/MFDataModel$Pattern;
    .local v2, "declaration":Landroid/icu/message2/MFDataModel$Declaration;
    :cond_37
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 553
    .end local v2    # "declaration":Landroid/icu/message2/MFDataModel$Declaration;
    goto :goto_6
.end method

.method private blacklist getDeclaration()Landroid/icu/message2/MFDataModel$Declaration;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 655
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->getPosition()I

    move-result v0

    .line 656
    .local v0, "position":I
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 657
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 658
    .local v1, "cp":I
    const/16 v2, 0x2e

    const/4 v3, 0x0

    if-eq v1, v2, :cond_1a

    .line 659
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2, v0}, Landroid/icu/message2/InputSource;->gotoPosition(I)V

    .line 660
    return-object v3

    .line 662
    :cond_1a
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getName()Ljava/lang/String;

    move-result-object v2

    .line 663
    .local v2, "declName":Ljava/lang/String;
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_24

    move v6, v4

    goto :goto_25

    :cond_24
    move v6, v5

    :goto_25
    const-string v7, "Expected a declaration after the \'.\'"

    invoke-direct {p0, v6, v7}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 666
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_cc

    :cond_31
    goto :goto_50

    :sswitch_32
    const-string v6, "match"

    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_31

    const/4 v6, 0x2

    goto :goto_51

    :sswitch_3c
    const-string v6, "local"

    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_31

    move v6, v4

    goto :goto_51

    :sswitch_46
    const-string v6, "input"

    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_31

    move v6, v5

    goto :goto_51

    :goto_50
    const/4 v6, -0x1

    :goto_51
    packed-switch v6, :pswitch_data_da

    .line 696
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 697
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getReservedBody()Ljava/lang/String;

    move-result-object v3

    .line 698
    .local v3, "body":Ljava/lang/String;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .local v4, "expressions":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Expression;>;"
    goto :goto_b7

    .line 694
    .end local v3    # "body":Ljava/lang/String;
    .end local v4    # "expressions":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Expression;>;"
    :pswitch_61
    new-instance v4, Landroid/icu/message2/MFParser$MatchDeclaration;

    invoke-direct {v4, v3}, Landroid/icu/message2/MFParser$MatchDeclaration;-><init>(Landroid/icu/message2/MFParser$MatchDeclaration-IA;)V

    return-object v4

    .line 681
    :pswitch_67
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipMandatoryWhitespaces()V

    .line 682
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getVariableRef()Landroid/icu/message2/MFDataModel$VariableRef;

    move-result-object v6

    .line 683
    .local v6, "varName":Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 684
    iget-object v7, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v7}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 685
    const/16 v7, 0x3d

    if-ne v1, v7, :cond_7c

    goto :goto_7d

    :cond_7c
    move v4, v5

    :goto_7d
    invoke-direct {p0, v4, v2}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 686
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 687
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getPlaceholder()Landroid/icu/message2/MFDataModel$Expression;

    move-result-object v4

    .line 688
    .local v4, "expression":Landroid/icu/message2/MFDataModel$Expression;
    instance-of v5, v6, Landroid/icu/message2/MFDataModel$VariableRef;

    if-eqz v5, :cond_b6

    .line 689
    new-instance v3, Landroid/icu/message2/MFDataModel$LocalDeclaration;

    move-object v5, v6

    check-cast v5, Landroid/icu/message2/MFDataModel$VariableRef;

    iget-object v5, v5, Landroid/icu/message2/MFDataModel$VariableRef;->name:Ljava/lang/String;

    invoke-direct {v3, v5, v4}, Landroid/icu/message2/MFDataModel$LocalDeclaration;-><init>(Ljava/lang/String;Landroid/icu/message2/MFDataModel$Expression;)V

    return-object v3

    .line 668
    .end local v4    # "expression":Landroid/icu/message2/MFDataModel$Expression;
    .end local v6    # "varName":Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;
    :pswitch_96
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipMandatoryWhitespaces()V

    .line 669
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getPlaceholder()Landroid/icu/message2/MFDataModel$Expression;

    move-result-object v4

    .line 670
    .restart local v4    # "expression":Landroid/icu/message2/MFDataModel$Expression;
    const/4 v5, 0x0

    .line 671
    .local v5, "inputVarName":Ljava/lang/String;
    instance-of v6, v4, Landroid/icu/message2/MFDataModel$VariableExpression;

    if-eqz v6, :cond_a9

    .line 672
    move-object v6, v4

    check-cast v6, Landroid/icu/message2/MFDataModel$VariableExpression;

    iget-object v6, v6, Landroid/icu/message2/MFDataModel$VariableExpression;->arg:Landroid/icu/message2/MFDataModel$VariableRef;

    iget-object v5, v6, Landroid/icu/message2/MFDataModel$VariableRef;->name:Ljava/lang/String;

    .line 674
    :cond_a9
    instance-of v6, v4, Landroid/icu/message2/MFDataModel$VariableExpression;

    if-eqz v6, :cond_b6

    .line 675
    new-instance v3, Landroid/icu/message2/MFDataModel$InputDeclaration;

    move-object v6, v4

    check-cast v6, Landroid/icu/message2/MFDataModel$VariableExpression;

    invoke-direct {v3, v5, v6}, Landroid/icu/message2/MFDataModel$InputDeclaration;-><init>(Ljava/lang/String;Landroid/icu/message2/MFDataModel$VariableExpression;)V

    return-object v3

    .line 711
    .end local v5    # "inputVarName":Ljava/lang/String;
    :cond_b6
    return-object v3

    .line 700
    .restart local v3    # "body":Ljava/lang/String;
    .local v4, "expressions":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Expression;>;"
    :goto_b7
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 701
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getPlaceholder()Landroid/icu/message2/MFDataModel$Expression;

    move-result-object v5

    .line 703
    .local v5, "expression":Landroid/icu/message2/MFDataModel$Expression;
    instance-of v6, v5, Landroid/icu/message2/MFDataModel$VariableExpression;

    if-eqz v6, :cond_c6

    .line 704
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b7

    .line 709
    :cond_c6
    new-instance v6, Landroid/icu/message2/MFDataModel$UnsupportedStatement;

    invoke-direct {v6, v2, v3, v4}, Landroid/icu/message2/MFDataModel$UnsupportedStatement;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-object v6

    :sswitch_data_cc
    .sparse-switch
        0x5fb57ca -> :sswitch_46
        0x625df6b -> :sswitch_3c
        0x62dd9c5 -> :sswitch_32
    .end sparse-switch

    :pswitch_data_da
    .packed-switch 0x0
        :pswitch_96
        :pswitch_67
        :pswitch_61
    .end packed-switch
.end method

.method private blacklist getIdentifier()Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 384
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 385
    .local v0, "namespace":Ljava/lang/String;
    if-nez v0, :cond_8

    .line 386
    const/4 v1, 0x0

    return-object v1

    .line 388
    :cond_8
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 389
    .local v1, "cp":I
    const/16 v2, 0x3a

    const/4 v3, 0x1

    if-ne v1, v2, :cond_4f

    .line 390
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getName()Ljava/lang/String;

    move-result-object v2

    .line 391
    .local v2, "name":Ljava/lang/String;
    if-eqz v2, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v3, 0x0

    :goto_1b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Expected name after namespace \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 392
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 394
    .end local v2    # "name":Ljava/lang/String;
    :cond_4f
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2, v3}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 396
    return-object v0
.end method

.method private blacklist getKey(Z)Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    .registers 4
    .param p1, "requireSpaces"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 629
    if-eqz p1, :cond_6

    .line 630
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipMandatoryWhitespaces()V

    goto :goto_9

    .line 632
    :cond_6
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 634
    :goto_9
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v0

    .line 635
    .local v0, "cp":I
    const/16 v1, 0x2a

    if-ne v0, v1, :cond_1e

    .line 636
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->readCodePoint()I

    .line 637
    new-instance v1, Landroid/icu/message2/MFDataModel$CatchallKey;

    invoke-direct {v1}, Landroid/icu/message2/MFDataModel$CatchallKey;-><init>()V

    return-object v1

    .line 639
    :cond_1e
    const/4 v1, -0x1

    if-ne v0, v1, :cond_23

    .line 640
    const/4 v1, 0x0

    return-object v1

    .line 642
    :cond_23
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getLiteral()Landroid/icu/message2/MFDataModel$Literal;

    move-result-object v1

    return-object v1
.end method

.method private blacklist getLiteral()Landroid/icu/message2/MFDataModel$Literal;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 445
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v0

    .line 446
    .local v0, "cp":I
    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_1e

    .line 453
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2, v1}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 454
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getUnQuotedLiteral()Landroid/icu/message2/MFDataModel$Literal;

    move-result-object v1

    .line 455
    .local v1, "unql":Landroid/icu/message2/MFDataModel$Literal;
    return-object v1

    .line 449
    .end local v1    # "unql":Landroid/icu/message2/MFDataModel$Literal;
    :pswitch_14
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2, v1}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 450
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getQuotedLiteral()Landroid/icu/message2/MFDataModel$Literal;

    move-result-object v1

    .line 451
    .local v1, "ql":Landroid/icu/message2/MFDataModel$Literal;
    return-object v1

    :pswitch_data_1e
    .packed-switch 0x7c
        :pswitch_14
    .end packed-switch
.end method

.method private blacklist getLiteralExpression()Landroid/icu/message2/MFDataModel$Expression;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 233
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getLiteral()Landroid/icu/message2/MFDataModel$Literal;

    move-result-object v0

    .line 234
    .local v0, "literal":Landroid/icu/message2/MFDataModel$Literal;
    const/4 v1, 0x1

    if-eqz v0, :cond_9

    move v2, v1

    goto :goto_a

    :cond_9
    const/4 v2, 0x0

    :goto_a
    const-string v3, "Literal expression expected."

    invoke-direct {p0, v2, v3}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 236
    const/4 v2, 0x0

    .line 237
    .local v2, "annotation":Landroid/icu/message2/MFDataModel$Annotation;
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipWhitespaces()I

    move-result v3

    .line 238
    .local v3, "wsCount":I
    if-lez v3, :cond_21

    .line 239
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getAnnotation()Landroid/icu/message2/MFDataModel$Annotation;

    move-result-object v2

    .line 240
    if-nez v2, :cond_21

    .line 243
    iget-object v4, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v4, v1}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 247
    :cond_21
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getAttributes()Ljava/util/List;

    move-result-object v1

    .line 250
    .local v1, "attributes":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Attribute;>;"
    new-instance v4, Landroid/icu/message2/MFDataModel$LiteralExpression;

    invoke-direct {v4, v0, v2, v1}, Landroid/icu/message2/MFDataModel$LiteralExpression;-><init>(Landroid/icu/message2/MFDataModel$Literal;Landroid/icu/message2/MFDataModel$Annotation;Ljava/util/List;)V

    return-object v4
.end method

.method private blacklist getLiteralOrVariableRef()Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 436
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v0

    .line 437
    .local v0, "cp":I
    const/16 v1, 0x24

    if-ne v0, v1, :cond_f

    .line 438
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getVariableRef()Landroid/icu/message2/MFDataModel$VariableRef;

    move-result-object v1

    return-object v1

    .line 440
    :cond_f
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getLiteral()Landroid/icu/message2/MFDataModel$Literal;

    move-result-object v1

    return-object v1
.end method

.method private blacklist getMarkup()Landroid/icu/message2/MFDataModel$Markup;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 282
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v0

    .line 283
    .local v0, "cp":I
    const/16 v1, 0x23

    const/16 v2, 0x2f

    if-eq v0, v1, :cond_11

    if-ne v0, v2, :cond_f

    goto :goto_11

    :cond_f
    const/4 v1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v1, 0x1

    :goto_12
    const-string v3, "Should not happen. Expecting a markup."

    invoke-direct {p0, v1, v3}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 286
    if-ne v0, v2, :cond_1c

    sget-object v1, Landroid/icu/message2/MFDataModel$Markup$Kind;->CLOSE:Landroid/icu/message2/MFDataModel$Markup$Kind;

    goto :goto_1e

    :cond_1c
    sget-object v1, Landroid/icu/message2/MFDataModel$Markup$Kind;->OPEN:Landroid/icu/message2/MFDataModel$Markup$Kind;

    .line 288
    .local v1, "kind":Landroid/icu/message2/MFDataModel$Markup$Kind;
    :goto_1e
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getMarkupAnnotation()Landroid/icu/message2/MFDataModel$Annotation;

    move-result-object v3

    .line 289
    .local v3, "annotation":Landroid/icu/message2/MFDataModel$Annotation;
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getAttributes()Ljava/util/List;

    move-result-object v4

    .line 291
    .local v4, "attributes":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Attribute;>;"
    iget-object v5, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v5}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v0

    .line 292
    if-ne v0, v2, :cond_35

    .line 293
    sget-object v1, Landroid/icu/message2/MFDataModel$Markup$Kind;->STANDALONE:Landroid/icu/message2/MFDataModel$Markup$Kind;

    .line 294
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->readCodePoint()I

    .line 297
    :cond_35
    instance-of v2, v3, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    if-eqz v2, :cond_46

    .line 298
    move-object v2, v3

    check-cast v2, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    .line 299
    .local v2, "fa":Landroid/icu/message2/MFDataModel$FunctionAnnotation;
    new-instance v5, Landroid/icu/message2/MFDataModel$Markup;

    iget-object v6, v2, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->name:Ljava/lang/String;

    iget-object v7, v2, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->options:Ljava/util/Map;

    invoke-direct {v5, v1, v6, v7, v4}, Landroid/icu/message2/MFDataModel$Markup;-><init>(Landroid/icu/message2/MFDataModel$Markup$Kind;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    return-object v5

    .line 302
    .end local v2    # "fa":Landroid/icu/message2/MFDataModel$FunctionAnnotation;
    :cond_46
    const/4 v2, 0x0

    return-object v2
.end method

.method private blacklist getMarkupAnnotation()Landroid/icu/message2/MFDataModel$Annotation;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 210
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 212
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v0

    .line 213
    .local v0, "cp":I
    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_2c

    .line 227
    return-object v1

    .line 215
    :sswitch_e
    return-object v1

    .line 220
    :sswitch_f
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->readCodePoint()I

    .line 221
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    .line 222
    .local v1, "identifier":Ljava/lang/String;
    if-eqz v1, :cond_1c

    const/4 v2, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    :goto_1d
    const-string v3, "Annotation / function name missing"

    invoke-direct {p0, v2, v3}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 223
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getOptions()Ljava/util/Map;

    move-result-object v2

    .line 224
    .local v2, "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/message2/MFDataModel$Option;>;"
    new-instance v3, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    invoke-direct {v3, v1, v2}, Landroid/icu/message2/MFDataModel$FunctionAnnotation;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-object v3

    :sswitch_data_2c
    .sparse-switch
        0x23 -> :sswitch_f
        0x2f -> :sswitch_f
        0x7d -> :sswitch_e
    .end sparse-switch
.end method

.method private blacklist getMatch(Ljava/util/List;)Landroid/icu/message2/MFDataModel$SelectMessage;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/icu/message2/MFDataModel$Declaration;",
            ">;)",
            "Landroid/icu/message2/MFDataModel$SelectMessage;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 579
    .local p1, "declarations":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Declaration;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 581
    .local v0, "expressions":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Expression;>;"
    :goto_5
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipMandatoryWhitespaces()V

    .line 582
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getPlaceholder()Landroid/icu/message2/MFDataModel$Expression;

    move-result-object v1

    .line 583
    .local v1, "expression":Landroid/icu/message2/MFDataModel$Expression;
    if-nez v1, :cond_31

    .line 584
    nop

    .line 591
    .end local v1    # "expression":Landroid/icu/message2/MFDataModel$Expression;
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    const-string v2, "There should be at least one selector expression."

    invoke-direct {p0, v1, v2}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 594
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v1

    .line 596
    .local v2, "variants":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Variant;>;"
    :goto_20
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getVariant()Landroid/icu/message2/MFDataModel$Variant;

    move-result-object v1

    .line 597
    .local v1, "variant":Landroid/icu/message2/MFDataModel$Variant;
    if-nez v1, :cond_2d

    .line 598
    nop

    .line 602
    .end local v1    # "variant":Landroid/icu/message2/MFDataModel$Variant;
    new-instance v1, Landroid/icu/message2/MFDataModel$SelectMessage;

    invoke-direct {v1, p1, v0, v2}, Landroid/icu/message2/MFDataModel$SelectMessage;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v1

    .line 600
    .restart local v1    # "variant":Landroid/icu/message2/MFDataModel$Variant;
    :cond_2d
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 601
    .end local v1    # "variant":Landroid/icu/message2/MFDataModel$Variant;
    goto :goto_20

    .line 586
    .end local v2    # "variants":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Variant;>;"
    .local v1, "expression":Landroid/icu/message2/MFDataModel$Expression;
    :cond_31
    instance-of v2, v1, Landroid/icu/message2/MFDataModel$Markup;

    xor-int/lit8 v2, v2, 0x1

    const-string v3, "Cannot do selection on markup"

    invoke-direct {p0, v2, v3}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 588
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 589
    .end local v1    # "expression":Landroid/icu/message2/MFDataModel$Expression;
    goto :goto_5
.end method

.method private blacklist getName()Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 729
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 730
    .local v0, "result":Ljava/lang/StringBuilder;
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 731
    .local v1, "cp":I
    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_11

    move v4, v2

    goto :goto_12

    :cond_11
    const/4 v4, 0x0

    :goto_12
    const-string v5, "Expected name or namespace."

    invoke-direct {p0, v4, v5}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 732
    invoke-static {v1}, Landroid/icu/message2/StringUtils;->isNameStart(I)Z

    move-result v4

    if-nez v4, :cond_24

    .line 733
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3, v2}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 734
    const/4 v2, 0x0

    return-object v2

    .line 736
    :cond_24
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 738
    :goto_27
    iget-object v4, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v4}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 739
    invoke-static {v1}, Landroid/icu/message2/StringUtils;->isNameChar(I)Z

    move-result v4

    if-eqz v4, :cond_37

    .line 740
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_27

    .line 741
    :cond_37
    if-ne v1, v3, :cond_3a

    .line 742
    goto :goto_40

    .line 744
    :cond_3a
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3, v2}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 745
    nop

    .line 748
    :goto_40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private blacklist getNumberLiteral()Landroid/icu/message2/MFDataModel$Literal;
    .registers 3

    .line 509
    sget-object v0, Landroid/icu/message2/MFParser;->RE_NUMBER_LITERAL:Ljava/util/regex/Pattern;

    invoke-direct {p0, v0}, Landroid/icu/message2/MFParser;->peekWithRegExp(Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v0

    .line 510
    .local v0, "numberString":Ljava/lang/String;
    if-eqz v0, :cond_e

    .line 511
    new-instance v1, Landroid/icu/message2/MFDataModel$Literal;

    invoke-direct {v1, v0}, Landroid/icu/message2/MFDataModel$Literal;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 513
    :cond_e
    const/4 v1, 0x0

    return-object v1
.end method

.method private blacklist getOption()Landroid/icu/message2/MFDataModel$Option;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 417
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->getPosition()I

    move-result v0

    .line 418
    .local v0, "position":I
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 419
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    .line 420
    .local v1, "identifier":Ljava/lang/String;
    if-nez v1, :cond_16

    .line 421
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2, v0}, Landroid/icu/message2/InputSource;->gotoPosition(I)V

    .line 422
    const/4 v2, 0x0

    return-object v2

    .line 424
    :cond_16
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 425
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v2

    .line 426
    .local v2, "cp":I
    const/16 v3, 0x3d

    if-ne v2, v3, :cond_25

    const/4 v3, 0x1

    goto :goto_26

    :cond_25
    const/4 v3, 0x0

    :goto_26
    const-string v4, "Expected \'=\'"

    invoke-direct {p0, v3, v4}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 428
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getLiteralOrVariableRef()Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;

    move-result-object v3

    .line 429
    .local v3, "litOrVar":Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;
    if-nez v3, :cond_36

    .line 430
    const-string v4, "Options must have a value. An empty string should be quoted."

    invoke-direct {p0, v4}, Landroid/icu/message2/MFParser;->error(Ljava/lang/String;)V

    .line 432
    :cond_36
    new-instance v4, Landroid/icu/message2/MFDataModel$Option;

    invoke-direct {v4, v1, v3}, Landroid/icu/message2/MFDataModel$Option;-><init>(Ljava/lang/String;Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;)V

    return-object v4
.end method

.method private blacklist getOptions()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/message2/MFDataModel$Option;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 401
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 403
    .local v0, "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/message2/MFDataModel$Option;>;"
    :goto_5
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getOption()Landroid/icu/message2/MFDataModel$Option;

    move-result-object v1

    .line 404
    .local v1, "option":Landroid/icu/message2/MFDataModel$Option;
    if-nez v1, :cond_d

    .line 405
    nop

    .line 412
    .end local v1    # "option":Landroid/icu/message2/MFDataModel$Option;
    return-object v0

    .line 407
    .restart local v1    # "option":Landroid/icu/message2/MFDataModel$Option;
    :cond_d
    iget-object v2, v1, Landroid/icu/message2/MFDataModel$Option;->name:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 408
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Duplicated option \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Landroid/icu/message2/MFDataModel$Option;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Landroid/icu/message2/MFParser;->error(Ljava/lang/String;)V

    .line 410
    :cond_33
    iget-object v2, v1, Landroid/icu/message2/MFDataModel$Option;->name:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    .end local v1    # "option":Landroid/icu/message2/MFDataModel$Option;
    goto :goto_5
.end method

.method private blacklist getPattern()Landroid/icu/message2/MFDataModel$Pattern;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 80
    new-instance v0, Landroid/icu/message2/MFDataModel$Pattern;

    invoke-direct {v0}, Landroid/icu/message2/MFDataModel$Pattern;-><init>()V

    .line 82
    .local v0, "pattern":Landroid/icu/message2/MFDataModel$Pattern;
    :goto_5
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getPatternPart()Landroid/icu/message2/MFDataModel$PatternPart;

    move-result-object v1

    .line 83
    .local v1, "part":Landroid/icu/message2/MFDataModel$PatternPart;
    if-nez v1, :cond_d

    .line 84
    nop

    .line 89
    .end local v1    # "part":Landroid/icu/message2/MFDataModel$PatternPart;
    return-object v0

    .line 86
    .restart local v1    # "part":Landroid/icu/message2/MFDataModel$PatternPart;
    :cond_d
    iget-object v2, v0, Landroid/icu/message2/MFDataModel$Pattern;->parts:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    .end local v1    # "part":Landroid/icu/message2/MFDataModel$PatternPart;
    goto :goto_5
.end method

.method private blacklist getPatternPart()Landroid/icu/message2/MFDataModel$PatternPart;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 93
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v0

    .line 94
    .local v0, "cp":I
    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_1c

    .line 103
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getText()Ljava/lang/String;

    move-result-object v1

    .line 104
    .local v1, "plainText":Ljava/lang/String;
    new-instance v2, Landroid/icu/message2/MFDataModel$StringPart;

    invoke-direct {v2, v1}, Landroid/icu/message2/MFDataModel$StringPart;-><init>(Ljava/lang/String;)V

    .line 105
    .local v2, "sp":Landroid/icu/message2/MFDataModel$StringPart;
    return-object v2

    .line 98
    .end local v1    # "plainText":Ljava/lang/String;
    .end local v2    # "sp":Landroid/icu/message2/MFDataModel$StringPart;
    :sswitch_14
    return-object v1

    .line 100
    :sswitch_15
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getPlaceholder()Landroid/icu/message2/MFDataModel$Expression;

    move-result-object v1

    .line 101
    .local v1, "ph":Landroid/icu/message2/MFDataModel$Expression;
    return-object v1

    .line 96
    .end local v1    # "ph":Landroid/icu/message2/MFDataModel$Expression;
    :sswitch_1a
    return-object v1

    nop

    :sswitch_data_1c
    .sparse-switch
        -0x1 -> :sswitch_1a
        0x7b -> :sswitch_15
        0x7d -> :sswitch_14
    .end sparse-switch
.end method

.method private blacklist getPlaceholder()Landroid/icu/message2/MFDataModel$Expression;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 151
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v0

    .line 152
    .local v0, "cp":I
    const/16 v1, 0x7b

    if-eq v0, v1, :cond_c

    .line 153
    const/4 v1, 0x0

    return-object v1

    .line 155
    :cond_c
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->readCodePoint()I

    .line 156
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 157
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v0

    .line 160
    const/16 v1, 0x23

    if-eq v0, v1, :cond_49

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_23

    goto :goto_49

    .line 162
    :cond_23
    const/16 v1, 0x24

    if-ne v0, v1, :cond_2c

    .line 163
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getVariableExpression()Landroid/icu/message2/MFDataModel$VariableExpression;

    move-result-object v1

    .local v1, "result":Landroid/icu/message2/MFDataModel$Expression;
    goto :goto_4d

    .line 164
    .end local v1    # "result":Landroid/icu/message2/MFDataModel$Expression;
    :cond_2c
    invoke-static {v0}, Landroid/icu/message2/StringUtils;->isFunctionSigil(I)Z

    move-result v1

    if-nez v1, :cond_44

    .line 165
    invoke-static {v0}, Landroid/icu/message2/StringUtils;->isPrivateAnnotationSigil(I)Z

    move-result v1

    if-nez v1, :cond_44

    .line 166
    invoke-static {v0}, Landroid/icu/message2/StringUtils;->isReservedAnnotationSigil(I)Z

    move-result v1

    if-eqz v1, :cond_3f

    goto :goto_44

    .line 169
    :cond_3f
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getLiteralExpression()Landroid/icu/message2/MFDataModel$Expression;

    move-result-object v1

    .restart local v1    # "result":Landroid/icu/message2/MFDataModel$Expression;
    goto :goto_4d

    .line 167
    .end local v1    # "result":Landroid/icu/message2/MFDataModel$Expression;
    :cond_44
    :goto_44
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getAnnotationExpression()Landroid/icu/message2/MFDataModel$Expression;

    move-result-object v1

    .restart local v1    # "result":Landroid/icu/message2/MFDataModel$Expression;
    goto :goto_4d

    .line 161
    .end local v1    # "result":Landroid/icu/message2/MFDataModel$Expression;
    :cond_49
    :goto_49
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getMarkup()Landroid/icu/message2/MFDataModel$Markup;

    move-result-object v1

    .line 172
    .restart local v1    # "result":Landroid/icu/message2/MFDataModel$Expression;
    :goto_4d
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 173
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v0

    .line 174
    const/16 v2, 0x7d

    if-ne v0, v2, :cond_5c

    const/4 v2, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v2, 0x0

    :goto_5d
    const-string v3, "Unclosed placeholder"

    invoke-direct {p0, v2, v3}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 176
    return-object v1
.end method

.method private blacklist getQuotedLiteral()Landroid/icu/message2/MFDataModel$Literal;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 472
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 473
    .local v0, "result":Ljava/lang/StringBuilder;
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 474
    .local v1, "cp":I
    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x7c

    if-ne v1, v4, :cond_13

    move v5, v2

    goto :goto_14

    :cond_13
    move v5, v3

    :goto_14
    const-string v6, "expected starting \'|\'"

    invoke-direct {p0, v5, v6}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 476
    :goto_19
    iget-object v5, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v5}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 477
    const/4 v5, -0x1

    if-ne v1, v5, :cond_23

    .line 478
    goto :goto_45

    .line 479
    :cond_23
    invoke-static {v1}, Landroid/icu/message2/StringUtils;->isQuotedChar(I)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 480
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_19

    .line 481
    :cond_2d
    const/16 v5, 0x5c

    if-ne v1, v5, :cond_45

    .line 482
    iget-object v5, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v5}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 483
    if-ne v1, v4, :cond_3b

    move v5, v2

    goto :goto_3c

    :cond_3b
    move v5, v3

    :goto_3c
    const-string v6, "Invalid escape sequence, only \"\\|\" is valid here"

    invoke-direct {p0, v5, v6}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 484
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_19

    .line 490
    :cond_45
    :goto_45
    if-ne v1, v4, :cond_48

    goto :goto_49

    :cond_48
    move v2, v3

    :goto_49
    const-string v3, "expected ending \'|\'"

    invoke-direct {p0, v2, v3}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 492
    new-instance v2, Landroid/icu/message2/MFDataModel$Literal;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/icu/message2/MFDataModel$Literal;-><init>(Ljava/lang/String;)V

    return-object v2
.end method

.method private blacklist getQuotedPattern()Landroid/icu/message2/MFDataModel$Pattern;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 716
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v0

    .line 717
    .local v0, "cp":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x7b

    if-ne v0, v3, :cond_e

    move v4, v1

    goto :goto_f

    :cond_e
    move v4, v2

    :goto_f
    const-string v5, "Expected { for a complex body"

    invoke-direct {p0, v4, v5}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 718
    iget-object v4, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v4}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v0

    .line 719
    if-ne v0, v3, :cond_1e

    move v3, v1

    goto :goto_1f

    :cond_1e
    move v3, v2

    :goto_1f
    const-string v4, "Expected second { for a complex body"

    invoke-direct {p0, v3, v4}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 720
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getPattern()Landroid/icu/message2/MFDataModel$Pattern;

    move-result-object v3

    .line 721
    .local v3, "pattern":Landroid/icu/message2/MFDataModel$Pattern;
    iget-object v4, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v4}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v0

    .line 722
    const/16 v4, 0x7d

    if-ne v0, v4, :cond_34

    move v5, v1

    goto :goto_35

    :cond_34
    move v5, v2

    :goto_35
    const-string v6, "Expected } to end a complex body"

    invoke-direct {p0, v5, v6}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 723
    iget-object v5, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v5}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v0

    .line 724
    if-ne v0, v4, :cond_43

    goto :goto_44

    :cond_43
    move v1, v2

    :goto_44
    const-string v2, "Expected second } to end a complex body"

    invoke-direct {p0, v1, v2}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 725
    return-object v3
.end method

.method private blacklist getReservedBody()Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 350
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipWhitespaces()I

    move-result v0

    .line 351
    .local v0, "spaceCount":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 353
    .local v1, "result":Ljava/lang/StringBuilder;
    :goto_9
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v2

    .line 354
    .local v2, "cp":I
    invoke-static {v2}, Landroid/icu/message2/StringUtils;->isReservedChar(I)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 355
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_4c

    .line 356
    :cond_19
    const/16 v3, 0x5c

    const/16 v4, 0x7c

    const/4 v5, 0x1

    if-ne v2, v3, :cond_3b

    .line 357
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v2

    .line 358
    const/16 v3, 0x7b

    if-eq v2, v3, :cond_32

    if-eq v2, v4, :cond_32

    const/16 v3, 0x7d

    if-ne v2, v3, :cond_31

    goto :goto_32

    :cond_31
    const/4 v5, 0x0

    :cond_32
    :goto_32
    const-string v3, "Invalid escape sequence. Only \\{, \\| and \\} are valid here."

    invoke-direct {p0, v5, v3}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 361
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_4c

    .line 362
    :cond_3b
    if-ne v2, v4, :cond_4d

    .line 363
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3, v5}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 364
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getQuotedLiteral()Landroid/icu/message2/MFDataModel$Literal;

    move-result-object v3

    .line 365
    .local v3, "quoted":Landroid/icu/message2/MFDataModel$Literal;
    iget-object v4, v3, Landroid/icu/message2/MFDataModel$Literal;->value:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 366
    .end local v3    # "quoted":Landroid/icu/message2/MFDataModel$Literal;
    nop

    .line 377
    .end local v2    # "cp":I
    :goto_4c
    goto :goto_9

    .line 366
    .restart local v2    # "cp":I
    :cond_4d
    const/4 v3, -0x1

    if-ne v2, v3, :cond_55

    .line 367
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 369
    :cond_55
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_65

    .line 370
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {v3, v4}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 371
    const-string v3, ""

    return-object v3

    .line 373
    :cond_65
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3, v5}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 374
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private blacklist getText()Ljava/lang/String;
    .registers 8

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 112
    .local v0, "result":Ljava/lang/StringBuilder;
    :goto_5
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 113
    .local v1, "cp":I
    const/4 v2, 0x1

    sparse-switch v1, :sswitch_data_5e

    .line 131
    invoke-static {v1}, Landroid/icu/message2/StringUtils;->isContentChar(I)Z

    move-result v3

    if-nez v3, :cond_5a

    invoke-static {v1}, Landroid/icu/message2/StringUtils;->isWhitespace(I)Z

    move-result v3

    if-eqz v3, :cond_50

    goto :goto_5a

    .line 117
    :sswitch_1c
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 118
    const/16 v3, 0x5c

    if-eq v1, v3, :cond_43

    const/16 v4, 0x7b

    if-eq v1, v4, :cond_43

    const/16 v4, 0x7c

    const/4 v5, 0x0

    if-ne v1, v4, :cond_31

    move v4, v2

    goto :goto_32

    :cond_31
    move v4, v5

    :goto_32
    const/16 v6, 0x7d

    if-ne v1, v6, :cond_37

    goto :goto_38

    :cond_37
    move v2, v5

    :goto_38
    or-int/2addr v2, v4

    if-eqz v2, :cond_3c

    goto :goto_43

    .line 121
    :cond_3c
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 122
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 124
    goto :goto_5d

    .line 119
    :cond_43
    :goto_43
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_5d

    .line 128
    :sswitch_47
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 129
    goto :goto_5d

    .line 115
    :sswitch_4b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 134
    :cond_50
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v3, v2}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 135
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 132
    :cond_5a
    :goto_5a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 138
    .end local v1    # "cp":I
    :goto_5d
    goto :goto_5

    :sswitch_data_5e
    .sparse-switch
        -0x1 -> :sswitch_4b
        0x2e -> :sswitch_47
        0x40 -> :sswitch_47
        0x5c -> :sswitch_1c
        0x7c -> :sswitch_47
    .end sparse-switch
.end method

.method private blacklist getUnQuotedLiteral()Landroid/icu/message2/MFDataModel$Literal;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 496
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 497
    .local v0, "name":Ljava/lang/String;
    if-eqz v0, :cond_c

    .line 498
    new-instance v1, Landroid/icu/message2/MFDataModel$Literal;

    invoke-direct {v1, v0}, Landroid/icu/message2/MFDataModel$Literal;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 500
    :cond_c
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getNumberLiteral()Landroid/icu/message2/MFDataModel$Literal;

    move-result-object v1

    return-object v1
.end method

.method private blacklist getVariableExpression()Landroid/icu/message2/MFDataModel$VariableExpression;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 255
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getVariableRef()Landroid/icu/message2/MFDataModel$VariableRef;

    move-result-object v0

    .line 256
    .local v0, "variableRef":Landroid/icu/message2/MFDataModel$VariableRef;
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getAnnotation()Landroid/icu/message2/MFDataModel$Annotation;

    move-result-object v1

    .line 257
    .local v1, "annotation":Landroid/icu/message2/MFDataModel$Annotation;
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getAttributes()Ljava/util/List;

    move-result-object v2

    .line 259
    .local v2, "attributes":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Attribute;>;"
    new-instance v3, Landroid/icu/message2/MFDataModel$VariableExpression;

    invoke-direct {v3, v0, v1, v2}, Landroid/icu/message2/MFDataModel$VariableExpression;-><init>(Landroid/icu/message2/MFDataModel$VariableRef;Landroid/icu/message2/MFDataModel$Annotation;Ljava/util/List;)V

    return-object v3
.end method

.method private blacklist getVariableRef()Landroid/icu/message2/MFDataModel$VariableRef;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 460
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v0

    .line 461
    .local v0, "cp":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x24

    if-eq v0, v3, :cond_16

    .line 462
    if-ne v0, v3, :cond_10

    move v3, v1

    goto :goto_11

    :cond_10
    move v3, v2

    :goto_11
    const-string v4, "We can\'t get here"

    invoke-direct {p0, v3, v4}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 466
    :cond_16
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 467
    .local v3, "name":Ljava/lang/String;
    if-eqz v3, :cond_1d

    goto :goto_1e

    :cond_1d
    move v1, v2

    :goto_1e
    const-string v2, "Invalid variable reference following $"

    invoke-direct {p0, v1, v2}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 468
    new-instance v1, Landroid/icu/message2/MFDataModel$VariableRef;

    invoke-direct {v1, v3}, Landroid/icu/message2/MFDataModel$VariableRef;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method private blacklist getVariant()Landroid/icu/message2/MFDataModel$Variant;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 608
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 612
    .local v0, "keys":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;>;"
    :goto_5
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v1}, Landroid/icu/message2/MFParser;->getKey(Z)Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;

    move-result-object v1

    .line 613
    .local v1, "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    if-nez v1, :cond_33

    .line 614
    nop

    .line 618
    .end local v1    # "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 619
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->atEnd()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 620
    nop

    .line 621
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    .line 620
    const-string v2, "After selector keys it is mandatory to have a pattern."

    invoke-direct {p0, v1, v2}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 622
    const/4 v1, 0x0

    return-object v1

    .line 624
    :cond_29
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getQuotedPattern()Landroid/icu/message2/MFDataModel$Pattern;

    move-result-object v1

    .line 625
    .local v1, "pattern":Landroid/icu/message2/MFDataModel$Pattern;
    new-instance v2, Landroid/icu/message2/MFDataModel$Variant;

    invoke-direct {v2, v0, v1}, Landroid/icu/message2/MFDataModel$Variant;-><init>(Ljava/util/List;Landroid/icu/message2/MFDataModel$Pattern;)V

    return-object v2

    .line 616
    .local v1, "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    :cond_33
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 617
    .end local v1    # "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    goto :goto_5
.end method

.method public static blacklist parse(Ljava/lang/String;)Landroid/icu/message2/MFDataModel$Message;
    .registers 2
    .param p0, "input"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 45
    new-instance v0, Landroid/icu/message2/MFParser;

    invoke-direct {v0, p0}, Landroid/icu/message2/MFParser;-><init>(Ljava/lang/String;)V

    invoke-direct {v0}, Landroid/icu/message2/MFParser;->parseImpl()Landroid/icu/message2/MFDataModel$Message;

    move-result-object v0

    return-object v0
.end method

.method private blacklist parseImpl()Landroid/icu/message2/MFDataModel$Message;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v0}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v0

    .line 52
    .local v0, "cp":I
    const/16 v1, 0x2e

    if-ne v0, v1, :cond_f

    .line 53
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getComplexMessage()Landroid/icu/message2/MFDataModel$Message;

    move-result-object v1

    .local v1, "result":Landroid/icu/message2/MFDataModel$Message;
    goto :goto_5b

    .line 54
    .end local v1    # "result":Landroid/icu/message2/MFDataModel$Message;
    :cond_f
    const/16 v1, 0x7b

    if-ne v0, v1, :cond_4c

    .line 55
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v0

    .line 56
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->peekChar()I

    move-result v0

    .line 57
    const/4 v2, 0x1

    if-ne v0, v1, :cond_37

    .line 58
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1, v2}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 59
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getQuotedPattern()Landroid/icu/message2/MFDataModel$Pattern;

    move-result-object v1

    .line 60
    .local v1, "pattern":Landroid/icu/message2/MFDataModel$Pattern;
    new-instance v2, Landroid/icu/message2/MFDataModel$PatternMessage;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v2, v3, v1}, Landroid/icu/message2/MFDataModel$PatternMessage;-><init>(Ljava/util/List;Landroid/icu/message2/MFDataModel$Pattern;)V

    move-object v1, v2

    .line 61
    .local v1, "result":Landroid/icu/message2/MFDataModel$Message;
    goto :goto_5b

    .line 62
    .end local v1    # "result":Landroid/icu/message2/MFDataModel$Message;
    :cond_37
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1, v2}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 63
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getPattern()Landroid/icu/message2/MFDataModel$Pattern;

    move-result-object v1

    .line 64
    .local v1, "pattern":Landroid/icu/message2/MFDataModel$Pattern;
    new-instance v2, Landroid/icu/message2/MFDataModel$PatternMessage;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v2, v3, v1}, Landroid/icu/message2/MFDataModel$PatternMessage;-><init>(Ljava/util/List;Landroid/icu/message2/MFDataModel$Pattern;)V

    move-object v1, v2

    .line 65
    .local v1, "result":Landroid/icu/message2/MFDataModel$Message;
    goto :goto_5b

    .line 67
    .end local v1    # "result":Landroid/icu/message2/MFDataModel$Message;
    :cond_4c
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->getPattern()Landroid/icu/message2/MFDataModel$Pattern;

    move-result-object v1

    .line 68
    .local v1, "pattern":Landroid/icu/message2/MFDataModel$Pattern;
    new-instance v2, Landroid/icu/message2/MFDataModel$PatternMessage;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v2, v3, v1}, Landroid/icu/message2/MFDataModel$PatternMessage;-><init>(Ljava/util/List;Landroid/icu/message2/MFDataModel$Pattern;)V

    move-object v1, v2

    .line 70
    .local v1, "result":Landroid/icu/message2/MFDataModel$Message;
    :goto_5b
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipOptionalWhitespaces()V

    .line 71
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->atEnd()Z

    move-result v2

    const-string v3, "Content detected after the end of the message."

    invoke-direct {p0, v2, v3}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 72
    new-instance v2, Landroid/icu/message2/MFDataModelValidator;

    invoke-direct {v2, v1}, Landroid/icu/message2/MFDataModelValidator;-><init>(Landroid/icu/message2/MFDataModel$Message;)V

    invoke-virtual {v2}, Landroid/icu/message2/MFDataModelValidator;->validate()Z

    .line 73
    return-object v1
.end method

.method private blacklist peekWithRegExp(Ljava/util/regex/Pattern;)Ljava/lang/String;
    .registers 7
    .param p1, "pattern"    # Ljava/util/regex/Pattern;

    .line 780
    new-instance v0, Landroid/icu/message2/StringView;

    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    iget-object v1, v1, Landroid/icu/message2/InputSource;->buffer:Ljava/lang/String;

    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v2}, Landroid/icu/message2/InputSource;->getPosition()I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/icu/message2/StringView;-><init>(Ljava/lang/String;I)V

    .line 781
    .local v0, "sv":Landroid/icu/message2/StringView;
    invoke-virtual {p1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 782
    .local v1, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    .line 783
    .local v2, "found":Z
    if-eqz v2, :cond_2b

    .line 784
    iget-object v3, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/icu/message2/InputSource;->skip(I)V

    .line 785
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 787
    :cond_2b
    const/4 v3, 0x0

    return-object v3
.end method

.method private blacklist skipMandatoryWhitespaces()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/icu/message2/MFParseException;
        }
    .end annotation

    .line 517
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipWhitespaces()I

    move-result v0

    .line 518
    .local v0, "count":I
    if-lez v0, :cond_8

    const/4 v1, 0x1

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    const-string v2, "Space expected"

    invoke-direct {p0, v1, v2}, Landroid/icu/message2/MFParser;->checkCondition(ZLjava/lang/String;)V

    .line 519
    return-void
.end method

.method private blacklist skipOptionalWhitespaces()V
    .registers 1

    .line 522
    invoke-direct {p0}, Landroid/icu/message2/MFParser;->skipWhitespaces()I

    .line 523
    return-void
.end method

.method private blacklist skipWhitespaces()I
    .registers 5

    .line 526
    const/4 v0, 0x0

    .line 528
    .local v0, "skipCount":I
    :goto_1
    iget-object v1, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    invoke-virtual {v1}, Landroid/icu/message2/InputSource;->readCodePoint()I

    move-result v1

    .line 529
    .local v1, "cp":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_b

    .line 530
    return v0

    .line 532
    :cond_b
    invoke-static {v1}, Landroid/icu/message2/StringUtils;->isWhitespace(I)Z

    move-result v2

    if-nez v2, :cond_18

    .line 533
    iget-object v2, p0, Landroid/icu/message2/MFParser;->input:Landroid/icu/message2/InputSource;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/icu/message2/InputSource;->backup(I)V

    .line 534
    return v0

    .line 536
    :cond_18
    nop

    .end local v1    # "cp":I
    add-int/lit8 v0, v0, 0x1

    .line 537
    goto :goto_1
.end method
