Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.152.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797349333;
	b=g4XgfOhX/MgNG0hVGLwD0do6rlYCIdUoQsi2KP4BcjGXVSOhF5HoK4bTQRmWOkJxMERT
	 bkpqXEVfyXhlGwLdg+N3KF3/mCHWdK7Et3ypBfvQdEOFNliAkyWlUUxWtsae7eTBMr6YE
	 vh4w0yf2C6nrCtEgh7ajZEt3kDzyUebJYo0C2n6oPW+wwzlIFdMkDyfnzYJXHcY1EYp80
	 DdMuSuG5gKzD2HNJcuCutZXNpmI9ZKXxnLBx15miMgQj57jgeQxSH0qp6f8fGVnFnjNlz
	 eGhW0xFeLhgSXNYq3utusvv3xXWu+5PbVYWZIFpwAyqTgAZYi+uPTRd6z0O6cq/RJJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QL6CFgc04EPZHuNO6xYULdsBVq7+54exa+edShkehXw=;
	b=PU+fWOUOVMSaVibX/Ige1atLTNzCHg4lAy4AEK9sqoJxhXeB39lmbh9x7Gph/P2JONlx
	 lJB8eg9DUoyf1nmJ5dlTiiYfLxPZvWDEumHemnI/CcbDttXxnl7U6hJ268SiR6TuHF8jT
	 QtJdwqOPYsy7fd8KP4ZSBKTRaX/FL/zsqmOxVyF9QFoba/pHh67rN8L9uScKDIx3Qbkp4
	 u1p5RpaAoazMeSwQ3YPog75eHeEJUyVA3pCcYGLwoR3piwU50kYb36+5R+Kuyh0wKkmco
	 VXCkoIYDPMdRBxe8ZjD3ULQh41DaE2yEnqiKUJZvTOHDRVVv6c8BiFviCE+0GQERxEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=Bilodbly;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=google header.b=nC3HFnQp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.152.16
Received: from mx0b-00206402.pphosted.com (mx0b-00206402.pphosted.com [148.163.152.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD4E606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFD4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=Bilodbly;
	dkim=pass (2048-bit key, unprotected) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=google header.b=nC3HFnQp
Received: from pps.filterd (m0354655.ppops.net [127.0.0.1])
	by mx0b-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCsM0W921150
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:42:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	default; bh=QL6CFgc04EPZHuNO6xYULdsBVq7+54exa+edShkehXw=; b=Bilo
	dblyYinpoF+VA6QdFfIhZcel37dV4NbgboSkSnentg9T1/S8cE9plh26Z2uVtTxI
	d//zL2oEwiUJWTNHUzFfzCTt7arC88WfQtds49iACKyMW2LzKFrMtc3oC2pWIibN
	QEHokeb5Y7yrprSsbjNaq1J6Lc5ncW2xpgjukKzgyqfeXX7ynoVt1TZ+csbnPOHW
	vTyjDAR/nzd8FN/F8DeiLe8uiRdVSQG0UtEqHWyjzCSpsbFibyn0Iz9YlLnVcUXV
	hvVKm+X4k/Cnvz81dWqoyhYLlFhpRYBbA7OpsnRJn6zFgkbcm4epz3saxr08mQDr
	k3kB0rOvlRVSqpDStA==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0b-00206402.pphosted.com (PPS) with ESMTPS id 4jjsm435r4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:42:06 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-6798fd97f3aso1392126d50.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 07:42:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797349326; cv=none;
        d=google.com; s=arc-20260327;
        b=LEyUZpn9qAkVTqWjA/fm6SPaJRE/nwnwn8Y+T1J21Vwe+NhBYLOqiaXqtbYkvde/nE
         qwboFjhEQjMigoMtAgwQkvbT1tWNBPBceWHKpuEKXw4tTVneIkJOKzWkuuxhuBwMOTnL
         d5gDEYMbRQG/DcFti7Idb3IoIqwdgjHU2NO3zIwsyeMVgm4dG6Im64ZaucNi7UX3/1FP
         2+bhRN0IwSubFHPwtkp7FR22T/NK8LWCGE4hvqPCVfU/NKAoKHX5EaGA81v/FHzubNzK
         k3O12C78eQnQ8Mb2VWmllujB/1AkW4xNihYC4JEkXqnSauDpplg1gRQOHeV4ezWSIgcx
         1PnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QL6CFgc04EPZHuNO6xYULdsBVq7+54exa+edShkehXw=;
        fh=ChqHhpwYB0wDTp98BIpku2iyzCQSp0/aXAEV8wFeHN8=;
        b=LZ8Ty6mnp7a5LalBrcrWfL1W6nNUkyoAIzN0+maHceFbRyGtrs77Hj8n9e7IIMy5AG
         CP4K3UYNAhkn2AdKimuxGshEcex4tlva1W6Wvwn+FYXISvMfAzDB6CUBzaqUDwWUDLzt
         ZUJKgQDbnsPdzBDZ3k9PtvKGCTvzUBbMXPUDaC1k/zUaOrgUXucPyBFt4vanI/YIDalI
         Ct4EhROTQJzzCr1O9Cfmdf7KVZzdvvGebGpAigNyciXXCdY+LMtKevxPdN8+fHwzcu+M
         9osCsbAYikYQOlNyKFyJJWDssVuw++Yg2Gk3T0Lak8aN4ihozPVK6zH6Nc28i5ieR76X
         Kfkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crowdstrike.com; s=google; t=1797349326; x=1797954126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QL6CFgc04EPZHuNO6xYULdsBVq7+54exa+edShkehXw=;
        b=nC3HFnQp9WSpWHZLLihGG7bnV+qP+904X1/KPF4yIyb0fM5F4v+m/2hKQCjr/WN+x/
         vYVlVhvNHclXlynPSl6fJHvkUGCX0tQYbQOYs1i3qMs2Zd0GsHhOgnf7ePB3VMMZnuc5
         Vv3jKfvh++isk6qqeug2+QRAsB/LD8TdmsJzknBI3JBR8NXOJEaR7OH3qdOmy91zqZJ3
         SYGNPx2DC+rm9eX3jXwCIpSJ3CuZIgoTlaamQkt3XPbPYj181VdFYJZxom+aytcq1k3x
         juF/hc0gU/ukpU5GHHeXyeobPLo+Z8moXGxrfPGUi6cGyTn3pQhUWv0CczJVb3Deh4Ll
         o2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349326; x=1797954126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QL6CFgc04EPZHuNO6xYULdsBVq7+54exa+edShkehXw=;
        b=kwilo/gdQkWC6LMAcwJNxwn14ozOqJM61Z9FEgP7uSnpimLhiXsEbi+zIwc0xEE0dL
         spLuuxpEG1ccYf2pvw9XbpngZyWPi3KkPysJlZbxumOU9xBo56f0GCAzsP65gRAQeSQI
         2FsA0k7keGzXhLxHFMgQM9VjhCd4is2TyyBOhcXhKW8Eynkbm52WlQ/aFYXWIseefUTj
         iWDQRbL8zmWU7CdaxQR2snCLzcaZ7WDKq1M1G4kBoK4rwUdubQK09B1enxLiaqlZm2xh
         DXWmxYLhcrI1ROCrWrYBzFofVbubr95bIVwG19G9FLg669EaC77+gt5pDFEmpTx9UZOd
         1I7w==
X-Forwarded-Encrypted: i=1; AL+hErHa83p89V7ymty7/z+fx3izr0Z1qC5R2PlyJrASDWbU8NxeSzUT8YR1DODpUPuvy4VGH5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6NgmAAZuSzyk+qUKo6KReTidTEY6foBy3Qi2DE8+QK1Lqjpu+
	8uZ/3ZbcF3Hf5sWDVy1s9SEcQuvcEm+TBX4vZqhUOmFcAYMspAS70rPi8sZqLDwk82pvssB02Yx
	R+ABFLz3aSNptBsKP2xkhA7kPO/ff4KdFCfWmWkI8yoxl6NIUPHFfJb8ESCjx+jfBLEZjkyKG6H
	Li9e5gyNXFIdDLRbTwuKXjD1jdadGP
X-Gm-Gg: AZFdTZegK5x9oXFg+tY0KYvnYaIJLKDwDI2XRvXqR46fDWeYZ3MH3nB2EnbD0BenutW
	ZRgDKILVw/+eLp2C8QbrjXbUIOY3mDGFOE7kpVmm5ct1wHZ+eipmTRI9DpIYvTwT17j/5VnxfFI
	HeDUeluFD3kjMeGeu4HsO8ba6xA5KNL1jK6NHJHQbZVcnXy0l/BA1gjimy
X-Received: by 2002:a05:690e:4512:20b0:67d:b729:eed3 with SMTP id 956f58d0204a3-68093cf8fdamr659426d50.112.1797349325879;
        Tue, 15 Dec 2026 07:42:05 -0800 (PST)
X-Received: by 2002:a05:690e:4512:20b0:67d:b729:eed3 with SMTP id
 956f58d0204a3-68093cf8fdamr659416d50.112.1797349325013; Tue, 15 Dec 2026
 07:42:05 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214212818.2845650-1-vineet.gupta@linux.dev>
 <20261214212818.2845650-2-vineet.gupta@linux.dev> <sashiko-outbox-269497@kernel.org>
 <06c1f667-7dea-421c-b743-69c30fa2b547@linux.dev>
In-Reply-To: <06c1f667-7dea-421c-b743-69c30fa2b547@linux.dev>
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Date: Tue, 15 Dec 2026 10:41:53 -0500
X-Gm-Features: Aa3M54rzpseSGX8WcZT7RhzNeqqqJ00CFSaPtpswwK0g4QUSuEbp5DytEooaeaY
Message-ID: <CAOu3gNii6Q3ccLLO7RdJcR3NZ6mA5kkZczTPf+ZdTFr4CVBvQQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 1/2] libbpf: Set map-in-map slots after all maps
 are created
To: Vineet Gupta <vineet.gupta@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX4hczSbACBm3p
 YxoHDDoAbQ2J/lCbNNTVhXClay6ycDiHd/6T0y/ViZQYgs4+YhYcvDFBYjoraCgHcZXWScVQOdj
 M7+Gnq2IpNIrBycDf5fo9BnpccrP4JwC/UYufBGZo0G2kGf0GwVl
X-Proofpoint-ORIG-GUID: QSnsS_qbHEBVOou8ifyE6--fBrPCKkcZ
X-Proofpoint-GUID: QSnsS_qbHEBVOou8ifyE6--fBrPCKkcZ
X-Authority-Analysis: v=2.4 cv=M8nYuCws c=1 sm=1 tr=0 ts=6b215fce cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=KZhmPCYDdY0A:10 a=VkNPw1HP01LnGYTKEx00:22 a=T2KQ53IYiC3MXPrxx8bB:22
 a=vDKVRhTs-M86Ea50iKLw:22 a=VwQbUJbxAAAA:8 a=pl6vuDidAAAA:8
 a=yJNxQjedId5JspvQBXkA:9 a=QEXdDO2ut3YA:10 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXytzKULuxLD9D
 xGqj3vvzjtWQEGs9quxKPO3VxQXG0G7QSiEVNROozwkEfxHHTKSfHcigPA7tBpkjsJtGH4R9R0X
 hFTOHchpI8kKBmjRirCn3lP/fIOJqS6Ft+M37Ff02Ot0HiB0F3QartS5WoDVMXOV7zIaubXL0pT
 Oca+xnBqyDEIyeajDf9F2HzvKdiaTBpmnchgxi/QZg57opxq4jTP03tXME0pbwtneIHL2rbo7hP
 8Kq+M52tuA6swQKvhtnXNuSC10/lRekLK3UUe+5nSh5afd4EYwj2UybRPq/JiPXfPuiYEI0oYgM
 EMeYPjBeQxFn8esw4BAyMityFJHlS3x4yZrjdksSlZhWc2oBnE7Yko0+a9zDoTEvkybxv9TF13w
 YulkL8PVd888h1klNGkhxIalxE6uGNQ3+gxPUgKQ6CrQKsXsKqfcRicKEkugnkIq3CAAvG/IK3V
 ggmqeK+HhXQQo7kAuCw==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11997
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 suspectscore=0 phishscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

On Mon, Dec 14, 2026 at 5:24=E2=80=AFPM Vineet Gupta <vineet.gupta@linux.de=
v> wrote:
>
> On 12/14/26 1:38 PM, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] libbpf: outer map auto-pinned before map-in-map slots are
> >    populated
> > --
> >
> > commit 48fdbbc50fd5a03d8d27d01cfbee4f740cac68b9
> > Author: Vineet Gupta <vineet.gupta@linux.dev>
> >
> > libbpf: Set map-in-map slots after all maps are created
> >
> > This commit moves init_map_in_map_slots() out of the main map-creation
> > loop in bpf_object__create_maps() into a second pass so that outer maps
> > can reference inner maps that appear later in .maps.
> >
> >> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> >> index 11768129e5dbf..c8739b8013280 100644
> >> --- a/tools/lib/bpf/libbpf.c
> >> +++ b/tools/lib/bpf/libbpf.c
> >> @@ -5959,11 +5959,6 @@ bpf_object__create_maps(struct bpf_object *obj)
> >>                                      relocate_arena_ptrs(obj, map);
> >>                              }
> >>                      }
> >> -                    if (map->init_slots_sz && map->def.type !=3D BPF_=
MAP_TYPE_PROG_ARRAY) {
> >> -                            err =3D init_map_in_map_slots(obj, map);
> >> -                            if (err < 0)
> >> -                                    goto err_out;
> >> -                    }
> >>              }
> >>
> >>              if (map->pin_path && !map->pinned) {
> >> @@ -5980,6 +5975,22 @@ bpf_object__create_maps(struct bpf_object *obj)
> >>              }
> >>      }
> >>
> >> +    /*
> >> +     * An inner map can come after its outer map in .maps, so set the
> >> +     * slots only once every map has been created.
> >> +     */
> >> +    for (i =3D 0; i < obj->nr_maps; i++) {
> >> +            map =3D &obj->maps[i];
> >> +            if (!map->autocreate || map->reused || !map->init_slots_s=
z ||
> >> +                map->def.type =3D=3D BPF_MAP_TYPE_PROG_ARRAY)
> >> +                    continue;
> >> +            err =3D init_map_in_map_slots(obj, map);
> >> +            if (err < 0) {
> >> +                    i =3D obj->nr_maps;
> >> +                    goto err_out;
> >> +            }
> >> +    }
> > [Severity: Medium]
> > Can this publish an unpopulated outer map to bpffs before its inner-map
> > slots are initialized?
> >
> > Before this patch, init_map_in_map_slots() ran before bpf_map__pin(), s=
o
> > a pinned outer map was only visible in bpffs once its static slots were
> > set.  Moving slot initialization to the second loop lets pass 1 pin the
> > empty outer map while remaining maps are still being created.
> >
> > Loader 1                          Loader 2
> > bpf_object__create_maps()
> >    bpf_object__create_map()
> >    bpf_map__pin()
> >                                    bpf_object__create_maps()
> >                                      bpf_object__reuse_map()
> >                                        map->reused =3D true
> >                                      /* skips pass 2: map->reused */
> >                                      <-- uses empty outer map
> >    init_map_in_map_slots()
> >
> > A concurrent loader that opens the pinned map marks map->reused =3D tru=
e
> > and skips the second pass, running its programs against an empty outer
> > map.  If the first loader then fails and unpins the path, the reused
> > map stays permanently unpopulated for the concurrent loader.
> >
> > Deferring auto-pinning (and its retry/reuse path) for outer maps with
> > pending init_slots until after init_map_in_map_slots() succeeds would
> > preserve the previous ordering.
>
> This is valid and it seems this was also posted as part of a different
> series. This can be dropped if need, although the improvements with
> BPF_GCC are worth including from here.

Hi Vineet,

Yes, I've already posted a very similar fix as part of my manual maps
loading work [1]. Since I'm going on vacation for  3 weeks in a few
days, there's no point in waiting on my series. It makes sense for you
to proceed with reviews on your version, and I will rebase my work on
top and drop my patch once yours is accepted.

Best regards,
Andrey

[1] - https://lore.kernel.org/bpf/20261208212621.1900721-4-andrey.grodzovsk=
y@crowdstrike.com/
>
> Thx,
> -Vineet
>
