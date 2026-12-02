Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174036;
	b=wYIv9nRXOjx2KCypvZ8d+BtIRWDKWZkxRd+u23NfZb/1LnY6Mj8SEoWOJnbpJFD5zMbQ
	 +DgPYA7omQlI68VLHulk9XFDJL9ghvuDInfXU6sbQSS30fUxrOgwGuu+zrsiOTFzHf2Pz
	 8ZFi9BBDLCjDWo4JYP3Ywfy0S95LRTNgo1tWHQcKcilGDVt0oEEKG3TF0f0Z3ZJGH01Uc
	 +9SLV4VniaS3jTUeNpC8B2vDEZlR3ICVMPRuk/TKOm8BAxuI/HQU0St7LbUClMsca6V3p
	 68gFGLTILazaYXVLjpTabQPyu44iaxUli+x6vR7BdsyQOoGvSHi3vCrXWJwnKvuXuYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174036;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=XL9nF+WJPcKNTnUedUTre2AsHeH/T0xMdZMK9fug/xA=;
	b=g99l1pClu1pppzsXY40nlP+OBKj0uoDDKFO3oFnc4Ogu9/aUP0zpMBe5fvDI64XYfeRf
	 aoqOopdd6vgqPALrrDGOjYB8pmcE8egAiTgGkZCLHlV5u/mVwPZ8ufE5ojkDCMfe5RYMk
	 w3v9qyRi7ODZLYT0kcamwX4AtfbRMPRW4AJLlkCvXydr2hv2hnwOCtxXT6+JJazMR+i5f
	 lpTpafMn4uXqpwuaF/KWATWP3o06At7FmxMDvSa3CukGx1LXBm1AFfj0e0ogcmpC9Bpqg
	 F9k9ApaHMyn3r5pdBTVRa+SoSlxfglnluWHa+3zqk0C+OONcs/fe4QviSwIfVSwqm7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMU+H4qY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5262E606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 01:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMU+H4qY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8ECB1F00893;
	Wed,  2 Dec 2026 01:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796174036;
	bh=XL9nF+WJPcKNTnUedUTre2AsHeH/T0xMdZMK9fug/xA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=AMU+H4qYXILnBnuwlCTGYKXARXmfd/Bh+Ibtcjq2aCMv6eGVmdvvxi+eivHv89RcL
	 t88a5cPRg8bwpSy2O1ClKiQVvjupHIcY+po5XQhVKBSJqsbhShmeBWOTALPXSjxj7X
	 +7tVnFL/NgkU4tEki8KhN0fpB+OmUSXWZyP3X+8n3fkIiVXtiMBeUgglKAQ+q3tRFr
	 y1yVo+R22xLgoTwVkluJP5I5QFguA2Ov9nRmMtPABoWguHvbfSleaTKvNtxXrgemmc
	 HK6KtLSeVMMNMAYxT9yb2TURT1EulG73I5+S7DkrYNmb0xcIB5OEjM9inVseQalxBG
	 aezZMKnBwDqnQ==
Content-Type: multipart/mixed; boundary="===============1023738634354386160=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <75e1bf9c0a8e4bf8f8187ec49e44876f74bf840a6b72032ae8430bda846125bc@mail.kernel.org>
In-Reply-To: <20261202001639.2301557-5-alexei.starovoitov@gmail.com>
References: <20261202001639.2301557-5-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 4/6] libbpf, bpftool: Share subprogs between programs
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 01:13:54 +0000 (UTC)

--===============1023738634354386160==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf, bpftool: Share subprogs between programs

TL;DR:
- prog_can_share() may miss BPF_F_PRESERVE_ELEMS on map-in-map inner
  templates, possibly leaking programs via a reference cycle
- Sharing is on by default with no opt-out, so existing freplace users get
  -EOPNOTSUPP and fentry on subprogs fires for siblings

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> +static bool prog_can_share(struct bpf_object *obj, struct bpf_program *prog)
> +{

[ ... ]

> +	bpf_object__for_each_map(map, obj)
> +		if (map->excl_prog == prog || (map->def.map_flags & BPF_F_PRESERVE_ELEMS))
> +			return false;

The commit message says copies are kept "for objects with a
BPF_F_PRESERVE_ELEMS map" because "a map that holds a program and is used by
its sibling would never be freed".

This loop only looks at obj->maps.  The inner map template of a map-in-map
(map->inner_map) is allocated separately in bpf_object__init_user_btf_map()
and is not in obj->maps.  For example:

  struct inner { __uint(type, BPF_MAP_TYPE_PERF_EVENT_ARRAY);
                 __uint(map_flags, BPF_F_PRESERVE_ELEMS); ... };
  struct { __uint(type, BPF_MAP_TYPE_ARRAY_OF_MAPS);
           __array(values, struct inner); } outer SEC(".maps");

Here prog_can_share() never sees the flag and still lets the programs share.

The kernel allows this layout, since bpf_map_meta_equal() requires the inner
maps to have the template's map_flags, and array_of_maps_map_ops has no
map_release_uref.

Can this form the cycle the check is meant to prevent?  Program Q references
outer and shares a subprog with P (two kprobes, for instance).  P is attached
to a perf event E with PERF_EVENT_IOC_SET_BPF, and E sits in an inner map I:

  P -> owner -> outer -> I -> E -> P

With sharing, each entry holds the owner through bpf_prog_entries_new_fds()
-> bpf_prog_add(), and the owner's used_maps include outer, so the chain
stays after all user fds are closed.  Without sharing, freeing Q frees outer,
then I, then E, then P.

The same gap seems to apply to an inner template given with
bpf_map__set_inner_map_fd().

[ ... ]

>  static int
>  bpf_object__load_progs(struct bpf_object *obj, int log_level)
>  {

[ ... ]

> +	bpf_object__for_each_program(prog, obj)
> +		prog->can_share = !obj->gen_loader && !log_level && prog_can_share(obj, prog);
> +
>  	for (i = 0; i < obj->nr_programs; i++) {
>  		prog = &obj->programs[i];
>  		if (prog_is_subprog(obj, prog))

[ ... ]

> +		bpf_object_load_shared(obj, prog);
> +		if (prog->fd >= 0)
> +			continue;

Sharing is now on for every bpf_object__load() caller and cannot be turned
off for the whole object.  A program avoids it only when it has a log level,
when the object is a light skeleton, or when it is switched to
BPF_PROG_LOAD_STRATEGY_MANUAL and loaded by hand with bpf_program__load().
No bpf_object_open_opts field turns it off.

For a program that becomes an entry, the kernel then behaves differently for
existing users.  An attach_prog_fd naming a subprog of an entry is sent to
the owner, and bpf_check_attach_target() rejects it:

    if (aux->entry_cnt && prog_extension) {
        bpf_log(log, "Cannot replace a function of a program with entries\n");
        return -EOPNOTSUPP;
    }

An fentry/fexit on such a subprog is also sent to the owner, so it fires for
calls from every sibling program.

For example, an application loads an object with two programs of one type
that call the same global function, and then loads a BPF_PROG_TYPE_EXT
program with bpf_program__set_attach_target(ext, bpf_program__fd(main),
"func").  That worked before this change.  After a libbpf upgrade with no
change to the application, the extension load fails with -EOPNOTSUPP.

The patch itself has to change selftests/bpf/prog_tests/unwind_attach.c to
keep the old behaviour:

    bpf_program__set_load_strategy(tgt->progs.shared_pad,
                                   BPF_PROG_LOAD_STRATEGY_MANUAL);

Should sharing be opt-in, or at least have an object-level open option to
disable it, so existing freplace/fentry-on-subprog users keep working?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46780056583
--===============1023738634354386160==--
