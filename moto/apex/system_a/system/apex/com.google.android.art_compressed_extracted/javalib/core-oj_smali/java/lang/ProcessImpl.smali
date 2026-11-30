.class final Ljava/lang/ProcessImpl;
.super Ljava/lang/Object;
.source "ProcessImpl.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 41
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist start([Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;[Ljava/lang/ProcessBuilder$Redirect;Z)Ljava/lang/Process;
    .registers 25
    .param p0, "cmdarray"    # [Ljava/lang/String;
    .param p2, "dir"    # Ljava/lang/String;
    .param p3, "redirects"    # [Ljava/lang/ProcessBuilder$Redirect;
    .param p4, "redirectErrorStream"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/ProcessBuilder$Redirect;",
            "Z)",
            "Ljava/lang/Process;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    .local p1, "environment":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v1, p0

    .line 72
    array-length v0, v1

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    new-array v3, v0, [[B

    .line 73
    .local v3, "args":[[B
    array-length v0, v3

    .line 74
    .local v0, "size":I
    const/4 v4, 0x0

    move/from16 v19, v4

    move v4, v0

    move/from16 v0, v19

    .local v0, "i":I
    .local v4, "size":I
    :goto_e
    array-length v5, v3

    if-ge v0, v5, :cond_22

    .line 75
    add-int/lit8 v5, v0, 0x1

    aget-object v5, v1, v5

    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    aput-object v5, v3, v0

    .line 76
    aget-object v5, v3, v0

    array-length v5, v5

    add-int/2addr v4, v5

    .line 74
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_22
    nop

    .line 78
    .end local v0    # "i":I
    new-array v7, v4, [B

    .line 79
    .local v7, "argBlock":[B
    const/4 v0, 0x0

    .line 80
    .restart local v0    # "i":I
    array-length v5, v3

    const/4 v6, 0x0

    move v14, v0

    move v0, v6

    .end local v0    # "i":I
    .local v14, "i":I
    :goto_2a
    if-ge v0, v5, :cond_38

    aget-object v8, v3, v0

    .line 81
    .local v8, "arg":[B
    array-length v9, v8

    invoke-static {v8, v6, v7, v14, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 82
    array-length v9, v8

    add-int/2addr v9, v2

    add-int/2addr v14, v9

    .line 80
    .end local v8    # "arg":[B
    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 86
    :cond_38
    new-array v15, v2, [I

    .line 87
    .local v15, "envc":[I
    move-object/from16 v5, p1

    invoke-static {v5, v15}, Ljava/lang/ProcessEnvironment;->toEnvironmentBlock(Ljava/util/Map;[I)[B

    move-result-object v9

    .line 91
    .local v9, "envBlock":[B
    const/4 v8, 0x0

    .line 92
    .local v8, "f0":Ljava/io/FileInputStream;
    const/4 v10, 0x0

    .line 93
    .local v10, "f1":Ljava/io/FileOutputStream;
    const/4 v11, 0x0

    .line 96
    .local v11, "f2":Ljava/io/FileOutputStream;
    const/4 v0, -0x1

    if-nez p3, :cond_55

    .line 97
    :try_start_46
    filled-new-array {v0, v0, v0}, [I

    move-result-object v0

    move-object v12, v0

    move-object v2, v8

    move-object/from16 v16, v10

    move-object/from16 v17, v11

    .local v0, "std_fds":[I
    goto/16 :goto_ed

    .line 147
    .end local v0    # "std_fds":[I
    :catchall_52
    move-exception v0

    goto/16 :goto_136

    .line 99
    :cond_55
    const/4 v12, 0x3

    new-array v12, v12, [I

    .line 101
    .local v12, "std_fds":[I
    aget-object v13, p3, v6

    move/from16 v16, v0

    sget-object v0, Ljava/lang/ProcessBuilder$Redirect;->PIPE:Ljava/lang/ProcessBuilder$Redirect;

    if-ne v13, v0, :cond_63

    .line 102
    aput v16, v12, v6

    goto :goto_82

    .line 103
    :cond_63
    aget-object v0, p3, v6

    sget-object v13, Ljava/lang/ProcessBuilder$Redirect;->INHERIT:Ljava/lang/ProcessBuilder$Redirect;

    if-ne v0, v13, :cond_6c

    .line 104
    aput v6, v12, v6

    goto :goto_82

    .line 106
    :cond_6c
    new-instance v0, Ljava/io/FileInputStream;

    aget-object v13, p3, v6

    invoke-virtual {v13}, Ljava/lang/ProcessBuilder$Redirect;->file()Ljava/io/File;

    move-result-object v13

    invoke-direct {v0, v13}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v8, v0

    .line 109
    invoke-virtual {v8}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->getInt$()I

    move-result v0

    aput v0, v12, v6

    .line 112
    :goto_82
    aget-object v0, p3, v2

    sget-object v13, Ljava/lang/ProcessBuilder$Redirect;->PIPE:Ljava/lang/ProcessBuilder$Redirect;

    if-ne v0, v13, :cond_8b

    .line 113
    aput v16, v12, v2

    goto :goto_b2

    .line 114
    :cond_8b
    aget-object v0, p3, v2

    sget-object v13, Ljava/lang/ProcessBuilder$Redirect;->INHERIT:Ljava/lang/ProcessBuilder$Redirect;

    if-ne v0, v13, :cond_94

    .line 115
    aput v2, v12, v2

    goto :goto_b2

    .line 117
    :cond_94
    new-instance v0, Ljava/io/FileOutputStream;

    aget-object v13, p3, v2

    invoke-virtual {v13}, Ljava/lang/ProcessBuilder$Redirect;->file()Ljava/io/File;

    move-result-object v13

    aget-object v17, p3, v2

    .line 118
    move/from16 v18, v2

    invoke-virtual/range {v17 .. v17}, Ljava/lang/ProcessBuilder$Redirect;->append()Z

    move-result v2

    invoke-direct {v0, v13, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    move-object v10, v0

    .line 121
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->getInt$()I

    move-result v0

    aput v0, v12, v18

    .line 124
    :goto_b2
    const/4 v0, 0x2

    aget-object v2, p3, v0

    sget-object v13, Ljava/lang/ProcessBuilder$Redirect;->PIPE:Ljava/lang/ProcessBuilder$Redirect;

    if-ne v2, v13, :cond_bc

    .line 125
    aput v16, v12, v0

    goto :goto_c4

    .line 126
    :cond_bc
    aget-object v2, p3, v0

    sget-object v13, Ljava/lang/ProcessBuilder$Redirect;->INHERIT:Ljava/lang/ProcessBuilder$Redirect;

    if-ne v2, v13, :cond_ca

    .line 127
    aput v0, v12, v0

    .line 137
    :goto_c4
    move-object v2, v8

    move-object/from16 v16, v10

    move-object/from16 v17, v11

    goto :goto_ed

    .line 129
    :cond_ca
    new-instance v2, Ljava/io/FileOutputStream;

    aget-object v13, p3, v0

    invoke-virtual {v13}, Ljava/lang/ProcessBuilder$Redirect;->file()Ljava/io/File;

    move-result-object v13

    aget-object v16, p3, v0

    .line 130
    move/from16 v17, v0

    invoke-virtual/range {v16 .. v16}, Ljava/lang/ProcessBuilder$Redirect;->append()Z

    move-result v0

    invoke-direct {v2, v13, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    move-object v11, v2

    .line 133
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->getInt$()I

    move-result v0

    aput v0, v12, v17
    :try_end_e8
    .catchall {:try_start_46 .. :try_end_e8} :catchall_52

    move-object v2, v8

    move-object/from16 v16, v10

    move-object/from16 v17, v11

    .line 137
    .end local v8    # "f0":Ljava/io/FileInputStream;
    .end local v10    # "f1":Ljava/io/FileOutputStream;
    .end local v11    # "f2":Ljava/io/FileOutputStream;
    .local v2, "f0":Ljava/io/FileInputStream;
    .local v16, "f1":Ljava/io/FileOutputStream;
    .local v17, "f2":Ljava/io/FileOutputStream;
    :goto_ed
    :try_start_ed
    new-instance v5, Ljava/lang/UNIXProcess;

    aget-object v0, v1, v6

    .line 138
    invoke-static {v0}, Ljava/lang/ProcessImpl;->toCString(Ljava/lang/String;)[B

    move-result-object v0

    array-length v8, v3

    aget v10, v15, v6

    .line 141
    invoke-static/range {p2 .. p2}, Ljava/lang/ProcessImpl;->toCString(Ljava/lang/String;)[B

    move-result-object v11

    move/from16 v13, p4

    move-object v6, v0

    invoke-direct/range {v5 .. v13}, Ljava/lang/UNIXProcess;-><init>([B[BI[BI[B[IZ)V
    :try_end_102
    .catchall {:try_start_ed .. :try_end_102} :catchall_130

    .line 147
    if-eqz v2, :cond_11c

    :try_start_104
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_107
    .catchall {:try_start_104 .. :try_end_107} :catchall_108

    goto :goto_11c

    .line 149
    :catchall_108
    move-exception v0

    if-eqz v16, :cond_116

    :try_start_10b
    invoke-virtual/range {v16 .. v16}, Ljava/io/FileOutputStream;->close()V
    :try_end_10e
    .catchall {:try_start_10b .. :try_end_10e} :catchall_10f

    goto :goto_116

    .line 150
    :catchall_10f
    move-exception v0

    if-eqz v17, :cond_115

    invoke-virtual/range {v17 .. v17}, Ljava/io/FileOutputStream;->close()V

    :cond_115
    throw v0

    :cond_116
    :goto_116
    if-eqz v17, :cond_11b

    invoke-virtual/range {v17 .. v17}, Ljava/io/FileOutputStream;->close()V

    .line 151
    :cond_11b
    throw v0

    .line 149
    :cond_11c
    :goto_11c
    if-eqz v16, :cond_129

    :try_start_11e
    invoke-virtual/range {v16 .. v16}, Ljava/io/FileOutputStream;->close()V
    :try_end_121
    .catchall {:try_start_11e .. :try_end_121} :catchall_122

    goto :goto_129

    .line 150
    :catchall_122
    move-exception v0

    if-eqz v17, :cond_128

    invoke-virtual/range {v17 .. v17}, Ljava/io/FileOutputStream;->close()V

    :cond_128
    throw v0

    :cond_129
    :goto_129
    if-eqz v17, :cond_12e

    invoke-virtual/range {v17 .. v17}, Ljava/io/FileOutputStream;->close()V

    .line 151
    :cond_12e
    nop

    .line 137
    return-object v5

    .line 147
    .end local v12    # "std_fds":[I
    :catchall_130
    move-exception v0

    move-object v8, v2

    move-object/from16 v10, v16

    move-object/from16 v11, v17

    .end local v2    # "f0":Ljava/io/FileInputStream;
    .end local v16    # "f1":Ljava/io/FileOutputStream;
    .end local v17    # "f2":Ljava/io/FileOutputStream;
    .restart local v8    # "f0":Ljava/io/FileInputStream;
    .restart local v10    # "f1":Ljava/io/FileOutputStream;
    .restart local v11    # "f2":Ljava/io/FileOutputStream;
    :goto_136
    if-eqz v8, :cond_150

    :try_start_138
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_13b
    .catchall {:try_start_138 .. :try_end_13b} :catchall_13c

    goto :goto_150

    .line 149
    :catchall_13c
    move-exception v0

    if-eqz v10, :cond_14a

    :try_start_13f
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V
    :try_end_142
    .catchall {:try_start_13f .. :try_end_142} :catchall_143

    goto :goto_14a

    .line 150
    :catchall_143
    move-exception v0

    if-eqz v11, :cond_149

    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    :cond_149
    throw v0

    :cond_14a
    :goto_14a
    if-eqz v11, :cond_14f

    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    .line 151
    :cond_14f
    throw v0

    .line 149
    :cond_150
    :goto_150
    if-eqz v10, :cond_15d

    :try_start_152
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V
    :try_end_155
    .catchall {:try_start_152 .. :try_end_155} :catchall_156

    goto :goto_15d

    .line 150
    :catchall_156
    move-exception v0

    if-eqz v11, :cond_15c

    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    :cond_15c
    throw v0

    :cond_15d
    :goto_15d
    if-eqz v11, :cond_162

    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    .line 151
    :cond_162
    nop

    .line 152
    throw v0
.end method

.method private static blacklist toCString(Ljava/lang/String;)[B
    .registers 5
    .param p0, "s"    # Ljava/lang/String;

    .line 49
    if-nez p0, :cond_4

    .line 50
    const/4 v0, 0x0

    return-object v0

    .line 51
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 52
    .local v0, "bytes":[B
    array-length v1, v0

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [B

    .line 53
    .local v1, "result":[B
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 56
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    aput-byte v3, v1, v2

    .line 57
    return-object v1
.end method
