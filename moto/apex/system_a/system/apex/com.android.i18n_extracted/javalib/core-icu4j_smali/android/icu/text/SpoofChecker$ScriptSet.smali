.class Landroid/icu/text/SpoofChecker$ScriptSet;
.super Ljava/util/BitSet;
.source "SpoofChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/text/SpoofChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ScriptSet"
.end annotation


# static fields
.field private static final whitelist serialVersionUID:J = 0x1L


# direct methods
.method constructor greylist-max-r <init>()V
    .registers 1

    .line 2086
    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    .line 2087
    return-void
.end method


# virtual methods
.method public greylist-max-r and(I)V
    .registers 4
    .param p1, "script"    # I

    .line 2091
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/icu/text/SpoofChecker$ScriptSet;->clear(II)V

    .line 2092
    add-int/lit8 v0, p1, 0x1

    const/16 v1, 0xc9

    invoke-virtual {p0, v0, v1}, Landroid/icu/text/SpoofChecker$ScriptSet;->clear(II)V

    .line 2093
    return-void
.end method

.method public greylist-max-o appendStringTo(Ljava/lang/StringBuilder;)V
    .registers 4
    .param p1, "sb"    # Ljava/lang/StringBuilder;

    .line 2106
    const-string v0, "{ "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2107
    invoke-virtual {p0}, Landroid/icu/text/SpoofChecker$ScriptSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 2108
    const-string v0, "- "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_37

    .line 2109
    :cond_11
    invoke-virtual {p0}, Landroid/icu/text/SpoofChecker$ScriptSet;->isFull()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 2110
    const-string v0, "* "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_37

    .line 2112
    :cond_1d
    const/4 v0, 0x0

    .local v0, "script":I
    :goto_1e
    const/16 v1, 0xc9

    if-ge v0, v1, :cond_37

    .line 2113
    invoke-virtual {p0, v0}, Landroid/icu/text/SpoofChecker$ScriptSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 2114
    invoke-static {v0}, Landroid/icu/lang/UScript;->getShortName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2115
    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2112
    :cond_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 2119
    .end local v0    # "script":I
    :cond_37
    :goto_37
    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2120
    return-void
.end method

.method public greylist-max-r isFull()Z
    .registers 3

    .line 2102
    invoke-virtual {p0}, Landroid/icu/text/SpoofChecker$ScriptSet;->cardinality()I

    move-result v0

    const/16 v1, 0xc9

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public greylist-max-r setAll()V
    .registers 3

    .line 2097
    const/4 v0, 0x0

    const/16 v1, 0xc9

    invoke-virtual {p0, v0, v1}, Landroid/icu/text/SpoofChecker$ScriptSet;->set(II)V

    .line 2098
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 2124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2125
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "<ScriptSet "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2126
    invoke-virtual {p0, v0}, Landroid/icu/text/SpoofChecker$ScriptSet;->appendStringTo(Ljava/lang/StringBuilder;)V

    .line 2127
    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2128
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
