Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063558;
	b=ZS845HyTExi/Xfj1GlkTRU9JE6LB9K4GQ1BfSdmpWvDPw+NSVyVi2TzhNkPBJDx/x1qK
	 LiwEobKj/LLj/XwQoMMGIiKKhgCDRb70jXt/1RsWA+leOE7oKbpKKGdFj+Bl6iKpVwx6i
	 CPr1A4KpjBHZ5rRmHLjwiIf5p/KQ2OC2yOuPC8dOztslDtYgVVZvg0TY08DN/CyAmdlqN
	 b6bGcVplxfEl94zNSQTqCwM7URAZQXc12V0RDZpCB0afe6Om2mteijPUErFPseve65//0
	 ab/iQfWeeaAcVaSZd+nB78jvHboecdqRKZB1vsOdqDwSaH/PfvPRMix2po2BwjobTaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
	b=jP8cq3i2khw5bUHiKzv+jsYZpUzS9fNjWeNtg63X9afOha3/fPeFTL4uf5ybd5P8Rcw9
	 +Ii7ErAAy6ISquwMLzr+M3TUcgKWmJQxq0RteMHAGmUyLWI3k5dcjcy+Kyd/s2omVsaYr
	 I+jdFXaRcMCDEEnNtPugPKIE4KmQ1+0/TEXlt10csyq6wA6v9ZKv7T6dkdSOudTWZ4Gu6
	 FUlV5iRhCKz1K9Sgi0Td07AuUBwGAmjy8/ETkEvZw7uzJ3XCMZygUGHmRsEgAwLTxkd6m
	 j8gg3MmM4LdTDPlP/HEQwbNqyYZWGNYhe2AOSGWeu18GHrY6REG8k6xO1fSIXJraaHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=saZ4r9WJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B669606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 22:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B669606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=saZ4r9WJ
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9524f0aecfdso262861585a.2
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 14:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798063556; cv=none;
        d=google.com; s=arc-20260327;
        b=WnrEl7SSSZz2bDkjh8F9go8LaN2HCWpSdyefRrMkfzbRWiFgqlNqrfYYQCrRM/Q8EQ
         DGI3hH52R26o0kn4ZXYTZC03hdfAExxpn+p51kkAZz4cDZ/y+sXB3bidAl1w5IVYUyeU
         tsNwqGzMEaQMuRRlfnYx9tw8ox9X5XqjGNUS4UdRC0eAkgmyDP+rIN4MRNEEqq0JxbR/
         eQqDLtzFYNWMvUgzlHwkJEn5ekN853Vqy1fVWTbQUbpgWQwZcL/82dHMnn4yzTK59rmq
         XuK1A/e9ZpSeQh3B30WpnB+bpB+7hwXdA9aptnI2VLS1KPzgtW/39TtQskuohJKKPrb2
         kUIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        fh=MicJgPgwWpjhR1yAQ0hVD0iyXfIdV19KqLGKiyhEwi0=;
        b=ffDaCnZMYiqXPh3wY7rs23LcSFk4r96ej+IIteHC+AZYvhXttBMiAl+f07LAA19XBL
         K8kxpmoUqts0So7dG5I+KPDZAY60sNAJgcRmI0QGDIoHOBl/Fg2St19Q2pUwI1IW/AAK
         Yj6DzvTb7lT0UO4HIRedU/8KKRhQoY6OU+vh62gGMzHDqczhFboaJlNwqtWn/AxFSQbQ
         TizGlHKTz8LdtE7j44lelYv64Jgiq169WveaFXXzUAvB9UtXXFFy1347nWnmiZTeR4Uj
         2ix1jnI+NeiV10zDIlIaBPGRY89oyBVInPkow3nFPns1SeAHKrV70g+Zs9ZUJbfbSVEf
         Jn1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1798063556; x=1798668356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        b=saZ4r9WJeO5tQAkQmUNbGn7UTt9xe1hQ+c5UeQ5R+1SFkSxO+DPcbiO1pJvV/a1tBd
         TQ/3UC7/AIYeTnp9Nk+ZGlXsCWcw+BFtmFhFPfRTUXwMUNXeifPc8yx6oA60xumnaSlh
         FQnhYdNr8vaDvC/Bs1Nu6I3757MrJg5cMxDIVE0/CNY+7x6JTfUOxAel3IO+0RfXYY46
         +HLs64sfVUUGzC1x2MUk47hDO0lc3R9ycSl2Q7D6pzqUdlzyBgb0Oz2xzQ0L5yLRiucP
         ryg67t8dkE/9vLIkd6CU8sNmLfTEKpFMyRGovE9ZnfY6ZO0s0sxokldlAyu7E9cwu0cv
         ekHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063556; x=1798668356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        b=KKScprGaHk8YOAiH5WIs6rkeZuzM4Nqk4W+GAdv1pCMqJ07TeMMLxXdOHU2QWZUxUm
         /5pF128W1HTfG3QHIUHeCKY3ibwqRiSVzQfCMWCcy2xAue+TifS5CRKUcL2dbhhA9PrU
         RtRS6fjDCqMxZLrPg+29clw67syeKlhpcjJtqYqxQPwftsHSKqcZoCBS7cLMbX1fmdzK
         Q9veWO2rpOhiHi80iAe16xbI5he2AI1B+CLoSe3gfPnDt1ME+hWwAJhScWeyUTOZmTn/
         Wfc7j5ZtFutnND7LeF8frcyDhyV+tquvvEqln97yy6mvbtF4QMcAacJoi3/HIKYm3cxK
         G3Fg==
X-Forwarded-Encrypted: i=1; AL+hErH7H4X16cOD2qrraa7Pap6qEeYj96JBI9HGepN04a5cX+1mhdnhN1SI1Yv8bf4Tb7+o/YE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN3X0L4Axyv3gIW+SJXKdl9ElyWMOrV3V8x51G3a37jt1xxcM2
	F/kyorKu1HEl4So1t8TjBNZv6SeKHhSz1PCILedUCTfd1WedZ7AqOuXovjb75c8CvTe3V0M1jCS
	+eAcRDF53/zMTCIbOrpOMW0NMlU4F5Yb+kGbUJi7PQ41DtRG0GDrt3H8=
X-Gm-Gg: AZFdTZdbgrnfgF6XXFEV8CS3pTiMiq0ckpTUbbIWRCtwe0MGcBAw7P0pXQxDdqH5tQo
	TnsbuHC8CtZueKr4Jw6AnAWo1YeMF8MrUCcOtounlKAsvGdWncq9Xuf8zXb77CIuhu27Y4aGWXL
	DQKm7ooDhhJ6cozT6Ipqx1DEs6S5KH+PCA+flmW3kEnN3JUqYWH80XZo//Od90CNbyUbmh5zDvc
	T5nudYWxFWN0X8bBKaFuUBowdNKu9hoI3xt2kbdwZFK7xz9QvVkdWeYnlaR9qDN1Dlh5HrainGl
	qG7Er8PawuKHHRBWVVGhKtoRDsyf9e7xGc4yThQYfmZNGLYM30BAP7Gibn64c2k0Bb768xWVh2U
	ed5muPPmumRCcJFO0GZ/H1rvgHjIyoTQinPBOYXowvBv3fCz7336IP0CDjjtbvqkbYEf/jAkpvJ
	GfHheMaGvNAb7QvotzEg==
X-Received: by 2002:a05:620a:c44:b0:954:6518:8b9e with SMTP id
 af79cd13be357-9562d183e82mr1238187485a.74.1798063555976; Wed, 23 Dec 2026
 14:05:55 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223150506.447388-1-changwoo@igalia.com>
In-Reply-To: <20261223150506.447388-1-changwoo@igalia.com>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Wed, 23 Dec 2026 22:05:43 +0000
X-Gm-Features: Aa3M54p1UNg4CEzkVOAeYoXybwP-r_6RWw8Uhs2Fuo3d_3JPIhGrIyE5Tk_iKNM
Message-ID: <CABFh=a54WovW-EQ6k3j1dRrDqPf299bnVT7GV=xpEWGsj8ueZQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 0/3] selftests/bpf: libarena: Add ordered-walk
 and lockless-peek support to the rbtree
To: Changwoo Min <changwoo@igalia.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, david.dai@linux.dev, 
	Gavin Guo <gavinguo@igalia.com>, bpf@vger.kernel.org, sched-ext@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-dev@igalia.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 3:05=E2=80=AFPM Changwoo Min <changwoo@igalia.com> =
wrote:
>
> A sched_ext scheduler can build a task queue on libarena's rbtree, keyed
> by vtime, in place of a vtime-ordered DSQ. Such a queue needs three thing=
s
> the tree lacks. This series adds them:
>
> - Serve equal keys in insertion order, as vtime-ordered DSQs do (1/3).
> - Add rb_next(), so that a consumer can walk past tasks it cannot run
>   in key order (2/3).
> - Cache the leftmost node and the node count, so that other CPUs can
>   peek at the head and the length without the writer's lock, like
>   scx_bpf_dsq_peek() and scx_bpf_dsq_nr_queued(). Add rb_init() and
>   rb_fini() for a tree embedded in another object (3/3).
>
> Each patch adds selftests, which run with:
>
>   $> ./test_progs -t 'libarena/test_rbtree*'
>
> Changes in v4:
> - Rebase on bpf-next. No code changes.
>
> Changes in v3:
> - Make the lockless readers static inline. A plain static function in
>   a header fails -Wunused-function under -Werror in a file that does
>   not call it (bot+bpf-ci, 3/3).
>
> Changes in v2:
> - Drop the comment on the insert helper and keep the name
>   rbnode_least_upper_bound() (Emil, 1/3).
> - Move rb_next() before the caching patch and into rbtree.bpf.c with the
>   other traversal functions (Alexei, Emil, 2/3).
> - Hand the head to its successor at the top of rb_node_remove(), before
>   an RB_ALLOC tree frees the node, so that a lockless reader never sees a
>   freed head. This drops the wrapper, was_first and the rename to
>   rbnode_remove() (Alexei, 3/3).
> - Drop the cache line alignment of the lockless fields, which showed no
>   measurable benefit (Alexei, 3/3).
> - Rename the lockless readers to rb_first_lockless(),
>   rb_first_key_lockless() and rb_nr_nodes_lockless(), and document that
>   a caller that dereferences the head must keep the node valid itself
>   (Emil, 3/3).
> - Drop __always_inline from static functions (Emil, 3/3).
> - Add Reviewed-by tags from Alexei and Emil.
> - Rebase on bpf-next.
>
> v3: https://lore.kernel.org/bpf/20261111100951.230730-1-changwoo@igalia.c=
om/
> v2: https://lore.kernel.org/bpf/20261111073416.203153-1-changwoo@igalia.c=
om/
> v1: https://lore.kernel.org/bpf/20261028060046.549097-1-changwoo@igalia.c=
om/
>
> Changwoo Min (3):
>   selftests/bpf: libarena: Order equal rbtree keys FIFO
>   selftests/bpf: libarena: Add rb_next()
>   selftests/bpf: libarena: Cache the rbtree's leftmost node and count
>
>  .../bpf/libarena/include/libarena/rbtree.h    |  57 +++-
>  .../bpf/libarena/selftests/test_rbtree.bpf.c  | 303 ++++++++++++++++++
>  .../selftests/bpf/libarena/src/rbtree.bpf.c   | 120 +++++--
>  3 files changed, 457 insertions(+), 23 deletions(-)
>

Hi Changwoo, we already merged this in the userspace version of
libarena. Do you need it
in the kernel tree? If so I can import it, the plan is to keep the two
versions in sync with the
kernel version stripped of backwards-compatibility-related baggage
(meaning it will only
guarantee bpf-next compatibility). I was waiting till I finish an
allocator overhaul before
sync'ing, but can do it now if it's useful.

>
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
> --
> 2.56.1
>
