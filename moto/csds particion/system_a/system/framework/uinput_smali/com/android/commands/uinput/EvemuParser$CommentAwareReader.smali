.class Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;
.super Ljava/lang/Object;
.source "EvemuParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/commands/uinput/EvemuParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CommentAwareReader"
.end annotation


# instance fields
.field private mNextLine:Ljava/lang/String;

.field private mPreviousLine:Ljava/lang/String;

.field private final mReader:Ljava/io/LineNumberReader;


# direct methods
.method constructor <init>(Ljava/io/LineNumberReader;)V
    .registers 3
    .param p1, "in"    # Ljava/io/LineNumberReader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->mReader:Ljava/io/LineNumberReader;

    .line 56
    invoke-direct {p0}, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->findNextLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->mNextLine:Ljava/lang/String;

    .line 57
    return-void
.end method

.method private findNextLine()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    const-string v0, ""

    .line 61
    .local v0, "line":Ljava/lang/String;
    :goto_2
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_19

    .line 62
    iget-object v1, p0, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->mReader:Ljava/io/LineNumberReader;

    invoke-virtual {v1}, Ljava/io/LineNumberReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 63
    .local v1, "unstrippedLine":Ljava/lang/String;
    if-nez v1, :cond_14

    .line 65
    const/4 v2, 0x0

    return-object v2

    .line 67
    :cond_14
    invoke-static {v1}, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->stripComments(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 68
    .end local v1    # "unstrippedLine":Ljava/lang/String;
    goto :goto_2

    .line 69
    :cond_19
    return-object v0
.end method

.method private static stripComments(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "line"    # Ljava/lang/String;

    .line 73
    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 76
    .local v0, "index":I
    if-ltz v0, :cond_1b

    const-string v1, "N: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_1b

    .line 79
    :cond_11
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->strip()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 77
    :cond_1b
    :goto_1b
    return-object p0
.end method


# virtual methods
.method public advance()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->mNextLine:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->mPreviousLine:Ljava/lang/String;

    .line 95
    invoke-direct {p0}, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->findNextLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->mNextLine:Ljava/lang/String;

    .line 96
    return-void
.end method

.method public getPreviousLine()Ljava/lang/String;
    .registers 2

    .line 104
    iget-object v0, p0, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->mPreviousLine:Ljava/lang/String;

    return-object v0
.end method

.method public getPreviousLineNumber()I
    .registers 2

    .line 109
    iget-object v0, p0, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->mReader:Ljava/io/LineNumberReader;

    invoke-virtual {v0}, Ljava/io/LineNumberReader;->getLineNumber()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public isAtEndOfFile()Z
    .registers 2

    .line 99
    iget-object v0, p0, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->mNextLine:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public peekLine()Ljava/lang/String;
    .registers 2

    .line 89
    iget-object v0, p0, Lcom/android/commands/uinput/EvemuParser$CommentAwareReader;->mNextLine:Ljava/lang/String;

    return-object v0
.end method
