Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256214;
	b=qsKvnJwUubOdLHazwmYnnW31fMuKdfpSzJAmZIgptiESXSRUYFa+uTuXRKaxT+Fvqdfs
	 KbjwB+yUkdqreKRWjsqt6Tln9l1+91Frflgb0D7PxssIZK1DSwwjyZ+GOSY5grnWhy1ed
	 YPDKNc1evB3nAvs7kNsuTlrRgAeTE9Ynpy94oe2KUUeQaqrQIWy7glmp2t1/OJYSBGkdr
	 iq9LIEk1wNf9/pZQKRoKAESCBLHm6GJVggck+GGH7IyTT+q8Fsl5pc8yecTcbMv2CV2Ht
	 bXHwXqAhpK9WIIaxjSlaqq4xgWLYai9E8IEqnwpI6dV0kGDEKi3wwbbN3ODFR8YpQ5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=J/HPaJ4Si/terH9mKvnDox3cHbdzm6UhXqumf7xOm8g=;
	b=Wmr0An+Cl8FsF2EbMhXNQ/8FgaYueE4c9FhDKHyLGfvA2bGsnQLrZ4zw9KwJy2gPeXoD
	 9Zd0s8bFe4owj5VHyruzgiHk1obzNcfCIU04NrCbyn52cMouFKAlLjV2k9wtZtG8Yrp+c
	 i1t8eQahhZc3XW3UDUYFQ7WmFudxnezmi1Nqa90EQiXVmKNQo2ld1dylRPcmhOBNx79ia
	 zlauLbPfXGuBplqhbsZVfUUtD+hV3m61YcpVgNW5ALYsIqdk4M0M6e2WuzYhpMAiTRDCz
	 KIwOwyJRgPmSoci435ZoJn6zuoE0qeLPRrdzY5BKjI95TSltejwcWMO4ZsbfPXb5uVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGXnC3tu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DC4606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 13:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGXnC3tu
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b51871c5c4so161287b3.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 05:50:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256213; cv=none;
        d=google.com; s=arc-20260327;
        b=jrp+JjU4dYdLp0Hqgpwog0Jop4TOsqRy/gNj+YWQvXYZZiNqKvAmea59YhkdqZusxl
         Avd+FiS1azsbazgIBKgXLy8XY51n+EN+4k4wvMHSe31aNdWl8zixj7GldxK+IZZT/e78
         PgjcBUuKuoe+Xkdju98kHfQSzfwK60MG0mU3Jz+ysw4Qyv1QpUwKo0wKYevs3zasBZp6
         qoJBFWNhiNnzlGh1EGJ1ij1o1uZVQjO4RemwzTrK4itgNo/NBUiv8I9RpBmStDfOE3k+
         SC6ta2RMm1tzHzeP5huZTk0k6A8NtPQzB4ovoseXBreo8ju0cRrYMAgUNbqA5LC8iI58
         dtzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J/HPaJ4Si/terH9mKvnDox3cHbdzm6UhXqumf7xOm8g=;
        fh=R8BU2yF4CrhD2szyM+OdVFJqHyACMniUSKqaOjdXodo=;
        b=FN67QkGApzXIDjEsXd0ik3JuwX1rCejcxJY+5/GXPoEPG6G7ltqO0u6i9jgId3TlFJ
         iO6X450GZiqH96Sl/eOU14Ul4P69gXtEyoz9rNjT6zwAmyHqIMbUgPhHNBGHE8/vF9JU
         KH/RIR3ddw2XDVLu0EG4UD5/PKL4daTlj0PEfEd1EgunUnkmPa1hYFaxJ2yIvxNGMsV7
         0twe+T1cfhbmNMHvW9ssPX40t6UX8+uYbF7GTTUouMBgjEDZTmNCba/vMXkmvjJGnTrH
         /FpZfKheedsvPguY2UyXQRjY82HQo8QPZJcjDcnkd6lLRQFQR7tvDL8jNn3TOEJHwfLc
         K1fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256213; x=1797861013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J/HPaJ4Si/terH9mKvnDox3cHbdzm6UhXqumf7xOm8g=;
        b=jGXnC3tu7jB0gOmlZf6tRoWyOuK/kLsxQ41J0zzIR+UUnsnw2LjWKGAqzed1v0f13i
         hDqZrGhzt3X9/JhjZF2pm+NCymHsnSeH6jYUzCmqC98rljMD/2YmfTXwCxJwsOS003wf
         qvazZOzKr2TojZCp21e/Wg80ud3nijZ5EDzySoqQGbbQaGlXcvobdPuEb3n7JSbXaob0
         d/EiHQ6MBBNW4DO+/NJ2zRM2wJkp/r34gzwXBnGIvhN9/rP94z9raOTbFb9dHPahBcda
         pbIZ7pioCqsrnFdE9n/y8Gvkg8yUY9Fkie14Bp03msI4rxv5koFpDyn76rf4nKd0/6/C
         jm1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256213; x=1797861013;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/HPaJ4Si/terH9mKvnDox3cHbdzm6UhXqumf7xOm8g=;
        b=IXQEizJaSjd0/P+7+0lEbiDB0c7ZXynI0SkOef4GXzZrP1Fp4wAJfyBIaJLUBWCKe4
         59fqwnW3VrE7t44LYCNUSoTFdu7nsWFu3P6RidjPzWR2IaqlGQ2QYuk/MbwRkwLgsxJV
         8gusXuWuHq1A868rYLNL/NgpEkACZF5Bi/Pth8Csx8yN5IuwNoDNFEyWeVARfulzFBNK
         dFhvbHqiaFbvBDZEixnqoVKAKldbSKYX/G5Iy2sFuc7b1RLR+rj1ZFwgtOtPIZj2BroY
         o7qwaGz00AZmqjaR0C66xaXFVCG+RSQo8czK6dGC/8u+ZO/Fth8Z/fDm9CM+KUkLvef0
         gofg==
X-Gm-Message-State: AB4q+uFg3fCnM4lWTVUrK5zASril4aQFyoWyY5UNHm58ifbKifISrN1K
	KOEDrDUhShFWq0+G91PUpkpznldNQx+J3uZU50v+p0l3/XyYeU0UuPA6cD497aCrFRHYKFsQb2p
	YryllnXFw6HaV14PVL2kNBxodYeR3bM4=
X-Gm-Gg: AZFdTZf0cLj01qbOffOILCBvrnoU9Fuy6XP4ruH5pgI3ntce6ZbngSJuxLuCPGFj0+r
	8U6UnUJxS5CBYWmkIRiysOWljsKoMasK8j/EjDA58dU4KIVDsX/Xtk6o4iNuoxNOaPDKYaJjA3U
	wtwQgCYXjrl46tUroGG0n/neGwt9DjKSBkgBLsYElH2gugq1SyglT5SLj5b4T9bkV3QNdTb9uFF
	RuyvTROqamC8ocBGgUNqXzbxedO61+q9OeqXdJLAmZAoxUFsivJq5VfjQ0mOCMonct29j2yxkUQ
	De3Oz4GZN6fnZM3FxLveaY8oWV8eXNUtNYUNBlOXGD33/VnBkvz1I060QYh/EW/m+PIqmK6EXgF
	pGM2o/xAWUzrdvQiWGwUPwxfwN3cGYEzBP37iwIvhVqUna0vhlM3hgaL726Q=
X-Received: by 2002:a05:690c:6b87:b0:8b5:72aa:4033 with SMTP id
 00721157ae682-8b7a0bf117emr74017b3.16.1797256212763; Mon, 14 Dec 2026
 05:50:12 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 14 Dec 2026 14:50:01 +0100
X-Gm-Features: Aa3M54r0Qy6URbilBHvKl2cJnjfKImNSLVwL-fvx_DRI6oTYBXV5HY1dHR1wJHY
Message-ID: <CAGn_itzTvreTdMNN1fXjy_ZjJTMoWhuoBcnJgxzD0aHs2MNhvw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 00/22] resolve_btfids: Untag fmod_ret targets
 that are unsafe to skip
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 11:31=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> From: Alexei Starovoitov <ast@kernel.org>
>
> An fmod_ret program can skip a kernel function and return an errno
> instead. Some skips crash the kernel. With this series the verifier
> rejects many of the unsafe programs.
>
> 1. How it works today
>
> With CONFIG_BPF_FMODRET_SCAN, resolve_btfids scans the machine code of
> the kernel. It writes the errnos that a function returns into a BTF tag.
> The verifier reads the tag:
>
>   f() has a tag   ->  a program can return 0 or an errno from the tag
>   f() has no tag  ->  a program cannot attach to f()
>
> Syscalls, security_*() and ALLOW_ERROR_INJECTION() functions do not need
> a tag. This series does not affect them.
>
> 2. The problem
>
> The scan looks only at f(). But some callers do not expect f() to fail:
>
>   cgroup_destroy_root()
>     WARN_ON(rebind_subsystems());  <- a program skips it with -EBUSY
>     cgroup_free_root();            <- frees a root that is still in use
>
> A test can skip a function only if the workload calls it. The workload
> in VMs called 4325 tagged functions, about 20% of all. The test skipped
> them one at a time. 42 skips crashed the kernel and 29 skips hung it.
>
> 3. The fix
>
> Add rules that look at f() and at its callers. The rules remove unsafe
> errnos from the tag. If all errnos of f() are unsafe, the rules remove
> the whole tag ("untag" f). Then a program cannot attach to f():
>
>                          tag before         tag after
>   viommu_probe_device()  -ENODEV, -ENOMEM   -ENOMEM
>   rebind_subsystems()    -EBUSY             no tag, cannot attach
>
> The rules (the patches give the exceptions):
>
>   if                                      remove            patch
>   a caller ignores the result of f()      the tag           4, 10
>   a caller WARNs, BUGs or retries         the tag           6, 10, 17
>   a caller tests for a status errno (1)   that errno        7
>   f() stores to *arg, then returns -EFOO  -EFOO             9
>   f() returns an unsigned type            the tag           11, 17
>   f() returns -EINTR or -EEXIST           these errnos      12
>   f() is in the deny list (183 names)     the tag           13, 22
>   f() has a name like foo_free()          the tag           16
>   f() returns a generic errno (2)         the other errnos  18
>   f() has an fs transaction parameter     the tag           20
>   f() has a writeback parameter           the tag           20
>
>   (1) -ENOENT, -EBUSY, -ENOSPC, -EBADMSG, -ESTALE or -EUCLEAN. The errno
>       reports a fact, such as "no such file". The caller trusts the fact
>       and continues. After a skip the fact can be false.
>   (2) -ENOMEM, -EACCES, -EFAULT or -EINVAL. The tag also keeps -EPERM.
>
> The series changes only resolve_btfids and the selftests.
>
> 4. The cost
>
> A big x86-64 config with clang:
>
>                                before     after
>   tagged functions              21613     16256
>   resolve_btfids, 8 CPUs        1.8 s     1.3 s
>   resolve_btfids, 1 CPU         1.8 s     2.7 s
>   max RSS                      145 MB    180 MB
>
> A program that uses a removed tag or a removed errno no longer loads.
> The tags depend on the config and on the compiler.
>
> 5. The limits
>
> The rules are heuristics. They untag some functions that are safe to
> skip. Also, a tag does not prove that a skip is safe:
>
>  - The scan does not see a caller in a different module.
>  - The scan does not see a bug in the error path of a caller.
>  - The VM test reached only about 20% of the tagged functions.
>
> Tested on x86-64 with GCC and clang. arm64 was built but not booted.

Tested this patchset on arm. The number of hooks also drops by aruond 20%.

> Signed-off-by: Alexei Starovoitov <ast@kernel.org>
>
> Alexei Starovoitov (22):
>   resolve_btfids: Ignore padding symbols
>   resolve_btfids: Scan the functions in threads
>   resolve_btfids: Decode compares and conditions
>   resolve_btfids: Untag functions whose result is ignored
>   resolve_btfids: Keep the tags of entry points
>   resolve_btfids: Untag functions that must not fail
>   resolve_btfids: Remove the status errnos that a caller tests for
>   resolve_btfids: Follow an errno through a spill
>   resolve_btfids: Treat a store through an argument as a side effect
>   resolve_btfids: Check indirect call sites
>   resolve_btfids: Do not tag functions that return size_t
>   resolve_btfids: Remove -EINTR and -EEXIST from all tags
>   resolve_btfids: Move the excluded names to a deny list file
>   selftests/bpf: Test the rules that remove errnos from fmod_ret tags
>   selftests/bpf: Prepare the fmod_ret tag tests for more rules
>   resolve_btfids: Untag teardown and completion functions
>   resolve_btfids: Untag functions that are not expected to fail
>   resolve_btfids: Prefer generic errnos
>   selftests/bpf: Test the heuristics for fmod_ret tags
>   resolve_btfids: Untag filesystem transaction and writeback functions
>   selftests/bpf: Test fmod_ret tags in transactions and writeback
>   resolve_btfids: Add more functions to the fmod_ret deny list
>
>  tools/bpf/resolve_btfids/.gitignore           |   1 +
>  tools/bpf/resolve_btfids/Build                |   9 +
>  tools/bpf/resolve_btfids/Makefile             |   3 +-
>  tools/bpf/resolve_btfids/fmodret.c            |  82 +--
>  tools/bpf/resolve_btfids/fmodret_calls.c      | 511 ++++++++++++++++++
>  tools/bpf/resolve_btfids/fmodret_deny.list    | 307 +++++++++++
>  tools/bpf/resolve_btfids/fmodret_scan.c       | 254 ++++++---
>  tools/bpf/resolve_btfids/fmodret_scan.h       |  72 ++-
>  tools/bpf/resolve_btfids/image.c              |  43 +-
>  tools/bpf/resolve_btfids/image.h              |   8 +-
>  tools/bpf/resolve_btfids/text_flow.c          |  56 +-
>  tools/bpf/resolve_btfids/text_flow.h          |  30 +-
>  tools/bpf/resolve_btfids/text_insn.h          |  31 +-
>  tools/bpf/resolve_btfids/text_mc.cpp          |  95 +++-
>  tools/bpf/resolve_btfids/text_mc.h            |  18 +-
>  tools/bpf/resolve_btfids/text_mc_arm64.c      |  39 +-
>  tools/bpf/resolve_btfids/text_mc_x86.c        |  46 +-
>  tools/bpf/resolve_btfids/text_retval.c        | 174 ++++++
>  .../selftests/bpf/prog_tests/fmodret_retval.c |  61 ++-
>  .../bpf/prog_tests/fmodret_untagged.c         |   8 +-
>  .../selftests/bpf/progs/fmodret_retval.c      |  20 +-
>  .../bpf/test_kmods/bpf_testmod_retval.c       | 295 +++++++++-
>  22 files changed, 1949 insertions(+), 214 deletions(-)
>  create mode 100644 tools/bpf/resolve_btfids/fmodret_calls.c
>  create mode 100644 tools/bpf/resolve_btfids/fmodret_deny.list
>  create mode 100644 tools/bpf/resolve_btfids/text_retval.c
>
>
> base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
> --
> 2.55.0
>
>
