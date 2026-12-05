Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796487132;
	b=N2Lf4MWnAnR5jXiJM602uAU/trIdOQY55JU5iPjCKH2HGq9tv98/CrbeKsAb01xYTg/E
	 /MKCAY68s9KKq32lsBBNUT8jV29YlbfrbrYx5FkKZA7FmZ0LHkDnD2SLhrC5YB15GgJAw
	 mjUZcHAzg/p8SEePrUj386o7V3sn5GltEwdXEdUnLvOZmPpHe8l+FBWs+6+VRoHVVlz3d
	 LPpxRjD1fKDPbErAAnGgBBpQNG5ZBlLh6+V8HtpNyKxDHyBek8XiM8lCDzvo0kq4UeEoB
	 tWWzlUdX+2J0ZcBZYgrils1lwDcKc7OSeTaVfRWCiRksT5/+b4Z4vQUu1qKY2mhTNOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796487132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JFNkra2Oq8mYR9ESqpv8u3lo831Hd3GqLN7d9zpoa3Q=;
	b=FmaWOkxXMdQ/44l3fyHVNVR+iGjPN/0/1ULiDVMKz+fGq6NOPuTc2TEBMDK6LtRWdETk
	 Dh22XCK7RA11oDjsVqq45Ch01STHJ9RVPeTaZQJPHgEMW/WU2btzjeuvoSX73ksENOTmM
	 zKjoJAp31GKwno70vj6jLorfzQ89oRsXI/L0OnfxAHaA6O2wlRRE3ch3cn4lWxeQMRmfd
	 DlNjjHpqlDcEk2pMOCeIMqKSUCz7K+Z2RYqqid/Gddm/PJghQ/WZX51eTFJbQ6t18Vv2O
	 ppsFTpWg+6Z6tCUMJr32BUjIf4i7hpvkVJemhUoS7b3j6+0alsA/2bSRx4ag0QIJOKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EfdQpa7z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9C4606A31F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 16:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EfdQpa7z
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-54492d8a988so164701cf.0
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 08:12:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796487130; cv=none;
        d=google.com; s=arc-20260327;
        b=XBn9KkFViqodOW79js5DjTMcE228nkrHTo4up01MnhmD03lgvZYuYIMYSKahGk2prg
         94Z0xJ6uRMa2y+i7/1yda785KzuPpaetBjIYRUIFzTrLwEspfy/bI3EAI083NMcdRHmG
         1Yidy5+FmKRRMl7Pbd1NoPwQEwxTp3paOAzHj9qdhgb1oD3amPFeVbx+X89yhfsxCtsj
         p9hRU2SDf+Srp7J/4fIjQm6AYn+iAWq+ey0nf3F74NGoCk+bAuM+H0qAp5tUpNP3lGao
         ub33E5IysOLUFd8KWnSp3DJ+44ZawagRSoDGLv2VPO+vAPMH3qdnUatn6psL18yUSQfN
         Gylg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JFNkra2Oq8mYR9ESqpv8u3lo831Hd3GqLN7d9zpoa3Q=;
        fh=V968AZHuzQLlVvADrfZn1JATAmnnaqSB+BgAXP7AiTU=;
        b=aWJMnWIdkto2jgAvavZZlWVbZoYfAUn8la9lGa+j0mXLe8CdLGQ1H/A4s18dMaONII
         9/m+iUa3HDLFUgJu60eu7p1B6Y7zXMTSPRVLsUp6l7kiUtPPwHzz3fOUWOfcb01o4Bh0
         3EZEtCDfmzp1AP67u394DGLKOwBm9pyH980cJ8gPyh/qiLfQE6gvq+1LBhVJnHJDeFuz
         29BomYjYHMDVTZnx4/pAaEgp7xMxUY4NKLWiS4U6XsQdXYnA6yahDRVQ3UEXiAQEf1/Q
         jrxAdwEZGx4M3xDToI8NhAXmjgrKzbmRbBJpP/+ca+gUkgxNPfiPaeY1oBmrrYKQwYpB
         s7HA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796487130; x=1797091930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFNkra2Oq8mYR9ESqpv8u3lo831Hd3GqLN7d9zpoa3Q=;
        b=EfdQpa7z7tgNdYcQUux1Gqr29HGwfY4q3PiAW5vM6yHzZRoIAOuJVAMVtTL/6Gznw9
         ht3G3/I30E/bwHkWh3cEaa9ij6yXjcc6ZhhD9DC4++vjUwPinw4x7Qaddfon7gbz8Pgg
         0DMc6sDKa+ZgnDmkMsOuoubv2JDK7OVGiP3a6RWUJHTI2TaStI1fJxq48Kyf0vGuHDgq
         OQsriCtDzTUFFxMpt74qqtjVZAuzzO5EJEkCs9JXpqoqRk6Uvyf3ifoTXDKtkVmx+oKl
         Z0SOBNWDOOELwuaSfwbrurBEdSQXdlGHZbwL21SKhXnXyIn/2z+IBRT/dXZlaO45Kxsk
         suZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796487130; x=1797091930;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFNkra2Oq8mYR9ESqpv8u3lo831Hd3GqLN7d9zpoa3Q=;
        b=Dv6xgbsVOKVukcaHySR5ViuE92ZVDEcLrHqsbtVczmb0FrxV+ZFrejLVXZpFcJph+s
         DBR+oyzbna5dSEPCkfrKFlBUuCyDHD/WwfrA68Tlro2iKRqzSp1m2Y+6hMSrV9z6ar2Q
         sHYHZDwR19FEl7rGLB8j1dcA+YNV8duFfs1UtYNm0xCq4IQpgpNp+rPWomHfcLpD5jKs
         3rIY+zZciv7/7XGGqXD0NY9Sf2T9sRq6EeZgLClAwJKoNaAgfvf8fuH/Uc0vOlTcClzs
         DPEpOxdhYtDJ6/NRiZWBm3PMKMGGZ9MoekIUfnxynzDlGCYy1Cby8G4dtWbCdm/eIUeK
         crog==
X-Forwarded-Encrypted: i=1; AL+hErF2csmRxboiC6LVJ02DgR67CwWDBdldrG0VXDRnVWLJ8rwvnNshm0FMsMwGGi8XBOG8zVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dwYCFXk13eED2f76Hh/8rEKpBjxvaNt2ZeA6bXMbZJ1yWW5Ja
	o0qLZR7gsZZjnhhd3v63V/RykL8KjGF1hPWnkaD3QeRz18ftz5umABzKfk4P1hMRUdooj9+dXm8
	BbiolRfLWHDFSKT1kF/SO1+emTxZgO4ijHKm78OaI
X-Gm-Gg: AZFdTZdVVbD4ZPSlXtZdP/+qQ6mxE07wGuS5SJejloFLCitVp6iFuKA3fccekCp2u1j
	qdyMeKYlRwUbQ9MMkWMrcFLleUDn7du1Eck8A+VaJzi/ATj5g988Z2K7UVdCIm6U+p+cD7tDRrQ
	BqqOEr+EwnTpxN5jW4CA4bqJMNfoLYNx7bfWRdJm36WWEf9H6sblWNM0KO5+zzsx6/Yf1fuvmsY
	xT+j0o9X1Vnf0PHrKXBIDyIQEqRY0N4yl4cGzoggbhorU6wraHgFSXmVflL1stvRIH6HlLFIpe7
	r9ruWPB9HOyvCeOYULG7Du06d9fAU+4ud4FbZHa/RoGaxvaSTd/Mo+LsVfnr9B86DUzencUBVZt
	YllZZndquW3lfxM3UD2UjZFoeR/wkn0e0o0Ba
X-Received: by 2002:a05:622a:c8c:b0:55e:36e9:e993 with SMTP id
 d75a77b69052e-55e4877dfcbmr5827401cf.26.1796487129806; Sat, 05 Dec 2026
 08:12:09 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204011619.1955782-1-irogers@google.com> <axO9dKDMajQkON36@google.com>
 <CAP-5=fWcuZdEsWJX4=kxqA-7j+NyaOMMK05QTn6dZFvmrM9UQg@mail.gmail.com>
In-Reply-To: <CAP-5=fWcuZdEsWJX4=kxqA-7j+NyaOMMK05QTn6dZFvmrM9UQg@mail.gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Sat, 5 Dec 2026 08:11:58 -0800
X-Gm-Features: Aa3M54p6IVZwGNwtyU9naM2xnlButGZYvst-PVCvTkFjEX6BgwIgoyBm2TCjlLo
Message-ID: <CAP-5=fU1jNNtkMYE4x4O0SZZ1L3ENZQ5bGCKNKMBdgjmfGv39A@mail.gmail.com>
Subject: Re: [PATCH v2] perf build: Fix bpf-gcc skeleton codegen and CO-RE relocations
To: Namhyung Kim <namhyung@kernel.org>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@gcc.gnu.org
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 7:54=E2=80=AFAM Ian Rogers <irogers@google.com> wrot=
e:
>
> On Fri, Dec 4, 2026 at 11:29=E2=80=AFPM Namhyung Kim <namhyung@kernel.org=
> wrote:
> >
> > On Thu, Dec 03, 2026 at 05:16:19PM -0800, Ian Rogers wrote:
> > > When building perf with CC=3Dgcc and bpf-gcc installed, commit
> > > 63bdd143c589 ("perf build: Support building BPF skeletons with bpf-gc=
c")
> > > selects bpf-gcc -O2 by default for tools/perf BPF skeletons. Several
> > > BPF skeletons compile with bpf-gcc -O2 yet fail at runtime during
> > > libbpf relocation or kernel BPF verification:
> > >
> > > 1. -fivopts strength-reduces bounded array loops over BPF map values
> > >    (such as bperf_cgroup.bpf.c) into PTR_TO_MAP_VALUE !=3D PTR_TO_MAP=
_VALUE
> > >    end-pointer comparisons. In kernel/bpf/verifier.c, is_branch_taken=
()
> > >    returns unknown for non-packet pointer comparisons, causing the
> > >    verifier to explore one iteration past the map value end and rejec=
t
> > >    the program with -EACCES. Pass -fno-ivopts so bpf-gcc preserves
> > >    scalar loop induction variables.
> > >
> > > 2. -fipa-sra and -fpartial-inlining outline cold tails of static BPF
> > >    functions into .isra/.part subprogram clones (such as
> > >    task_traced.part.0 in augmented_raw_syscalls.bpf.c and do_exit.par=
t.0
> > >    in syscall_summary.bpf.c) without .BTF.ext func_info entries, caus=
ing
> > >    libbpf call relocation to fail with -ENOENT. Pass -fno-ipa-sra and
> > >    -fno-partial-inlining.
> > >
> > > 3. -ftree-loop-im and -fmove-loop-invariants treat CO-RE LDIMM64
> > >    relocation builtins as pure loop-invariant constants and hoist the=
m
> > >    out of bpf_core_field_exists() conditional blocks into enclosing l=
oop
> > >    preheaders (such as cgrp_old->ancestor_ids in bperf_cgroup.bpf.c).
> > >    When the guarded field is absent on the running kernel, libbpf
> > >    poisons the hoisted LDIMM64 with call 195896080 on an unconditiona=
lly
> > >    reachable path. Pass -fno-tree-loop-im and -fno-move-loop-invarian=
ts.
> > >
> > > 4. In sample_filter.bpf.c, accessing members inside the anonymous inn=
er
> > >    structs of union perf_sample_weight and union perf_mem_data_src
> > >    through preserve_access_index kctx->data causes bpf-gcc to emit CO=
-RE
> > >    relocations rooted at anonymous struct types, which libbpf rejects
> > >    with -EINVAL. Read the named union words (.full and .val) into loc=
al
> > >    union variables before extracting the subfields, and drop the
> > >    redundant __builtin_preserve_field_info(data->mem_hops,
> > >    BPF_FIELD_EXISTS) check (mem_hops landed in v5.16, whereas
> > >    perf_sample_filter() already requires data->sample_flags from v6.1
> > >    and bpf_cast_to_kern_ctx() from v6.2).
> > >
> > > 5. In lock_contention.bpf.c, collect_zone_lock() and collect_lock_sym=
s()
> > >    use C offsetof() on preserve_access_index structs (pglist_data, zo=
ne,
> > >    rq___new, and rq___old), which bpf-gcc evaluates to compile-time
> > >    offsets without emitting CO-RE field offset relocations (computing
> > >    offset 0 for struct rq___new.__lock). Use the 1-argument
> > >    bpf_core_field_offset(ptr->field) and bpf_core_field_exists(ptr->f=
ield)
> > >    forms via typed NULL pointers so bpf-gcc emits BTF CO-RE relocatio=
ns.
> > >
> > > 6. -fif-conversion, -fif-conversion2, -fssa-phiopt, -fschedule-insns,
> > >    and -fschedule-insns2 convert pointer NULL checks into branchless
> > >    (-ptr | ptr) >> 63 pointer ALU (rejected with "pointer |=3D pointe=
r
> > >    prohibited") or schedule non-trapping pointer offsets (such as
> > >    rq + lock_off in collect_lock_syms) ahead of their NULL or bounds
> > >    checks (rejected with "pointer arithmetic on ptr_or_null_
> > >    prohibited"). Disable those passes for bpf-gcc builds.
> >
> > It's annoying that we have to pass all these options to make it work.
> > Is there any hope in GCC to fix them all?  I think it's hard to say it'=
s
> > working.  Maybe we need to wait more until it's fixed..
>
> I agree it is annoying. We carry some flags for clang:
> https://web.git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.=
git/tree/tools/perf/bpf_skel.mak?h=3Dperf-tools-next#n44
> ```
>   BPF_OPTIONS =3D -Wall -mcpu=3Dv3 -fno-stack-protector --target=3Dbpf
> -Wno-microsoft-anon-tag
> ```
> but it would be good if the GCC options could just be automatically
> implied by BPF being the target.

+bpf-gcc mailing list

Thanks,
Ian

> +Jiayuan and Ihor, perhaps they have thoughts as I see them
> contributing/acking similar fixes in tools/testing/selftests/bpf/.
>
> Thanks,
> Ian
>
>
>
> > Thanks,
> > Namhyung
> >
> > >
> > > Fixes: 63bdd143c589 ("perf build: Support building BPF skeletons with=
 bpf-gcc")
> > > Signed-off-by: Ian Rogers <irogers@google.com>
> > > ---
> > > Changes in v2:
> > > - Drop the redundant __builtin_preserve_field_info(data->mem_hops,
> > >   BPF_FIELD_EXISTS) check for both compilers instead of guarding it w=
ith
> > >   #ifdef __clang__, and document why in the commit message (Sashiko).
> > > - Drop the redundant barrier_var(rq) in collect_lock_syms(), already
> > >   handled by -fno-schedule-insns{,2} (Sashiko).
> > > - v1: https://lore.kernel.org/linux-perf-users/20261203221459.1567050=
-1-irogers@google.com/
> > >
> > >  tools/perf/bpf_skel.mak                       | 19 ++++++-
> > >  .../perf/util/bpf_skel/lock_contention.bpf.c  | 14 ++++--
> > >  tools/perf/util/bpf_skel/sample_filter.bpf.c  | 49 +++++++++++------=
--
> > >  3 files changed, 56 insertions(+), 26 deletions(-)
> > >
> > > diff --git a/tools/perf/bpf_skel.mak b/tools/perf/bpf_skel.mak
> > > index 7b7edf506509..400e84c4fd34 100644
> > > --- a/tools/perf/bpf_skel.mak
> > > +++ b/tools/perf/bpf_skel.mak
> > > @@ -32,7 +32,24 @@ ifeq ($(CONFIG_PERF_BPF_SKEL_BPF_GCC),y)
> > >    QUIET_BPF_CC =3D $(QUIET_BPF_GCC)
> > >    IS_LITTLE_ENDIAN :=3D $(shell $(CC) -dM -E - </dev/null | \
> > >                       grep 'define __BYTE_ORDER__ __ORDER_LITTLE_ENDI=
AN__')
> > > -  BPF_OPTIONS =3D -Wall -mcpu=3Dv3 -fno-ident -DBPF_NO_PRESERVE_ACCE=
SS_INDEX -Wno-attributes \
> > > +  # Disable GCC passes that emit BPF code rejected by libbpf or the =
verifier:
> > > +  # - -fno-ivopts: keep scalar loop counters instead of PTR_TO_MAP_V=
ALUE
> > > +  #   pointer-equality latches that is_branch_taken() cannot bound.
> > > +  # - -fno-ipa-sra -fno-partial-inlining: avoid .isra/.part subprogr=
am clones
> > > +  #   that omit .BTF.ext func_info records.
> > > +  # - -fno-tree-loop-im -fno-move-loop-invariants: keep CO-RE reloca=
tions
> > > +  #   inside bpf_core_field_exists() guards instead of hoisting them=
 into loop
> > > +  #   preheaders where libbpf poisons missing-field relocations.
> > > +  # - -fno-if-conversion -fno-if-conversion2 -fno-ssa-phiopt
> > > +  #   -fno-schedule-insns -fno-schedule-insns2: prevent converting p=
ointer
> > > +  #   NULL checks into branchless (-ptr | ptr) >> 63 pointer ALU or =
hoisting
> > > +  #   pointer arithmetic above NULL / bounds checks.
> > > +  BPF_OPTIONS =3D -Wall -mcpu=3Dv3 -fno-ident \
> > > +             -fno-ivopts -fno-ipa-sra -fno-partial-inlining \
> > > +             -fno-tree-loop-im -fno-move-loop-invariants \
> > > +             -fno-if-conversion -fno-if-conversion2 -fno-ssa-phiopt =
\
> > > +             -fno-schedule-insns -fno-schedule-insns2 \
> > > +             -DBPF_NO_PRESERVE_ACCESS_INDEX -Wno-attributes \
> > >               -D__TARGET_ARCH_$(SRCARCH) $(if $(IS_LITTLE_ENDIAN),-ml=
ittle-endian,-mbig-endian)
> > >    BPF_SYS_INCLUDES =3D $(call get_sys_includes,$(CC),)
> > >  else
> > > diff --git a/tools/perf/util/bpf_skel/lock_contention.bpf.c b/tools/p=
erf/util/bpf_skel/lock_contention.bpf.c
> > > index 0d9c6f55050e..03456e292f31 100644
> > > --- a/tools/perf/util/bpf_skel/lock_contention.bpf.c
> > > +++ b/tools/perf/util/bpf_skel/lock_contention.bpf.c
> > > @@ -925,12 +925,14 @@ struct rq___new {
> > >
> > >  static void collect_zone_lock(void)
> > >  {
> > > +     struct pglist_data *pgd_null =3D NULL;
> > > +     struct zone *zone_null =3D NULL;
> > >       __u64 nr_zones, zone_off;
> > >       __u64 lock_addr, lock_off;
> > >       __u32 lock_flag =3D LOCK_CLASS_ZONE_LOCK;
> > >
> > > -     zone_off =3D offsetof(struct pglist_data, node_zones);
> > > -     lock_off =3D offsetof(struct zone, lock);
> > > +     zone_off =3D bpf_core_field_offset(pgd_null->node_zones);
> > > +     lock_off =3D bpf_core_field_offset(zone_null->lock);
> > >
> > >       if (contig_page_data_addr) {
> > >               struct pglist_data *contig_page_data;
> > > @@ -979,13 +981,15 @@ static void collect_zone_lock(void)
> > >  SEC("raw_tp/bpf_test_finish")
> > >  int BPF_PROG(collect_lock_syms)
> > >  {
> > > +     struct rq___new *rq_new =3D NULL;
> > > +     struct rq___old *rq_old =3D NULL;
> > >       __u64 lock_addr, lock_off;
> > >       __u32 lock_flag;
> > >
> > > -     if (bpf_core_field_exists(struct rq___new, __lock))
> > > -             lock_off =3D offsetof(struct rq___new, __lock);
> > > +     if (bpf_core_field_exists(rq_new->__lock))
> > > +             lock_off =3D bpf_core_field_offset(rq_new->__lock);
> > >       else
> > > -             lock_off =3D offsetof(struct rq___old, lock);
> > > +             lock_off =3D bpf_core_field_offset(rq_old->lock);
> > >
> > >       for (int i =3D 0; i < MAX_CPUS; i++) {
> > >               struct rq *rq =3D bpf_per_cpu_ptr(&runqueues, i);
> > > diff --git a/tools/perf/util/bpf_skel/sample_filter.bpf.c b/tools/per=
f/util/bpf_skel/sample_filter.bpf.c
> > > index e5666d4c1722..cc77eb20503e 100644
> > > --- a/tools/perf/util/bpf_skel/sample_filter.bpf.c
> > > +++ b/tools/perf/util/bpf_skel/sample_filter.bpf.c
> > > @@ -124,14 +124,19 @@ static inline __u64 perf_get_sample(struct bpf_=
perf_event_data_kern *kctx,
> > >               return kctx->data->period;
> > >       case PBF_TERM_TRANSACTION:
> > >               return kctx->data->txn;
> > > -     case PBF_TERM_WEIGHT_STRUCT:
> > > +     case PBF_TERM_WEIGHT_STRUCT: {
> > > +             union perf_sample_weight weight =3D {
> > > +                     .full =3D kctx->data->weight.full,
> > > +             };
> > > +
> > >               if (entry->part =3D=3D 1)
> > > -                     return kctx->data->weight.var1_dw;
> > > +                     return weight.var1_dw;
> > >               if (entry->part =3D=3D 2)
> > > -                     return kctx->data->weight.var2_w;
> > > +                     return weight.var2_w;
> > >               if (entry->part =3D=3D 3)
> > > -                     return kctx->data->weight.var3_w;
> > > -             /* fall through */
> > > +                     return weight.var3_w;
> > > +             return weight.full;
> > > +     }
> > >       case PBF_TERM_WEIGHT:
> > >               return kctx->data->weight.full;
> > >       case PBF_TERM_PHYS_ADDR:
> > > @@ -142,35 +147,39 @@ static inline __u64 perf_get_sample(struct bpf_=
perf_event_data_kern *kctx,
> > >               return kctx->data->code_page_size;
> > >       case PBF_TERM_DATA_PAGE_SIZE:
> > >               return kctx->data->data_page_size;
> > > -     case PBF_TERM_DATA_SRC:
> > > +     case PBF_TERM_DATA_SRC: {
> > > +             union perf_mem_data_src src =3D {
> > > +                     .val =3D kctx->data->data_src.val,
> > > +             };
> > > +
> > >               if (entry->part =3D=3D 1)
> > > -                     return kctx->data->data_src.mem_op;
> > > +                     return src.mem_op;
> > >               if (entry->part =3D=3D 2)
> > > -                     return kctx->data->data_src.mem_lvl_num;
> > > +                     return src.mem_lvl_num;
> > >               if (entry->part =3D=3D 3) {
> > > -                     __u32 snoop =3D kctx->data->data_src.mem_snoop;
> > > -                     __u32 snoopx =3D kctx->data->data_src.mem_snoop=
x;
> > > +                     __u32 snoop =3D src.mem_snoop;
> > > +                     __u32 snoopx =3D src.mem_snoopx;
> > >
> > >                       return (snoopx << 5) | snoop;
> > >               }
> > >               if (entry->part =3D=3D 4)
> > > -                     return kctx->data->data_src.mem_remote;
> > > +                     return src.mem_remote;
> > >               if (entry->part =3D=3D 5)
> > > -                     return kctx->data->data_src.mem_lock;
> > > +                     return src.mem_lock;
> > >               if (entry->part =3D=3D 6)
> > > -                     return kctx->data->data_src.mem_dtlb;
> > > +                     return src.mem_dtlb;
> > >               if (entry->part =3D=3D 7)
> > > -                     return kctx->data->data_src.mem_blk;
> > > +                     return src.mem_blk;
> > >               if (entry->part =3D=3D 8) {
> > > -                     union perf_mem_data_src___new *data =3D (void *=
)&kctx->data->data_src;
> > > -
> > > -                     if (__builtin_preserve_field_info(data->mem_hop=
s, BPF_FIELD_EXISTS))
> > > -                             return data->mem_hops;
> > > +                     union perf_mem_data_src___new src_new =3D {
> > > +                             .val =3D src.val,
> > > +                     };
> > >
> > > -                     return 0;
> > > +                     return src_new.mem_hops;
> > >               }
> > >               /* return the whole word */
> > > -             return kctx->data->data_src.val;
> > > +             return src.val;
> > > +     }
> > >       case PBF_TERM_UID:
> > >               return bpf_get_current_uid_gid() & 0xFFFFFFFF;
> > >       case PBF_TERM_GID:
> > > --
> > > 2.56.1.915.g69d5ec7298-goog
> > >
