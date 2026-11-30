.class final Landroid/media/internal/exo/extractor/mp4/MetadataUtil;
.super Ljava/lang/Object;
.source "MetadataUtil.java"


# static fields
.field static final blacklist STANDARD_GENRES:[Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 193

    .line 82
    const-string v191, "Garage Rock"

    const-string v192, "Psybient"

    const-string v1, "Blues"

    const-string v2, "Classic Rock"

    const-string v3, "Country"

    const-string v4, "Dance"

    const-string v5, "Disco"

    const-string v6, "Funk"

    const-string v7, "Grunge"

    const-string v8, "Hip-Hop"

    const-string v9, "Jazz"

    const-string v10, "Metal"

    const-string v11, "New Age"

    const-string v12, "Oldies"

    const-string v13, "Other"

    const-string v14, "Pop"

    const-string v15, "R&B"

    const-string v16, "Rap"

    const-string v17, "Reggae"

    const-string v18, "Rock"

    const-string v19, "Techno"

    const-string v20, "Industrial"

    const-string v21, "Alternative"

    const-string v22, "Ska"

    const-string v23, "Death Metal"

    const-string v24, "Pranks"

    const-string v25, "Soundtrack"

    const-string v26, "Euro-Techno"

    const-string v27, "Ambient"

    const-string v28, "Trip-Hop"

    const-string v29, "Vocal"

    const-string v30, "Jazz+Funk"

    const-string v31, "Fusion"

    const-string v32, "Trance"

    const-string v33, "Classical"

    const-string v34, "Instrumental"

    const-string v35, "Acid"

    const-string v36, "House"

    const-string v37, "Game"

    const-string v38, "Sound Clip"

    const-string v39, "Gospel"

    const-string v40, "Noise"

    const-string v41, "AlternRock"

    const-string v42, "Bass"

    const-string v43, "Soul"

    const-string v44, "Punk"

    const-string v45, "Space"

    const-string v46, "Meditative"

    const-string v47, "Instrumental Pop"

    const-string v48, "Instrumental Rock"

    const-string v49, "Ethnic"

    const-string v50, "Gothic"

    const-string v51, "Darkwave"

    const-string v52, "Techno-Industrial"

    const-string v53, "Electronic"

    const-string v54, "Pop-Folk"

    const-string v55, "Eurodance"

    const-string v56, "Dream"

    const-string v57, "Southern Rock"

    const-string v58, "Comedy"

    const-string v59, "Cult"

    const-string v60, "Gangsta"

    const-string v61, "Top 40"

    const-string v62, "Christian Rap"

    const-string v63, "Pop/Funk"

    const-string v64, "Jungle"

    const-string v65, "Native American"

    const-string v66, "Cabaret"

    const-string v67, "New Wave"

    const-string v68, "Psychadelic"

    const-string v69, "Rave"

    const-string v70, "Showtunes"

    const-string v71, "Trailer"

    const-string v72, "Lo-Fi"

    const-string v73, "Tribal"

    const-string v74, "Acid Punk"

    const-string v75, "Acid Jazz"

    const-string v76, "Polka"

    const-string v77, "Retro"

    const-string v78, "Musical"

    const-string v79, "Rock & Roll"

    const-string v80, "Hard Rock"

    const-string v81, "Folk"

    const-string v82, "Folk-Rock"

    const-string v83, "National Folk"

    const-string v84, "Swing"

    const-string v85, "Fast Fusion"

    const-string v86, "Bebob"

    const-string v87, "Latin"

    const-string v88, "Revival"

    const-string v89, "Celtic"

    const-string v90, "Bluegrass"

    const-string v91, "Avantgarde"

    const-string v92, "Gothic Rock"

    const-string v93, "Progressive Rock"

    const-string v94, "Psychedelic Rock"

    const-string v95, "Symphonic Rock"

    const-string v96, "Slow Rock"

    const-string v97, "Big Band"

    const-string v98, "Chorus"

    const-string v99, "Easy Listening"

    const-string v100, "Acoustic"

    const-string v101, "Humour"

    const-string v102, "Speech"

    const-string v103, "Chanson"

    const-string v104, "Opera"

    const-string v105, "Chamber Music"

    const-string v106, "Sonata"

    const-string v107, "Symphony"

    const-string v108, "Booty Bass"

    const-string v109, "Primus"

    const-string v110, "Porn Groove"

    const-string v111, "Satire"

    const-string v112, "Slow Jam"

    const-string v113, "Club"

    const-string v114, "Tango"

    const-string v115, "Samba"

    const-string v116, "Folklore"

    const-string v117, "Ballad"

    const-string v118, "Power Ballad"

    const-string v119, "Rhythmic Soul"

    const-string v120, "Freestyle"

    const-string v121, "Duet"

    const-string v122, "Punk Rock"

    const-string v123, "Drum Solo"

    const-string v124, "A capella"

    const-string v125, "Euro-House"

    const-string v126, "Dance Hall"

    const-string v127, "Goa"

    const-string v128, "Drum & Bass"

    const-string v129, "Club-House"

    const-string v130, "Hardcore"

    const-string v131, "Terror"

    const-string v132, "Indie"

    const-string v133, "BritPop"

    const-string v134, "Afro-Punk"

    const-string v135, "Polsk Punk"

    const-string v136, "Beat"

    const-string v137, "Christian Gangsta Rap"

    const-string v138, "Heavy Metal"

    const-string v139, "Black Metal"

    const-string v140, "Crossover"

    const-string v141, "Contemporary Christian"

    const-string v142, "Christian Rock"

    const-string v143, "Merengue"

    const-string v144, "Salsa"

    const-string v145, "Thrash Metal"

    const-string v146, "Anime"

    const-string v147, "Jpop"

    const-string v148, "Synthpop"

    const-string v149, "Abstract"

    const-string v150, "Art Rock"

    const-string v151, "Baroque"

    const-string v152, "Bhangra"

    const-string v153, "Big beat"

    const-string v154, "Breakbeat"

    const-string v155, "Chillout"

    const-string v156, "Downtempo"

    const-string v157, "Dub"

    const-string v158, "EBM"

    const-string v159, "Eclectic"

    const-string v160, "Electro"

    const-string v161, "Electroclash"

    const-string v162, "Emo"

    const-string v163, "Experimental"

    const-string v164, "Garage"

    const-string v165, "Global"

    const-string v166, "IDM"

    const-string v167, "Illbient"

    const-string v168, "Industro-Goth"

    const-string v169, "Jam Band"

    const-string v170, "Krautrock"

    const-string v171, "Leftfield"

    const-string v172, "Lounge"

    const-string v173, "Math Rock"

    const-string v174, "New Romantic"

    const-string v175, "Nu-Breakz"

    const-string v176, "Post-Punk"

    const-string v177, "Post-Rock"

    const-string v178, "Psytrance"

    const-string v179, "Shoegaze"

    const-string v180, "Space Rock"

    const-string v181, "Trop Rock"

    const-string v182, "World Music"

    const-string v183, "Neoclassical"

    const-string v184, "Audiobook"

    const-string v185, "Audio theatre"

    const-string v186, "Neue Deutsche Welle"

    const-string v187, "Podcast"

    const-string v188, "Indie-Rock"

    const-string v189, "G-Funk"

    const-string v190, "Dubstep"

    filled-new-array/range {v1 .. v192}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->STANDARD_GENRES:[Ljava/lang/String;

    return-void
.end method

.method private static blacklist parseCommentAttribute(ILandroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/CommentFrame;
    .registers 5

    .line 463
    invoke-virtual {p1}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 464
    invoke-virtual {p1}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v1

    const v2, 0x64617461

    if-ne v1, v2, :cond_20

    const/16 p0, 0x8

    .line 466
    invoke-virtual {p1, p0}, Landroid/media/internal/exo/util/ParsableByteArray;->skipBytes(I)V

    add-int/lit8 v0, v0, -0x10

    .line 467
    invoke-virtual {p1, v0}, Landroid/media/internal/exo/util/ParsableByteArray;->readNullTerminatedString(I)Ljava/lang/String;

    move-result-object p0

    .line 468
    new-instance p1, Landroid/media/internal/exo/metadata/id3/CommentFrame;

    const-string v0, "und"

    invoke-direct {p1, v0, p0, p0}, Landroid/media/internal/exo/metadata/id3/CommentFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 470
    :cond_20
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to parse comment attribute: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/media/internal/exo/extractor/mp4/Atom;->getAtomTypeString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MetadataUtil"

    invoke-static {p1, p0}, Landroid/media/internal/exo/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static blacklist parseCoverArt(Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/ApicFrame;
    .registers 6

    .line 532
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 533
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v1

    const v2, 0x64617461

    .line 534
    const-string v3, "MetadataUtil"

    const/4 v4, 0x0

    if-ne v1, v2, :cond_4e

    .line 535
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 536
    invoke-static {v1}, Landroid/media/internal/exo/extractor/mp4/Atom;->parseFullAtomFlags(I)I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_1f

    .line 537
    const-string v2, "image/jpeg"

    goto :goto_27

    :cond_1f
    const/16 v2, 0xe

    if-ne v1, v2, :cond_26

    const-string v2, "image/png"

    goto :goto_27

    :cond_26
    move-object v2, v4

    :goto_27
    if-nez v2, :cond_3b

    .line 539
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unrecognized cover art flags: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/media/internal/exo/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v4

    :cond_3b
    const/4 v1, 0x4

    .line 542
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->skipBytes(I)V

    add-int/lit8 v0, v0, -0x10

    .line 543
    new-array v1, v0, [B

    const/4 v3, 0x0

    .line 544
    invoke-virtual {p0, v1, v3, v0}, Landroid/media/internal/exo/util/ParsableByteArray;->readBytes([BII)V

    .line 545
    new-instance p0, Landroid/media/internal/exo/metadata/id3/ApicFrame;

    const/4 v0, 0x3

    invoke-direct {p0, v2, v4, v0, v1}, Landroid/media/internal/exo/metadata/id3/ApicFrame;-><init>(Ljava/lang/String;Ljava/lang/String;I[B)V

    return-object p0

    .line 551
    :cond_4e
    const-string p0, "Failed to parse cover art attribute"

    invoke-static {v3, p0}, Landroid/media/internal/exo/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v4
.end method

.method public static blacklist parseIlstElement(Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/Metadata$Entry;
    .registers 7

    .line 349
    const-string v0, "Skipped unknown metadata entry: "

    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 350
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v2

    add-int/2addr v1, v2

    .line 351
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v2

    shr-int/lit8 v3, v2, 0x18

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0xa9

    if-eq v3, v4, :cond_11b

    const/16 v4, 0xfd

    if-ne v3, v4, :cond_1d

    goto/16 :goto_11b

    :cond_1d
    const v3, 0x676e7265

    if-ne v2, v3, :cond_2d

    .line 378
    :try_start_22
    invoke-static {p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseStandardGenreAttribute(Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_26
    .catchall {:try_start_22 .. :try_end_26} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :catchall_2a
    move-exception v0

    goto/16 :goto_1db

    :cond_2d
    const v3, 0x6469736b

    if-ne v2, v3, :cond_3c

    .line 380
    :try_start_32
    const-string v0, "TPOS"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseIndexAndCountAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_38
    .catchall {:try_start_32 .. :try_end_38} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_3c
    const v3, 0x74726b6e

    if-ne v2, v3, :cond_4b

    .line 382
    :try_start_41
    const-string v0, "TRCK"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseIndexAndCountAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_47
    .catchall {:try_start_41 .. :try_end_47} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_4b
    const v3, 0x746d706f

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v3, :cond_5c

    .line 384
    :try_start_52
    const-string v0, "TBPM"

    invoke-static {v2, v0, p0, v5, v4}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseUint8Attribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;ZZ)Landroid/media/internal/exo/metadata/id3/Id3Frame;

    move-result-object v0
    :try_end_58
    .catchall {:try_start_52 .. :try_end_58} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_5c
    const v3, 0x6370696c

    if-ne v2, v3, :cond_6b

    .line 386
    :try_start_61
    const-string v0, "TCMP"

    invoke-static {v2, v0, p0, v5, v5}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseUint8Attribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;ZZ)Landroid/media/internal/exo/metadata/id3/Id3Frame;

    move-result-object v0
    :try_end_67
    .catchall {:try_start_61 .. :try_end_67} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_6b
    const v3, 0x636f7672

    if-ne v2, v3, :cond_78

    .line 388
    :try_start_70
    invoke-static {p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseCoverArt(Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/ApicFrame;

    move-result-object v0
    :try_end_74
    .catchall {:try_start_70 .. :try_end_74} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_78
    const v3, 0x61415254

    if-ne v2, v3, :cond_87

    .line 390
    :try_start_7d
    const-string v0, "TPE2"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_83
    .catchall {:try_start_7d .. :try_end_83} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_87
    const v3, 0x736f6e6d

    if-ne v2, v3, :cond_96

    .line 392
    :try_start_8c
    const-string v0, "TSOT"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_92
    .catchall {:try_start_8c .. :try_end_92} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_96
    const v3, 0x736f616c

    if-ne v2, v3, :cond_a5

    .line 394
    :try_start_9b
    const-string v0, "TSO2"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_a1
    .catchall {:try_start_9b .. :try_end_a1} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_a5
    const v3, 0x736f6172

    if-ne v2, v3, :cond_b4

    .line 396
    :try_start_aa
    const-string v0, "TSOA"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_b0
    .catchall {:try_start_aa .. :try_end_b0} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_b4
    const v3, 0x736f6161

    if-ne v2, v3, :cond_c3

    .line 398
    :try_start_b9
    const-string v0, "TSOP"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_bf
    .catchall {:try_start_b9 .. :try_end_bf} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_c3
    const v3, 0x736f636f

    if-ne v2, v3, :cond_d2

    .line 400
    :try_start_c8
    const-string v0, "TSOC"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_ce
    .catchall {:try_start_c8 .. :try_end_ce} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_d2
    const v3, 0x72746e67

    if-ne v2, v3, :cond_e1

    .line 402
    :try_start_d7
    const-string v0, "ITUNESADVISORY"

    invoke-static {v2, v0, p0, v4, v4}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseUint8Attribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;ZZ)Landroid/media/internal/exo/metadata/id3/Id3Frame;

    move-result-object v0
    :try_end_dd
    .catchall {:try_start_d7 .. :try_end_dd} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_e1
    const v3, 0x70676170

    if-ne v2, v3, :cond_f0

    .line 404
    :try_start_e6
    const-string v0, "ITUNESGAPLESS"

    invoke-static {v2, v0, p0, v4, v5}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseUint8Attribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;ZZ)Landroid/media/internal/exo/metadata/id3/Id3Frame;

    move-result-object v0
    :try_end_ec
    .catchall {:try_start_e6 .. :try_end_ec} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_f0
    const v3, 0x736f736e

    if-ne v2, v3, :cond_ff

    .line 406
    :try_start_f5
    const-string v0, "TVSHOWSORT"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_fb
    .catchall {:try_start_f5 .. :try_end_fb} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_ff
    const v3, 0x74767368

    if-ne v2, v3, :cond_10e

    .line 408
    :try_start_104
    const-string v0, "TVSHOW"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_10a
    .catchall {:try_start_104 .. :try_end_10a} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_10e
    const v3, 0x2d2d2d2d

    if-ne v2, v3, :cond_1ad

    .line 410
    :try_start_113
    invoke-static {p0, v1}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseInternalAttribute(Landroid/media/internal/exo/util/ParsableByteArray;I)Landroid/media/internal/exo/metadata/id3/Id3Frame;

    move-result-object v0
    :try_end_117
    .catchall {:try_start_113 .. :try_end_117} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_11b
    :goto_11b
    const v3, 0xffffff

    and-int/2addr v3, v2

    const v4, 0x636d74

    if-ne v3, v4, :cond_12c

    .line 357
    :try_start_124
    invoke-static {v2, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseCommentAttribute(ILandroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/CommentFrame;

    move-result-object v0
    :try_end_128
    .catchall {:try_start_124 .. :try_end_128} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_12c
    const v4, 0x6e616d

    if-eq v3, v4, :cond_1d1

    const v4, 0x74726b

    if-ne v3, v4, :cond_138

    goto/16 :goto_1d1

    :cond_138
    const v4, 0x636f6d

    if-eq v3, v4, :cond_1c7

    const v4, 0x777274

    if-ne v3, v4, :cond_144

    goto/16 :goto_1c7

    :cond_144
    const v4, 0x646179

    if-ne v3, v4, :cond_153

    .line 363
    :try_start_149
    const-string v0, "TDRC"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_14f
    .catchall {:try_start_149 .. :try_end_14f} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_153
    const v4, 0x415254

    if-ne v3, v4, :cond_162

    .line 365
    :try_start_158
    const-string v0, "TPE1"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_15e
    .catchall {:try_start_158 .. :try_end_15e} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_162
    const v4, 0x746f6f

    if-ne v3, v4, :cond_171

    .line 367
    :try_start_167
    const-string v0, "TSSE"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_16d
    .catchall {:try_start_167 .. :try_end_16d} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_171
    const v4, 0x616c62

    if-ne v3, v4, :cond_180

    .line 369
    :try_start_176
    const-string v0, "TALB"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_17c
    .catchall {:try_start_176 .. :try_end_17c} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_180
    const v4, 0x6c7972

    if-ne v3, v4, :cond_18f

    .line 371
    :try_start_185
    const-string v0, "USLT"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_18b
    .catchall {:try_start_185 .. :try_end_18b} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_18f
    const v4, 0x67656e

    if-ne v3, v4, :cond_19e

    .line 373
    :try_start_194
    const-string v0, "TCON"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_19a
    .catchall {:try_start_194 .. :try_end_19a} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :cond_19e
    const v4, 0x677270

    if-ne v3, v4, :cond_1ad

    .line 375
    :try_start_1a3
    const-string v0, "TIT1"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_1a9
    .catchall {:try_start_1a3 .. :try_end_1a9} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    .line 412
    :cond_1ad
    :try_start_1ad
    const-string v3, "MetadataUtil"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Landroid/media/internal/exo/extractor/mp4/Atom;->getAtomTypeString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/media/internal/exo/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1c2
    .catchall {:try_start_1ad .. :try_end_1c2} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    const/4 p0, 0x0

    return-object p0

    .line 361
    :cond_1c7
    :goto_1c7
    :try_start_1c7
    const-string v0, "TCOM"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_1cd
    .catchall {:try_start_1c7 .. :try_end_1cd} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    .line 359
    :cond_1d1
    :goto_1d1
    :try_start_1d1
    const-string v0, "TIT2"

    invoke-static {v2, v0, p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    move-result-object v0
    :try_end_1d7
    .catchall {:try_start_1d1 .. :try_end_1d7} :catchall_2a

    .line 415
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    return-object v0

    :goto_1db
    invoke-virtual {p0, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    .line 416
    throw v0
.end method

.method private static blacklist parseIndexAndCountAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;
    .registers 7

    .line 497
    invoke-virtual {p2}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 498
    invoke-virtual {p2}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v1

    const v2, 0x64617461

    const/4 v3, 0x0

    if-ne v1, v2, :cond_4b

    const/16 v1, 0x16

    if-lt v0, v1, :cond_4b

    const/16 v0, 0xa

    .line 500
    invoke-virtual {p2, v0}, Landroid/media/internal/exo/util/ParsableByteArray;->skipBytes(I)V

    .line 501
    invoke-virtual {p2}, Landroid/media/internal/exo/util/ParsableByteArray;->readUnsignedShort()I

    move-result v0

    if-lez v0, :cond_4b

    .line 503
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 504
    invoke-virtual {p2}, Landroid/media/internal/exo/util/ParsableByteArray;->readUnsignedShort()I

    move-result p2

    if-lez p2, :cond_45

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 508
    :cond_45
    new-instance p2, Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    invoke-direct {p2, p1, v3, p0}, Landroid/media/internal/exo/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    .line 511
    :cond_4b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to parse index/count attribute: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/media/internal/exo/extractor/mp4/Atom;->getAtomTypeString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MetadataUtil"

    invoke-static {p1, p0}, Landroid/media/internal/exo/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method

.method private static blacklist parseInternalAttribute(Landroid/media/internal/exo/util/ParsableByteArray;I)Landroid/media/internal/exo/metadata/id3/Id3Frame;
    .registers 12

    const/4 v0, 0x0

    const/4 v1, -0x1

    move-object v2, v0

    move-object v3, v2

    move v4, v1

    move v5, v4

    .line 561
    :goto_6
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->getPosition()I

    move-result v6

    if-ge v6, p1, :cond_41

    .line 562
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->getPosition()I

    move-result v6

    .line 563
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v7

    .line 564
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v8

    const/4 v9, 0x4

    .line 565
    invoke-virtual {p0, v9}, Landroid/media/internal/exo/util/ParsableByteArray;->skipBytes(I)V

    const v9, 0x6d65616e

    if-ne v8, v9, :cond_28

    add-int/lit8 v7, v7, -0xc

    .line 567
    invoke-virtual {p0, v7}, Landroid/media/internal/exo/util/ParsableByteArray;->readNullTerminatedString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_6

    :cond_28
    const v9, 0x6e616d65

    if-ne v8, v9, :cond_34

    add-int/lit8 v7, v7, -0xc

    .line 569
    invoke-virtual {p0, v7}, Landroid/media/internal/exo/util/ParsableByteArray;->readNullTerminatedString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    :cond_34
    const v9, 0x64617461

    if-ne v8, v9, :cond_3b

    move v4, v6

    move v5, v7

    :cond_3b
    add-int/lit8 v7, v7, -0xc

    .line 575
    invoke-virtual {p0, v7}, Landroid/media/internal/exo/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_6

    :cond_41
    if-eqz v2, :cond_5b

    if-eqz v3, :cond_5b

    if-ne v4, v1, :cond_48

    goto :goto_5b

    .line 581
    :cond_48
    invoke-virtual {p0, v4}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    const/16 p1, 0x10

    .line 582
    invoke-virtual {p0, p1}, Landroid/media/internal/exo/util/ParsableByteArray;->skipBytes(I)V

    sub-int/2addr v5, p1

    .line 583
    invoke-virtual {p0, v5}, Landroid/media/internal/exo/util/ParsableByteArray;->readNullTerminatedString(I)Ljava/lang/String;

    move-result-object p0

    .line 584
    new-instance p1, Landroid/media/internal/exo/metadata/id3/InternalFrame;

    invoke-direct {p1, v2, v3, p0}, Landroid/media/internal/exo/metadata/id3/InternalFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_5b
    :goto_5b
    return-object v0
.end method

.method public static blacklist parseMdtaMetadataEntryFromIlst(Landroid/media/internal/exo/util/ParsableByteArray;ILjava/lang/String;)Landroid/media/internal/exo/metadata/mp4/MdtaMetadataEntry;
    .registers 7

    .line 431
    :goto_0
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->getPosition()I

    move-result v0

    if-ge v0, p1, :cond_2e

    .line 432
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 433
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v2

    const v3, 0x64617461

    if-ne v2, v3, :cond_29

    .line 435
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result p1

    .line 436
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v0

    add-int/lit8 v1, v1, -0x10

    .line 438
    new-array v2, v1, [B

    const/4 v3, 0x0

    .line 439
    invoke-virtual {p0, v2, v3, v1}, Landroid/media/internal/exo/util/ParsableByteArray;->readBytes([BII)V

    .line 440
    new-instance p0, Landroid/media/internal/exo/metadata/mp4/MdtaMetadataEntry;

    invoke-direct {p0, p2, v2, v0, p1}, Landroid/media/internal/exo/metadata/mp4/MdtaMetadataEntry;-><init>(Ljava/lang/String;[BII)V

    return-object p0

    :cond_29
    add-int/2addr v0, v1

    .line 442
    invoke-virtual {p0, v0}, Landroid/media/internal/exo/util/ParsableByteArray;->setPosition(I)V

    goto :goto_0

    :cond_2e
    const/4 p0, 0x0

    return-object p0
.end method

.method private static blacklist parseStandardGenreAttribute(Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;
    .registers 4

    .line 517
    invoke-static {p0}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseUint8AttributeValue(Landroid/media/internal/exo/util/ParsableByteArray;)I

    move-result p0

    const/4 v0, 0x0

    if-lez p0, :cond_11

    .line 520
    sget-object v1, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->STANDARD_GENRES:[Ljava/lang/String;

    array-length v2, v1

    if-gt p0, v2, :cond_11

    add-int/lit8 p0, p0, -0x1

    .line 521
    aget-object p0, v1, p0

    goto :goto_12

    :cond_11
    move-object p0, v0

    :goto_12
    if-eqz p0, :cond_1c

    .line 524
    new-instance v1, Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    const-string v2, "TCON"

    invoke-direct {v1, v2, v0, p0}, Landroid/media/internal/exo/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 526
    :cond_1c
    const-string p0, "MetadataUtil"

    const-string v1, "Failed to parse standard genre code"

    invoke-static {p0, v1}, Landroid/media/internal/exo/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static blacklist parseTextAttribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;)Landroid/media/internal/exo/metadata/id3/TextInformationFrame;
    .registers 7

    .line 450
    invoke-virtual {p2}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 451
    invoke-virtual {p2}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v1

    const v2, 0x64617461

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1f

    const/16 p0, 0x8

    .line 453
    invoke-virtual {p2, p0}, Landroid/media/internal/exo/util/ParsableByteArray;->skipBytes(I)V

    add-int/lit8 v0, v0, -0x10

    .line 454
    invoke-virtual {p2, v0}, Landroid/media/internal/exo/util/ParsableByteArray;->readNullTerminatedString(I)Ljava/lang/String;

    move-result-object p0

    .line 455
    new-instance p2, Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    invoke-direct {p2, p1, v3, p0}, Landroid/media/internal/exo/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    .line 457
    :cond_1f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to parse text attribute: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/media/internal/exo/extractor/mp4/Atom;->getAtomTypeString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MetadataUtil"

    invoke-static {p1, p0}, Landroid/media/internal/exo/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method

.method private static blacklist parseUint8Attribute(ILjava/lang/String;Landroid/media/internal/exo/util/ParsableByteArray;ZZ)Landroid/media/internal/exo/metadata/id3/Id3Frame;
    .registers 5

    .line 481
    invoke-static {p2}, Landroid/media/internal/exo/extractor/mp4/MetadataUtil;->parseUint8AttributeValue(Landroid/media/internal/exo/util/ParsableByteArray;)I

    move-result p2

    if-eqz p4, :cond_b

    const/4 p4, 0x1

    .line 483
    invoke-static {p4, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    :cond_b
    const/4 p4, 0x0

    if-ltz p2, :cond_26

    if-eqz p3, :cond_1a

    .line 487
    new-instance p0, Landroid/media/internal/exo/metadata/id3/TextInformationFrame;

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p4, p2}, Landroid/media/internal/exo/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 488
    :cond_1a
    new-instance p0, Landroid/media/internal/exo/metadata/id3/CommentFrame;

    const-string p3, "und"

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p3, p1, p2}, Landroid/media/internal/exo/metadata/id3/CommentFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 490
    :cond_26
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to parse uint8 attribute: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/media/internal/exo/extractor/mp4/Atom;->getAtomTypeString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MetadataUtil"

    invoke-static {p1, p0}, Landroid/media/internal/exo/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-object p4
.end method

.method private static blacklist parseUint8AttributeValue(Landroid/media/internal/exo/util/ParsableByteArray;)I
    .registers 3

    const/4 v0, 0x4

    .line 588
    invoke-virtual {p0, v0}, Landroid/media/internal/exo/util/ParsableByteArray;->skipBytes(I)V

    .line 589
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readInt()I

    move-result v0

    const v1, 0x64617461

    if-ne v0, v1, :cond_17

    const/16 v0, 0x8

    .line 591
    invoke-virtual {p0, v0}, Landroid/media/internal/exo/util/ParsableByteArray;->skipBytes(I)V

    .line 592
    invoke-virtual {p0}, Landroid/media/internal/exo/util/ParsableByteArray;->readUnsignedByte()I

    move-result p0

    return p0

    .line 594
    :cond_17
    const-string p0, "MetadataUtil"

    const-string v0, "Failed to parse uint8 attribute value"

    invoke-static {p0, v0}, Landroid/media/internal/exo/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method

.method public static blacklist setFormatGaplessInfo(ILandroid/media/internal/exo/extractor/GaplessInfoHolder;Landroid/media/internal/exo/Format$Builder;)V
    .registers 4

    const/4 v0, 0x1

    if-ne p0, v0, :cond_14

    .line 331
    invoke-virtual {p1}, Landroid/media/internal/exo/extractor/GaplessInfoHolder;->hasGaplessInfo()Z

    move-result p0

    if-eqz p0, :cond_14

    .line 332
    iget p0, p1, Landroid/media/internal/exo/extractor/GaplessInfoHolder;->encoderDelay:I

    .line 333
    invoke-virtual {p2, p0}, Landroid/media/internal/exo/Format$Builder;->setEncoderDelay(I)Landroid/media/internal/exo/Format$Builder;

    move-result-object p0

    iget p1, p1, Landroid/media/internal/exo/extractor/GaplessInfoHolder;->encoderPadding:I

    .line 334
    invoke-virtual {p0, p1}, Landroid/media/internal/exo/Format$Builder;->setEncoderPadding(I)Landroid/media/internal/exo/Format$Builder;

    :cond_14
    return-void
.end method

.method public static varargs blacklist setFormatMetadata(ILandroid/media/internal/exo/metadata/Metadata;Landroid/media/internal/exo/metadata/Metadata;Landroid/media/internal/exo/Format$Builder;[Landroid/media/internal/exo/metadata/Metadata;)V
    .registers 10

    .line 294
    new-instance v0, Landroid/media/internal/exo/metadata/Metadata;

    const/4 v1, 0x0

    new-array v2, v1, [Landroid/media/internal/exo/metadata/Metadata$Entry;

    invoke-direct {v0, v2}, Landroid/media/internal/exo/metadata/Metadata;-><init>([Landroid/media/internal/exo/metadata/Metadata$Entry;)V

    const/4 v2, 0x1

    if-ne p0, v2, :cond_e

    if-eqz p1, :cond_3c

    goto :goto_3d

    :cond_e
    const/4 p1, 0x2

    if-ne p0, p1, :cond_3c

    if-eqz p2, :cond_3c

    move p0, v1

    .line 304
    :goto_14
    invoke-virtual {p2}, Landroid/media/internal/exo/metadata/Metadata;->length()I

    move-result p1

    if-ge p0, p1, :cond_3c

    .line 305
    invoke-virtual {p2, p0}, Landroid/media/internal/exo/metadata/Metadata;->get(I)Landroid/media/internal/exo/metadata/Metadata$Entry;

    move-result-object p1

    .line 306
    instance-of v3, p1, Landroid/media/internal/exo/metadata/mp4/MdtaMetadataEntry;

    if-eqz v3, :cond_39

    .line 307
    check-cast p1, Landroid/media/internal/exo/metadata/mp4/MdtaMetadataEntry;

    .line 308
    const-string v3, "com.android.capture.fps"

    iget-object v4, p1, Landroid/media/internal/exo/metadata/mp4/MdtaMetadataEntry;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_39

    .line 309
    new-instance p0, Landroid/media/internal/exo/metadata/Metadata;

    new-array p2, v2, [Landroid/media/internal/exo/metadata/Metadata$Entry;

    aput-object p1, p2, v1

    invoke-direct {p0, p2}, Landroid/media/internal/exo/metadata/Metadata;-><init>([Landroid/media/internal/exo/metadata/Metadata$Entry;)V

    move-object p1, p0

    goto :goto_3d

    :cond_39
    add-int/lit8 p0, p0, 0x1

    goto :goto_14

    :cond_3c
    move-object p1, v0

    .line 317
    :goto_3d
    array-length p0, p4

    :goto_3e
    if-ge v1, p0, :cond_49

    aget-object p2, p4, v1

    .line 318
    invoke-virtual {p1, p2}, Landroid/media/internal/exo/metadata/Metadata;->copyWithAppendedEntriesFrom(Landroid/media/internal/exo/metadata/Metadata;)Landroid/media/internal/exo/metadata/Metadata;

    move-result-object p1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3e

    .line 321
    :cond_49
    invoke-virtual {p1}, Landroid/media/internal/exo/metadata/Metadata;->length()I

    move-result p0

    if-lez p0, :cond_52

    .line 322
    invoke-virtual {p3, p1}, Landroid/media/internal/exo/Format$Builder;->setMetadata(Landroid/media/internal/exo/metadata/Metadata;)Landroid/media/internal/exo/Format$Builder;

    :cond_52
    return-void
.end method
